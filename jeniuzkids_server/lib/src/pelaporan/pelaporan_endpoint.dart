import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'dasbor_sekolah.dart' as dasbor;

/// Kelompok endpoint `pelaporan` (PRD §8): rapor siswa dan dasbor sekolah.
/// Setiap method hanya meneruskan ke satu berkas di folder ini.
class PelaporanEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Wali dan Relawan TBM: rapor (tiket 43, rapor.dart) ---

  // --- Kepala Sekolah: dasbor sekolah (tiket 44, dasbor_sekolah.dart) ---

  /// Agregat semua rombel dan Metrik Dampak, tanpa peringkat siswa.
  Future<DasborSekolah> dasborSekolah(Session session) =>
      dasbor.dasborSekolah(session);
}
