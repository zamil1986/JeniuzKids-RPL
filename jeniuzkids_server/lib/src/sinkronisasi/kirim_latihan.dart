/// Penerimaan Antrean Tertunda dari HP Bersama (PRD §5.8, §8.1; ADR-0003).
/// Otorisasi, status bab, status belajar, dan progres berasal dari
/// `jeniuzkids_domain`; di sini hanya penyimpanan, penguncian, dan susunan
/// respons.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../akun/kepemilikan.dart';
import '../akun/peran.dart';
import '../galat.dart';
import '../generated/protocol.dart';
import '../status_bab.dart';

const _pengirim = {Peran.wali, Peran.relawanTbm};

/// `sinkronisasi.kirimLatihanBatch`: menyimpan setiap percobaan dalam
/// transaksinya sendiri, lalu mengirim keadaan terbaru siswa di batch itu.
///
/// Item yang ditolak tidak menggagalkan item lain. Bila batch terputus di
/// tengah atau responsnya hilang, HP mengirim ulang batch yang sama: item
/// yang sudah tersimpan hanya di-ack.
Future<HasilSinkron> kirimLatihanBatch(
  Session session, {
  required BatchLatihan batch,
  required DateTime sekarang,
}) async {
  final pengirim = await identitasPengguna(session, _pengirim);
  isiAtauLempar(periksaIdPerangkat(batch.idPerangkat));

  final ackIds = <UuidValue>{};
  final ditolak = <PercobaanDitolak>[];
  for (final item in batch.antreanPercobaan) {
    final penolakan = await session.db.transaction(
      (t) => _terapkan(
        session,
        t,
        pengirim: pengirim,
        idPerangkat: batch.idPerangkat,
        item: item,
        sekarang: sekarang,
      ),
    );
    if (penolakan == null) {
      ackIds.add(item.idPercobaanLokal);
    } else {
      ditolak.add(
        PercobaanDitolak(
          idPercobaanLokal: item.idPercobaanLokal,
          kode: penolakan.kode,
        ),
      );
    }
  }

  final ringkasanSiswa = <RingkasanSiswa>[];
  final profilDicabut = <UuidValue>[];
  for (final id in {for (final i in batch.antreanPercobaan) i.idSiswa}) {
    final ringkasan = await session.db.transaction(
      (t) => _ringkasan(session, t, pengirim: pengirim, idSiswa: id),
    );
    if (ringkasan == null) {
      profilDicabut.add(id);
    } else {
      ringkasanSiswa.add(ringkasan);
    }
  }
  return HasilSinkron(
    ackIds: ackIds.toList(),
    ditolak: ditolak,
    ringkasanSiswa: ringkasanSiswa,
    profilDicabut: profilDicabut,
  );
}

/// Menyimpan satu percobaan; `null` berarti di-ack, selain itu alasan
/// penolakannya.
///
/// Baris siswa dikunci sampai transaksi selesai, sehingga batch serentak dari
/// beberapa HP untuk siswa yang sama diterapkan bergantian dan tidak saling
/// menimpa status bab atau progres.
Future<KodeGalat?> _terapkan(
  Session session,
  Transaction t, {
  required IdentitasPengguna pengirim,
  required String idPerangkat,
  required PercobaanKirim item,
  required DateTime sekarang,
}) async {
  final siswa = await Siswa.db.findById(
    session,
    item.idSiswa,
    transaction: t,
    lockMode: LockMode.forUpdate,
  );
  if (siswa == null) return KodeGalat.tidakBerhak;

  final tersimpan = await RiwayatLatihan.db.findFirstRow(
    session,
    where: (r) => r.idPercobaanLokal.equals(item.idPercobaanLokal),
    transaction: t,
  );
  final milikSiswaIni = tersimpan?.idSiswa == item.idSiswa;
  // Kiriman ulang setelah respons hilang tetap di-ack, walau hak pengirim
  // dicabut di antaranya: percobaannya memang sudah tersimpan.
  if (milikSiswaIni && tersimpan?.idPendamping == pengirim.idPengguna) {
    return null;
  }

  final otorisasi = otorisasiItemSinkron(
    peranPengirim: pengirim.peran,
    pengirimWaliSiswa: siswa.idWali == pengirim.idPengguna,
    siswa: await _keadaan(session, t, siswa),
    waktuKerjaAsli: item.waktuKerjaAsli,
  );
  if (otorisasi case Gagal(:final kode)) return kode;
  if (tersimpan != null) return milikSiswaIni ? null : KodeGalat.tidakBerhak;

  final bab = await MateriBab.db.findById(session, item.idBab, transaction: t);
  if (bab == null) return KodeGalat.tidakBerhak;
  final pemeriksaan = periksaPercobaanSinkron(
    levelAktif: switch (siswa.idLevelAktif) {
      null => null,
      final kode => Level.dariKode(kode),
    },
    levelBab: Level.dariKode(bab.idLevel),
    skor: item.skorLatihan,
  );
  if (pemeriksaan case Gagal(:final kode)) return kode;

  final skor = bulatkanDuaDesimal(item.skorLatihan);
  final disisipkan = await RiwayatLatihan.db.insert(
    session,
    [
      RiwayatLatihan(
        idPercobaanLokal: item.idPercobaanLokal,
        idSiswa: item.idSiswa,
        idBab: item.idBab,
        idPendamping: pengirim.idPengguna,
        idPerangkat: idPerangkat,
        skorLatihan: skor,
        isTuntas: percobaanTuntas(
          skor: skor,
          ambangLulusBab: bab.ambangLulusBab,
        ),
        waktuKerjaAsli: item.waktuKerjaAsli,
        waktuSinkronServer: sekarang,
      ),
    ],
    transaction: t,
    ignoreConflicts: true,
  );
  // Siswa ini terkunci, jadi UUID yang baru saja terpakai pasti milik siswa
  // lain di transaksi serentak.
  if (disisipkan.isEmpty) return KodeGalat.tidakBerhak;

  final lama = await StatusBabSiswa.db.findFirstRow(
    session,
    where: (s) => s.idSiswa.equals(item.idSiswa) & s.idBab.equals(item.idBab),
    transaction: t,
  );
  await simpanStatusBab(
    session,
    t,
    idSiswa: item.idSiswa,
    statusBab: {
      item.idBab: terapkanPercobaanLatihan(
        lama?.keDomain() ?? StatusBab.awal,
        skor: skor,
        waktuKerjaAsli: item.waktuKerjaAsli,
        ambangLulusBab: bab.ambangLulusBab,
      ),
    },
    sekarang: sekarang,
  );
  await hitungUlangSiswa(session, t, siswa);
  return null;
}

/// Keadaan siswa setelah batch, atau `null` bila profilnya dicabut dari HP
/// pengirim. Siswa yang dicabut tidak punya ringkasan, agar pengirim yang
/// tidak lagi berhak tidak menerima datanya. Status bab hanya untuk bab
/// level aktif, sama dengan `profilAnakPerangkat`. Kunci baca mencegah progres dan
/// status bab diambil dari dua keadaan yang berbeda.
Future<RingkasanSiswa?> _ringkasan(
  Session session,
  Transaction t, {
  required IdentitasPengguna pengirim,
  required UuidValue idSiswa,
}) async {
  final siswa = await Siswa.db.findById(
    session,
    idSiswa,
    transaction: t,
    lockMode: LockMode.forShare,
  );
  if (siswa == null) return null;
  final dicabut = isProfilDicabut(
    peranPengirim: pengirim.peran,
    pengirimWaliSiswa: siswa.idWali == pengirim.idPengguna,
    siswa: await _keadaan(session, t, siswa),
  );
  if (dicabut) return null;
  // Satu bentuk dengan `materiPaket.profilAnakPerangkat`: hanya bab level
  // aktif (PRD §8.1). Bab level lama tetap tersimpan di server.
  final babLevelAktif = await MateriBab.db.find(
    session,
    where: (b) => b.idLevel.equals(siswa.idLevelAktif),
    transaction: t,
  );
  final statusBab = await StatusBabSiswa.db.find(
    session,
    where: (s) =>
        s.idSiswa.equals(idSiswa) &
        s.idBab.inSet({for (final b in babLevelAktif) b.id!}),
    orderBy: (s) => s.idBab,
    transaction: t,
  );
  return RingkasanSiswa(
    idSiswa: idSiswa,
    idLevelAktif: siswa.idLevelAktif,
    persentaseProgres: siswa.persentaseProgres,
    statusBelajar: siswa.statusBelajar,
    statusBab: [for (final s in statusBab) s.keDomain().keProfil(s.idBab)],
  );
}

Future<KeadaanSiswaSinkron> _keadaan(
  Session session,
  Transaction t,
  Siswa siswa,
) async => keadaanSiswaSinkron(
  siswa,
  await PersetujuanWali.db.findFirstRow(
    session,
    where: (p) => p.idSiswa.equals(siswa.id!),
    transaction: t,
  ),
);
