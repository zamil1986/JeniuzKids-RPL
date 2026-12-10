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
