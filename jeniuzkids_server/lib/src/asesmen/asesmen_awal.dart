/// Asesmen awal dan pengesahan level oleh Guru Kelas (PRD §5.2, §5.12, §8;
/// REQ-F02). Skor, rekomendasi level, dan syarat catatan berasal dari
/// `jeniuzkids_domain`; di sini hanya otorisasi dan penyimpanan.
library;

import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../rombel/isian.dart';
import '../seed/seed_jlarem.dart' show storageAudio;
import '../status_bab.dart';

const _peranGuru = {Peran.guruKelas};

/// `riwayat_asesmen.jenis_asesmen`.
const _jenisAsesmen = 'ASESMEN_AWAL';

/// `asesmen.soalDiagnostik`: semua soal `ASESMEN_AWAL`, dikelompokkan menurut
/// jenis kompetensi.
Future<List<SoalDiagnostik>> soalDiagnostik(Session session) async {
  await identitasPengguna(session, _peranGuru);
  return [
    for (final s in await _soalDiagnostik(session))
      SoalDiagnostik(
        id: s.id!,
        jenisKompetensiSoal: s.jenisKompetensiSoal,
        pertanyaanTeks: s.pertanyaanTeks,
        adaAudio: s.urlAudioPrompt != null,
        opsiA: s.opsiA,
        opsiB: s.opsiB,
        opsiC: s.opsiC,
        kunciJawaban: s.kunciJawaban,
      ),
  ];
}

/// `asesmen.audioDiagnostik`: rekaman suara satu soal diagnostik. Soal lain,
/// soal tanpa rekaman, dan berkas yang hilang → 403.
Future<ByteData> audioDiagnostik(
  Session session, {
  required UuidValue idSoal,
}) async {
  await identitasPengguna(session, _peranGuru);
  final soal = await Soal.db.findById(session, idSoal);
  final kunci = soal?.urlAudioPrompt;
  if (kunci == null || soal?.peruntukanSoal != PeruntukanSoal.asesmenAwal.kode) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  try {
    return await session.storage.retrieveFile(
      storageId: storageAudio,
      path: kunci,
    );
  } on CloudStorageFileNotFoundException {
    throw galatDari(KodeGalat.tidakBerhak);
  }
}

/// `asesmen.sahkanAsesmenAwal`: guru pengampu menetapkan level awal siswa
/// `AKTIF` yang masih `BELUM_ASESMEN_AWAL` (selain itu 422). Soal diagnostik
/// tanpa jawaban dinilai salah. Dalam satu transaksi: riwayat asesmen,
/// `status_bab_siswa` semua bab di level itu, lalu level dan status siswa.
///
/// [waktuMulai] berasal dari jam gawai guru (MD-01). Jam yang terlalu cepat
/// dipotong ke [sekarang] agar lamanya asesmen tidak negatif.
Future<HasilAsesmenAwal> sahkan(
  Session session, {
  required UuidValue idSiswa,
  required Map<String, double> observasiLisan,
  required List<JawabanSesi> jawabanDiagnostik,
  required String levelDipilih,
  required String? catatanPedagogis,
  required DateTime waktuMulai,
  required DateTime sekarang,
}) async {
  final guru = await identitasPengguna(session, _peranGuru);
  return session.db.transaction((t) async {
    final siswa = await Siswa.db.findById(
      session,
      idSiswa,
      transaction: t,
      lockMode: LockMode.forUpdate,
    );
    if (siswa == null) throw galatDari(KodeGalat.tidakBerhak);
    await pastikanGuruRombel(session, guru, siswa.idRombel, transaction: t);
    isiAtauLempar(
      periksaSiswaAktif(StatusKeanggotaan.dariKode(siswa.statusKeanggotaan)),
    );
    final statusBaru = isiAtauLempar(
      sahkanAsesmenAwal(StatusBelajar.dariKode(siswa.statusBelajar)),
    );

    final observasi = isianSah(
      skorObservasiLisan(observasiLisan),
      'Isi ketiga penilaian membaca lisan dengan skor 0 sampai 100.',
    );
    final skorDiagnostik = await _skorDiagnostik(session, t, jawabanDiagnostik);
    final skorAwal = isiAtauLempar(
      hitungSkorAwal(
        observasiLisan: observasi,
        skorDiagnostik: skorDiagnostik,
      ),
    );
    final rekomendasi = rekomendasiLevel(skorAwal);
    final level = _level(levelDipilih);
    isiAtauLempar(
      periksaPengesahanAsesmenAwal(
        levelRekomendasi: rekomendasi,
        levelDipilih: level,
        catatanPedagogis: catatanPedagogis,
      ),
    );

    final bab = await MateriBab.db.find(
      session,
      where: (b) => b.idLevel.equals(level.kode),
      transaction: t,
    );
    if (bab.isEmpty) {
      throw galatDari(
        KodeGalat.prerequisiteNotMet,
        pesan: 'Level ${level.urutan} belum punya bab. Tambahkan babnya dulu.',
      );
    }

    final catatan = catatanPedagogis?.trim() ?? '';
    await RiwayatAsesmen.db.insertRow(
      session,
      RiwayatAsesmen(
        idSiswa: idSiswa,
        jenisAsesmen: _jenisAsesmen,
        idLevelRekomendasi: rekomendasi.kode,
        idLevelHasil: level.kode,
        idGuruPenguji: guru.idPengguna,
        skorObservasiLisan: observasiLisan,
        skorDiagnostik: skorDiagnostik,
        nilaiTotal: skorAwal,
        keputusanAsesmen: KeputusanAsesmen.penetapanLevelAwal.kode,
        catatanPedagogisGuru: catatan.isEmpty ? null : catatan,
        waktuMulai: waktuMulai.isAfter(sekarang) ? sekarang : waktuMulai,
        waktuPengesahan: sekarang,
      ),
      transaction: t,
    );
    final siswaBaru = await Siswa.db.updateRow(
      session,
      siswa.copyWith(
        idLevelAktif: level.kode,
        statusBelajar: statusBaru.kode,
      ),
      columns: (s) => [s.idLevelAktif, s.statusBelajar],
      transaction: t,
    );
    await simpanStatusBab(
      session,
      t,
      idSiswa: idSiswa,
      statusBab: {for (final b in bab) b.id!: StatusBab.awal},
      sekarang: sekarang,
    );
    await hitungUlangSiswa(session, t, siswaBaru);

    return HasilAsesmenAwal(
      skorDiagnostik: skorDiagnostik,
      skorAwal: skorAwal,
      idLevelRekomendasi: rekomendasi.kode,
      idLevelAktif: level.kode,
      statusBelajar: statusBaru.kode,
    );
  });
}

Level _level(String kode) {
  try {
    return Level.dariKode(kode);
  } on ArgumentError {
    throw galatDari(KodeGalat.masukanTidakSah, pesan: 'Pilih level siswa.');
  }
}

/// Persentase soal diagnostik yang dijawab benar. Setiap jawaban harus untuk
/// soal diagnostik, paling banyak satu per soal, dan berisi A, B, atau C.
Future<double> _skorDiagnostik(
  Session session,
  Transaction t,
  List<JawabanSesi> jawaban,
) async {
  final kunci = {
    for (final s in await _soalDiagnostik(session, t))
      s.id!.uuid: s.kunciJawaban,
  };
  if (kunci.isEmpty) {
    throw galatDari(
      KodeGalat.prerequisiteNotMet,
      pesan: 'Soal diagnostik belum tersedia di server.',
    );
  }
  final sah = periksaJawabanSesi([
    for (final j in jawaban) (idSoal: j.idSoal.uuid, jawaban: j.jawaban),
  ], idSoalSesi: kunci.keys.toSet());
  if (sah is Gagal) {
    throw galatDari(
      KodeGalat.masukanTidakSah,
      pesan: 'Jawaban soal diagnostik tidak cocok. Muat ulang layar ini.',
    );
  }
  return skorAsesmenBab(
    jawaban: {for (final j in jawaban) j.idSoal.uuid: j.jawaban},
    kunci: kunci,
  );
}

Future<List<Soal>> _soalDiagnostik(Session session, [Transaction? t]) async {
  final soal = await Soal.db.find(
    session,
    where: (s) => s.peruntukanSoal.equals(PeruntukanSoal.asesmenAwal.kode),
    orderBy: (s) => s.id,
    transaction: t,
  );
  return [
    for (final jenis in JenisKompetensiSoal.values)
      ...soal.where((s) => s.jenisKompetensiSoal == jenis.kode),
  ];
}
