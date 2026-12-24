/// Syarat mengunduh Paket Offline (PRD §5.2, §5.3).
library;

import 'hasil_domain.dart';
import 'kode_galat.dart';
import 'tipe_dasar.dart';

/// Apakah paket [levelDiminta] boleh dibuka untuk siswa ini.
///
/// - Selama `BELUM_ASESMEN_AWAL`, tidak ada paket yang boleh diunduh (422).
/// - Level di atas [levelAktif] ditolak (403); level di bawahnya boleh.
HasilDomain<void> periksaAksesPaket({
  required StatusBelajar statusBelajar,
  required Level? levelAktif,
  required Level levelDiminta,
}) {
  if (statusBelajar == StatusBelajar.belumAsesmenAwal || levelAktif == null) {
    return const Gagal(KodeGalat.prerequisiteNotMet);
  }
  if (levelDiminta.urutan > levelAktif.urutan) {
    return const Gagal(KodeGalat.tidakBerhak);
  }
  return const Berhasil(null);
}
