/// Profil Anak dan Paket Offline untuk HP pendamping (PRD §4.1, §5.2, §5.3,
/// §8). Syarat unduh berasal dari `periksaAksesPaket` di domain.
library;

import 'dart:typed_data';

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:path/path.dart' as p;
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../seed/seed_jlarem.dart' show storageAudio;
import '../status_bab.dart';

const _peranPendamping = {Peran.wali, Peran.relawanTbm};
const _soalLatihan = 'LATIHAN_BAB';

/// `materiPaket.profilAnakPerangkat`: anak milik wali, atau Siswa Binaan
/// untuk Relawan TBM, yang masih `AKTIF`. Aturannya sama dengan
/// `profil_dicabut` (`isProfilDicabut`), jadi profil yang tidak ada di hasil
/// ini tidak lagi berhak ada di HP pemanggil.
Future<List<ProfilAnakPerangkat>> profilAnakPerangkat(Session session) async {
  final pendamping = await identitasPengguna(session, _peranPendamping);

  final List<Siswa> calon;
  if (pendamping.peran == Peran.wali) {
    calon = await Siswa.db.find(
      session,
      where: (s) => s.idWali.equals(pendamping.idPengguna),
      orderBy: (s) => s.namaPanggilan,
    );
  } else {
    final berbagi = await PersetujuanWali.db.find(
      session,
      where: (w) => w.izinBerbagiTbm.equals(true),
    );
    calon = await Siswa.db.find(
      session,
      where: (s) => s.id.inSet({for (final w in berbagi) w.idSiswa}),
      orderBy: (s) => s.namaPanggilan,
    );
  }
  if (calon.isEmpty) return const [];

  final persetujuan = {
    for (final w in await PersetujuanWali.db.find(
      session,
      where: (w) => w.idSiswa.inSet({for (final s in calon) s.id!}),
    ))
      w.idSiswa: w,
  };
  final siswa = [
    for (final s in calon)
      if (!isProfilDicabut(
        peranPengirim: pendamping.peran,
        pengirimWaliSiswa: s.idWali == pendamping.idPengguna,
        siswa: keadaanSiswaSinkron(s, persetujuan[s.id]),
      ))
        s,
  ];
  if (siswa.isEmpty) return const [];

  final rombel = {
    for (final r in await Rombel.db.find(
      session,
      where: (r) => r.id.inSet({for (final s in siswa) s.idRombel}),
    ))
      r.id!: r.namaRombel,
  };
  final bab = {
    for (final b in await MateriBab.db.find(
      session,
      where: (b) => b.idLevel.inSet({for (final s in siswa) ?s.idLevelAktif}),
    ))
      b.id!: b,
  };
  final statusBab = await StatusBabSiswa.db.find(
    session,
    where: (b) => b.idSiswa.inSet({for (final s in siswa) s.id!}),
  );

  return [
    for (final s in siswa)
      // Siswa AKTIF selalu punya PIN (PRD §5.1); tanpa PIN, profilnya tidak
      // bisa dibuka di HP.
      if ((s.pinHash, s.pinSalt) case (final hash?, final salt?))
        ProfilAnakPerangkat(
          idSiswa: s.id!,
          namaPanggilan: s.namaPanggilan,
          namaRombel: rombel[s.idRombel]!,
          idLevelAktif: s.idLevelAktif,
          statusBelajar: s.statusBelajar,
          persentaseProgres: s.persentaseProgres,
          pinHash: hash,
          pinSalt: salt,
          statusPersetujuan: keadaanSiswaSinkron(
            s,
            persetujuan[s.id],
          ).statusPersetujuan.kode,
          izinBerbagiTbm: persetujuan[s.id]?.izinBerbagiTbm ?? false,
          statusBab: [
            for (final b in statusBab)
              if (b.idSiswa == s.id && bab[b.idBab]?.idLevel == s.idLevelAktif)
                b.keDomain().keProfil(b.idBab),
          ],
          ukuranPaketKb: _ukuranPaketKb(bab.values, s.idLevelAktif),
        ),
  ];
}

int? _ukuranPaketKb(Iterable<MateriBab> bab, String? idLevel) {
  final ukuran = [
    for (final b in bab)
      if (b.idLevel == idLevel) b.ukuranPaketKb,
  ];
  return ukuran.isEmpty ? null : ukuran.reduce((a, b) => a + b);
}

/// `materiPaket.paketOffline`: semua bab [idLevel] dengan soal latihannya.
/// Siswa yang tidak berhak → 403; belum asesmen awal → 422; level di atas
/// level aktif → 403.
Future<PaketOffline> paketOffline(
  Session session, {
  required String idLevel,
  required UuidValue idSiswa,
}) async {
  final pendamping = await identitasPengguna(session, _peranPendamping);
  final siswa = await pastikanPendampingSiswa(session, pendamping, idSiswa);
  final level = Level.values.where((l) => l.kode == idLevel).firstOrNull;
  if (level == null) {
    throw galatDari(KodeGalat.masukanTidakSah, pesan: 'Level tidak dikenal.');
  }
  _pastikanAksesLevel(siswa, level);

  final bab = await MateriBab.db.find(
    session,
    where: (b) => b.idLevel.equals(level.kode),
    orderBy: (b) => b.nomorUrutBab,
  );
  final soal = bab.isEmpty
      ? const <Soal>[]
      : await Soal.db.find(
          session,
          where: (s) =>
              s.peruntukanSoal.equals(_soalLatihan) &
              s.idBab.inSet({for (final b in bab) b.id!}),
          orderBy: (s) => s.id,
        );
  return PaketOffline(
    idLevel: level.kode,
    bab: [
      for (final b in bab)
        BabPaket(
          id: b.id!,
          kategoriKompetensi: b.kategoriKompetensi,
          nomorUrutBab: b.nomorUrutBab,
          judulBab: b.judulBab,
          teksBacaan: b.teksBacaan,
          ambangLulusBab: b.ambangLulusBab,
          soal: [
            for (final s in soal)
              if (s.idBab == b.id)
                SoalPaket(
                  id: s.id!,
                  jenisKompetensiSoal: s.jenisKompetensiSoal,
                  pertanyaanTeks: s.pertanyaanTeks,
                  teksAudioPrompt: s.teksAudioPrompt,
                  berkasAudio: _namaBerkas('audio', s, s.urlAudioPrompt),
                  berkasIlustrasi: _namaBerkas('ilustrasi', s, s.urlIlustrasi),
                  opsiA: s.opsiA,
                  opsiB: s.opsiB,
                  opsiC: s.opsiC,
                  kunciJawaban: s.kunciJawaban,
                ),
          ],
        ),
    ],
  );
}

/// Nama berkas di HP: dari id soal, sehingga tidak memuat kunci storage.
String? _namaBerkas(String jenis, Soal soal, String? kunci) =>
    kunci == null ? null : '$jenis-${soal.id}${p.extension(kunci)}';

/// `materiPaket.audioSoal`: berkas audio soal latihan [idSoal].
Future<ByteData> audioSoal(
  Session session, {
  required UuidValue idSiswa,
  required UuidValue idSoal,
}) async {
  final soal = await _soalPaket(session, idSiswa: idSiswa, idSoal: idSoal);
  return _berkas(session, soal.urlAudioPrompt);
}

/// `materiPaket.ilustrasiSoal`: berkas ilustrasi soal latihan [idSoal].
Future<ByteData> ilustrasiSoal(
  Session session, {
  required UuidValue idSiswa,
  required UuidValue idSoal,
}) async {
  final soal = await _soalPaket(session, idSiswa: idSiswa, idSoal: idSoal);
  return _berkas(session, soal.urlIlustrasi);
}

/// Soal latihan yang boleh dibuka [idSiswa]. Soal asesmen awal, soal asesmen
/// ulang, dan soal yang tidak ada → 403.
Future<Soal> _soalPaket(
  Session session, {
  required UuidValue idSiswa,
  required UuidValue idSoal,
}) async {
  final pendamping = await identitasPengguna(session, _peranPendamping);
  final siswa = await pastikanPendampingSiswa(session, pendamping, idSiswa);
  final soal = await Soal.db.findById(session, idSoal);
  final idBab = soal?.idBab;
  if (soal == null || idBab == null || soal.peruntukanSoal != _soalLatihan) {
    throw galatDari(KodeGalat.tidakBerhak);
  }
  final bab = (await MateriBab.db.findById(session, idBab))!;
  _pastikanAksesLevel(siswa, Level.dariKode(bab.idLevel));
  return soal;
}

void _pastikanAksesLevel(Siswa siswa, Level level) => isiAtauLempar(
  periksaAksesPaket(
    statusBelajar: StatusBelajar.dariKode(siswa.statusBelajar),
    levelAktif: switch (siswa.idLevelAktif) {
      null => null,
      final kode => Level.dariKode(kode),
    },
    levelDiminta: level,
  ),
);

/// Soal tanpa berkas atau berkas yang hilang dari storage → 403, sama dengan
/// `materiPaket.berkasSoal`.
Future<ByteData> _berkas(Session session, String? kunci) async {
  if (kunci == null) throw galatDari(KodeGalat.tidakBerhak);
  try {
    return await session.storage.retrieveFile(
      storageId: storageAudio,
      path: kunci,
    );
  } on CloudStorageFileNotFoundException {
    throw galatDari(KodeGalat.tidakBerhak);
  }
}
