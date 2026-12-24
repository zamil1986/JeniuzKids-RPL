import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'dasbor_sekolah.dart' as dasbor;
import 'rapor.dart' as rapor;

/// Kelompok endpoint `pelaporan` (PRD §8): rapor siswa dan dasbor sekolah.
/// Setiap method hanya meneruskan ke satu berkas di folder ini.
class PelaporanEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Guru, wali, dan Relawan TBM: rapor (tiket 43, rapor.dart) ---

  /// Rapor satu siswa: guru untuk rombelnya, wali untuk anaknya, Relawan TBM
  /// untuk Siswa Binaan dengan atribut minimal. Peran lain dan siswa lain
  /// → 403.
  Future<RaporSiswa> raporSiswa(Session session, UuidValue idSiswa) =>
      rapor.raporSiswa(session, idSiswa);

  // --- Kepala Sekolah: dasbor sekolah (tiket 44, dasbor_sekolah.dart) ---

  /// Agregat semua rombel dan Metrik Dampak, tanpa peringkat siswa.
  Future<DasborSekolah> dasborSekolah(Session session) =>
      dasbor.dasborSekolah(session);
}
