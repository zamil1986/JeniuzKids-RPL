import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'anonimisasi.dart' as anonimisasi;
import 'pendaftaran.dart' as pendaftaran;
import 'persetujuan.dart' as persetujuan;
import 'rombel.dart' as rombel;
import 'status_keanggotaan.dart' as keanggotaan;

/// Kelompok endpoint `rombelPdp` (PRD §8): rombel, pendaftaran, dan
/// perlindungan data pribadi. Setiap method hanya meneruskan ke satu berkas
/// di folder ini, yang memeriksa peran dan kepemilikannya sendiri; waktu
/// adalah jam server.
class RombelPdpEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  // --- Guru Kelas: rombel ---

  /// Semua rombel yang diampu guru pemanggil.
  Future<List<RingkasanRombel>> daftarRombel(Session session) =>
      rombel.daftarRombel(session);

  Future<RingkasanRombel> buatRombel(
    Session session,
    String namaRombel,
    int tingkatKelas,
    String tahunAjaran,
  ) => rombel.buatRombel(
    session,
    namaRombel: namaRombel,
    tingkatKelas: tingkatKelas,
    tahunAjaran: tahunAjaran,
  );

  /// Membuat akun Perangkat Kelas untuk rombel itu; mengembalikan username
  /// yang tersimpan.
  Future<String> buatPerangkatKelas(
    Session session,
    UuidValue idRombel,
    String username,
    String kataSandi,
  ) => rombel.buatPerangkatKelas(
    session,
    idRombel: idRombel,
    username: username,
    kataSandi: kataSandi,
  );

  // --- Guru Kelas: siswa ---

  /// Semua siswa rombel itu, termasuk yang `LULUS` dan `PINDAH`.
  Future<List<SiswaRombel>> daftarSiswa(Session session, UuidValue idRombel) =>
      rombel.daftarSiswa(session, idRombel: idRombel, sekarang: _sekarang());

  Future<HasilPendaftaranSiswa> daftarkanSiswa(
    Session session,
    UuidValue idRombel,
    DataSiswaBaru data,
  ) => pendaftaran.daftarkanSiswa(
    session,
    idRombel: idRombel,
    data: data,
    sekarang: _sekarang(),
  );

  /// [status] adalah `StatusKeanggotaan.kode`.
  Future<SiswaRombel> ubahStatusKeanggotaan(
    Session session,
    UuidValue idSiswa,
    String status,
  ) => keanggotaan.ubahStatusKeanggotaan(
    session,
    idSiswa: idSiswa,
    status: status,
    sekarang: _sekarang(),
  );

  // --- Wali dan Relawan TBM: persetujuan (tiket 38, persetujuan.dart) ---

  /// Wali anak itu; [status] adalah `StatusPersetujuan.kode` (`DISETUJUI`
  /// atau `DICABUT`).
  Future<PersetujuanSiswa> simpanPersetujuanWali(
    Session session,
    UuidValue idSiswa,
    String status,
    bool izinBerbagiTbm,
  ) => persetujuan.simpanPersetujuanWali(
    session,
    idSiswa: idSiswa,
    status: status,
    izinBerbagiTbm: izinBerbagiTbm,
    sekarang: _sekarang(),
  );

  /// Siswa Binaan Relawan TBM dengan atribut minimal PRD §5.9.
  Future<List<SiswaBinaan>> siswaBinaanTbm(Session session) =>
      persetujuan.siswaBinaanTbm(session);

  // --- Kepala Sekolah: anonimisasi (tiket 44, anonimisasi.dart) ---

  /// Tidak bisa dibatalkan; mengembalikan pseudonim siswa, mis. `Siswa-7F3A`.
  Future<String> anonimkanSiswa(
    Session session,
    UuidValue idSiswa,
    String konfirmasiNama,
  ) => anonimisasi.anonimkanSiswa(
    session,
    idSiswa: idSiswa,
    konfirmasiNama: konfirmasiNama,
    sekarang: _sekarang(),
  );

  DateTime _sekarang() => DateTime.now().toUtc();
}
