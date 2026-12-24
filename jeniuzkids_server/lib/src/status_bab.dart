/// Status satu bab dalam tiga bentuk: baris `status_bab_siswa`, `StatusBab`
/// milik domain, dan `StatusBabProfil` yang dikirim ke HP (PRD §8.1).
/// Kebalikannya di HP: `apps/mobile/lib/data/status_bab_profil.dart`.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import 'generated/protocol.dart';

extension BarisStatusBab on StatusBabSiswa {
  /// Siswa yang belum punya baris untuk suatu bab memakai [StatusBab.awal].
  StatusBab keDomain() => StatusBab(
    skorBab: skorBab,
    skorAsesmenTerakhir: skorAsesmenTerakhir,
    isTuntas: isTuntas,
    sumberTuntas: switch (sumberTuntas) {
      null => null,
      final kode => SumberTuntas.dariKode(kode),
    },
    waktuRemedialDitetapkan: waktuRemedialDitetapkan,
  );
}

/// Menyimpan [statusBab] (per id bab) milik satu siswa, baik barisnya sudah
/// ada maupun belum. Pemanggil mengunci baris `siswa` lebih dulu
/// (`LockMode.forUpdate`) di transaksi [t], karena [statusBab] dihitung dari
/// isi tabel yang dibacanya.
Future<void> simpanStatusBab(
  Session session,
  Transaction t, {
  required UuidValue idSiswa,
  required Map<UuidValue, StatusBab> statusBab,
  required DateTime sekarang,
}) => StatusBabSiswa.db.upsert(
  session,
  [
    for (final MapEntry(key: idBab, value: s) in statusBab.entries)
      StatusBabSiswa(
        idSiswa: idSiswa,
        idBab: idBab,
        skorBab: s.skorBab,
        skorAsesmenTerakhir: s.skorAsesmenTerakhir,
        isTuntas: s.isTuntas,
        sumberTuntas: s.sumberTuntas?.kode,
        wajibUlangRemedial: s.wajibUlangRemedial,
        waktuRemedialDitetapkan: s.waktuRemedialDitetapkan,
        diperbaruiPada: sekarang,
      ),
  ],
  conflictColumns: (s) => [s.idSiswa, s.idBab],
  transaction: t,
  noReturn: true,
);

/// Menghitung ulang status belajar dan Progres Level [siswa] dari
/// `status_bab_siswa`, lalu menyimpannya. Hanya bab di level aktif yang
/// dihitung. [siswa] sudah asesmen awal dan barisnya sudah dikunci pemanggil.
Future<void> hitungUlangSiswa(
  Session session,
  Transaction t,
  Siswa siswa,
) async {
  final idBab = {
    for (final b in await MateriBab.db.find(
      session,
      where: (b) => b.idLevel.equals(siswa.idLevelAktif!),
      transaction: t,
    ))
      b.id!,
  };
  final statusBab = [
    for (final s in await StatusBabSiswa.db.find(
      session,
      where: (s) => s.idSiswa.equals(siswa.id!) & s.idBab.inSet(idBab),
      transaction: t,
    ))
      s.keDomain(),
  ];
  await Siswa.db.updateRow(
    session,
    siswa.copyWith(
      statusBelajar: hitungUlangStatusBelajar(
        StatusBelajar.dariKode(siswa.statusBelajar),
        statusBab,
        jumlahBabLevelAktif: idBab.length,
      ).kode,
      persentaseProgres: progresLevel(
        jumlahBabTuntas: statusBab.where((s) => s.isTuntas).length,
        jumlahBab: idBab.length,
      ),
    ),
    columns: (s) => [s.statusBelajar, s.persentaseProgres],
    transaction: t,
  );
}

extension KirimanStatusBab on StatusBab {
  StatusBabProfil keProfil(UuidValue idBab) => StatusBabProfil(
    idBab: idBab,
    skorBab: skorBab,
    skorAsesmenTerakhir: skorAsesmenTerakhir,
    isTuntas: isTuntas,
    sumberTuntas: sumberTuntas?.kode,
    wajibUlangRemedial: wajibUlangRemedial,
    waktuRemedialDitetapkan: waktuRemedialDitetapkan,
  );
}
