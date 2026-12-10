import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'layanan_akun.dart';

/// Akun yang sedang masuk di JeniuzKids Sekolah. Hanya Guru Kelas dan
/// Kepala Sekolah yang bisa punya sesi di sini.
final class Sesi {
  const Sesi({required this.peran, required this.namaLengkap});

  final Peran peran;
  final String namaLengkap;
}

/// Peran yang dilayani JeniuzKids Sekolah (PRD §9: Layar 3 dan Layar 5).
const peranSekolah = {Peran.guruKelas, Peran.kepalaSekolah};

/// Dilempar [PengelolaSesi.masuk] bila login berhasil tetapi perannya milik
/// aplikasi JeniuzKids di HP (Wali, Relawan TBM, Perangkat Kelas).
final class PeranBukanSekolah implements Exception {
  const PeranBukanSekolah(this.peran);

  final Peran peran;
}

final sesiProvider = NotifierProvider<PengelolaSesi, Sesi?>(PengelolaSesi.new);

class PengelolaSesi extends Notifier<Sesi?> {
  @override
  Sesi? build() => null;

  LayananAkun get _layanan => ref.read(layananAkunProvider);

  /// Login lalu buka sesi. Galat server diteruskan apa adanya; akun peran
  /// lain langsung dikeluarkan lagi dan menghasilkan [PeranBukanSekolah].
  Future<void> masuk(String username, String kataSandi) async {
    final hasil = await _layanan.masuk(username.trim(), kataSandi);
    final peran = Peran.dariKode(hasil.peran);
    if (!peranSekolah.contains(peran)) {
      await _layanan.keluar();
      throw PeranBukanSekolah(peran);
    }
    state = Sesi(peran: peran, namaLengkap: hasil.namaLengkap);
  }

  Future<void> keluar() async {
    await _layanan.keluar();
    state = null;
  }
}
