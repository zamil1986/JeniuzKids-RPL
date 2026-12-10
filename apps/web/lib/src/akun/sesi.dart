import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'layanan_akun.dart';
import 'penyimpanan_sesi.dart';

/// Akun yang sedang masuk di JeniuzKids Sekolah. Hanya Guru Kelas dan
/// Kepala Sekolah yang bisa punya sesi di sini.
final class Sesi {
  const Sesi({required this.peran, required this.namaLengkap});

  final Peran peran;
  final String namaLengkap;

  String keJson() =>
      jsonEncode({'peran': peran.kode, 'namaLengkap': namaLengkap});

  /// `null` bila isinya rusak atau perannya bukan peran sekolah.
  static Sesi? dariJson(String json) {
    try {
      final peta = jsonDecode(json) as Map<String, dynamic>;
      final peran = Peran.dariKode(peta['peran'] as String);
      if (!peranSekolah.contains(peran)) return null;
      return Sesi(peran: peran, namaLengkap: peta['namaLengkap'] as String);
    } catch (_) {
      return null;
    }
  }
}

/// Kunci profil akun (peran, nama) di [PenyimpananSesi].
const kunciProfil = 'jeniuzkids.sesi';

/// Peran yang dilayani JeniuzKids Sekolah (PRD §9: Layar 3 dan Layar 5).
const peranSekolah = {Peran.guruKelas, Peran.kepalaSekolah};

/// Dilempar [PengelolaSesi.masuk] bila login berhasil tetapi perannya milik
/// aplikasi JeniuzKids di HP (Wali, Relawan TBM, Perangkat Kelas).
final class PeranBukanSekolah implements Exception {
  const PeranBukanSekolah(this.peran);

  final Peran peran;
}

/// Sesi yang sedang aktif. Saat aplikasi dibuka, statusnya memuat selama
/// sesi tersimpan dipulihkan dan diperiksa ke server.
final sesiProvider = AsyncNotifierProvider<PengelolaSesi, Sesi?>(
  PengelolaSesi.new,
);

class PengelolaSesi extends AsyncNotifier<Sesi?> {
  LayananAkun get _layanan => ref.read(layananAkunProvider);
  PenyimpananSesi get _penyimpanan => ref.read(penyimpananSesiProvider);

  /// Pulihkan sesi tersimpan. Token yang ditolak server → sesi dihapus dan
  /// kembali ke login. Server tak terjangkau → sesi tersimpan tetap dipakai;
  /// galat jaringan akan muncul di layar berikutnya.
  @override
  Future<Sesi?> build() async {
    final json = await _penyimpanan.baca(kunciProfil);
    if (json == null) return null;
    final sesi = Sesi.dariJson(json);
    if (sesi == null) {
      await _hapus();
      return null;
    }
    bool tokenSah;
    try {
      tokenSah = await _layanan.pulihkan();
    } catch (_) {
      tokenSah = true;
    }
    if (!tokenSah) {
      // Token sudah dilupakan oleh [LayananAkun.pulihkan].
      await _penyimpanan.tulis(kunciProfil, null);
      return null;
    }
    return sesi;
  }

  /// Login lalu buka sesi. Galat server diteruskan apa adanya; akun peran
  /// lain langsung dikeluarkan lagi dan menghasilkan [PeranBukanSekolah].
  Future<void> masuk(String username, String kataSandi) async {
    final hasil = await _layanan.masuk(username.trim(), kataSandi);
    final peran = Peran.dariKode(hasil.peran);
    if (!peranSekolah.contains(peran)) {
      await _layanan.keluar();
      throw PeranBukanSekolah(peran);
    }
    final sesi = Sesi(peran: peran, namaLengkap: hasil.namaLengkap);
    await _penyimpanan.tulis(kunciProfil, sesi.keJson());
    state = AsyncData(sesi);
  }

  Future<void> keluar() async {
    await _hapus();
    state = const AsyncData(null);
  }

  Future<void> _hapus() async {
    await _layanan.keluar();
    await _penyimpanan.tulis(kunciProfil, null);
  }
}
