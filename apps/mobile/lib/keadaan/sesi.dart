/// Sesi login akun dewasa atau Perangkat Kelas. Sesi disimpan di HP, sehingga
/// aplikasi tetap terbuka offline setelah pernah login.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'klien.dart';

class Sesi {
  const Sesi({
    required this.peran,
    required this.namaLengkap,
    required this.username,
    this.idRombelPerangkat,
  });

  final Peran peran;
  final String namaLengkap;

  /// Dipakai untuk memeriksa kata sandi saat logout Perangkat Kelas.
  final String username;

  /// Rombel yang terikat ke akun Perangkat Kelas.
  final String? idRombelPerangkat;

  Map<String, dynamic> keJson() => {
        'peran': peran.kode,
        'namaLengkap': namaLengkap,
        'username': username,
        'idRombelPerangkat': idRombelPerangkat,
      };

  static Sesi dariJson(Map<String, dynamic> json) => Sesi(
        peran: Peran.dariKode(json['peran'] as String),
        namaLengkap: json['namaLengkap'] as String,
        username: json['username'] as String,
        idRombelPerangkat: json['idRombelPerangkat'] as String?,
      );
}

/// Login gagal; [pesan] siap ditampilkan ke pengguna.
class GagalMasuk implements Exception {
  const GagalMasuk(this.pesan);
  final String pesan;

  @override
  String toString() => pesan;
}

/// Peran yang memakai aplikasi ini. Guru Kelas dan Kepala Sekolah memakai
/// JeniuzKids Sekolah (ADR-0008).
const _peranAplikasi = {Peran.wali, Peran.relawanTbm, Peran.perangkatKelas};

class SesiNotifier extends Notifier<Sesi?> {
  @override
  Sesi? build() {
    final json = ref.read(penyimpananProvider).sesi;
    return json == null ? null : Sesi.dariJson(json);
  }

  Future<void> masuk(String username, String kataSandi) async {
    final hasil = await _login(username, kataSandi);
    final peran = Peran.dariKode(hasil.peran);
    if (!_peranAplikasi.contains(peran)) {
      throw const GagalMasuk(
        'Akun guru dan kepala sekolah dipakai di JeniuzKids Sekolah, '
        'bukan di aplikasi ini.',
      );
    }
    await ref.read(manajerTokenProvider).updateSignedInUser(hasil.token);
    final sesi = Sesi(
      peran: peran,
      namaLengkap: hasil.namaLengkap,
      username: username.trim(),
      idRombelPerangkat: hasil.idRombelPerangkat?.toString(),
    );
    await ref.read(penyimpananProvider).simpanSesi(sesi.keJson());
    state = sesi;
  }

  /// Memeriksa kata sandi akun yang sedang masuk ke server, untuk logout
  /// bersandi Perangkat Kelas.
  Future<void> periksaKataSandi(String kataSandi) async {
    final sesi = state;
    if (sesi == null) return;
    final hasil = await _login(sesi.username, kataSandi);
    // Token baru menggantikan yang lama, agar `keluar` mencabut yang terbaru.
    await ref.read(manajerTokenProvider).updateSignedInUser(hasil.token);
  }

  Future<void> keluar() async {
    // Mencabut token di server bila terjangkau; token lokal tetap dihapus.
    await ref.read(manajerTokenProvider).signOutDevice();
    await ref.read(penyimpananProvider).simpanSesi(null);
    state = null;
  }

  Future<HasilLogin> _login(String username, String kataSandi) async {
    try {
      return await ref.read(klienProvider).akun.login(username.trim(), kataSandi);
    } on GalatJeniuzKids catch (g) {
      throw GagalMasuk(_pesanGalatLogin(g));
    } on Exception {
      throw const GagalMasuk(
        'Server tidak terjangkau. Periksa sambungan HP ke hotspot, '
        'atau ganti alamat server.',
      );
    }
  }
}

/// Pesan galat login, sama dengan JeniuzKids Sekolah. Kode yang belum
/// dikenal aplikasi ini memakai pesan dari server.
String _pesanGalatLogin(GalatJeniuzKids g) {
  final kode = KodeGalat.values.where((k) => k.kode == g.kode).firstOrNull;
  return switch (kode) {
    KodeGalat.loginGagal =>
      'Nama pengguna atau kata sandi salah. Periksa lalu coba lagi.',
    KodeGalat.terlaluBanyakPercobaan =>
      'Terlalu banyak percobaan masuk. Tunggu 15 menit, lalu coba lagi.',
    _ => g.pesan,
  };
}

final sesiProvider = NotifierProvider<SesiNotifier, Sesi?>(SesiNotifier.new);
