/// Sesi login akun dewasa atau Perangkat Kelas. Sesi disimpan di HP, sehingga
/// aplikasi tetap terbuka offline setelah pernah login.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import '../data/sandi_lokal.dart';
import 'data_hp.dart';
import 'jam.dart';
import 'klien.dart';

class Sesi {
  const Sesi({
    required this.idPengguna,
    required this.peran,
    required this.namaLengkap,
    required this.username,
    this.idRombelPerangkat,
  });

  /// Id akun di server. Untuk wali dan Relawan TBM, inilah `id_pendamping` di
  /// `profil_anak` dan `antrean_latihan`.
  final String idPengguna;
  final Peran peran;
  final String namaLengkap;

  /// Dipakai untuk memeriksa kata sandi saat logout Perangkat Kelas.
  final String username;

  /// Rombel yang terikat ke akun Perangkat Kelas.
  final String? idRombelPerangkat;

  Map<String, dynamic> keJson() => {
        'idPengguna': idPengguna,
        'peran': peran.kode,
        'namaLengkap': namaLengkap,
        'username': username,
        'idRombelPerangkat': idRombelPerangkat,
      };

  /// `null` untuk sesi yang disimpan sebelum id akun dicatat; pengguna masuk
  /// sekali lagi.
  static Sesi? dariJson(Map<String, dynamic> json) {
    final idPengguna = json['idPengguna'] as String?;
    if (idPengguna == null) return null;
    return Sesi(
      idPengguna: idPengguna,
      peran: Peran.dariKode(json['peran'] as String),
      namaLengkap: json['namaLengkap'] as String,
      username: json['username'] as String,
      idRombelPerangkat: json['idRombelPerangkat'] as String?,
    );
  }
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
    final penyimpanan = ref.read(penyimpananProvider);
    if (peran == Peran.perangkatKelas) {
      final hash = await ref.read(penyandiLokalProvider).buat(kataSandi);
      await penyimpanan.simpanSandiPerangkat(hashSandiKeJson(hash));
      await penyimpanan.simpanGagalSandi(const []);
    } else if (penyimpanan.sandiPerangkat != null) {
      // Pengalih peran Mode Demo bisa berpindah langsung dari Perangkat Kelas.
      await penyimpanan.simpanSandiPerangkat(null);
      await penyimpanan.simpanGagalSandi(const []);
    }
    final idPengguna = hasil.token.authUserId.toString();
    final kunciAkun = username.trim().toLowerCase();
    final idLama = penyimpanan.idAkun[kunciAkun];
    if (idLama != null && idLama != idPengguna) {
      // Username yang sama dengan id baru: seed server sudah dipulihkan
      // (Reset Data Demo dari perangkat lain atau `bin/seed.dart`). Id siswa
      // dan bab di HP tidak berlaku lagi.
      await kosongkanDataHp(ref);
    }
    await penyimpanan.simpanIdAkun(kunciAkun, idPengguna);
    final sesi = Sesi(
      idPengguna: idPengguna,
      peran: peran,
      namaLengkap: hasil.namaLengkap,
      username: username.trim(),
      idRombelPerangkat: hasil.idRombelPerangkat?.toString(),
    );
    await penyimpanan.simpanSesi(sesi.keJson());
    state = sesi;
  }

  /// Memeriksa kata sandi untuk logout bersandi Perangkat Kelas, di HP
  /// terhadap hash yang disimpan saat login, sehingga bisa offline. 5 kali
  /// salah → terkunci 30 detik. Sesi lama tanpa hash tersimpan diperiksa ke
  /// server seperti dulu.
  Future<void> periksaKataSandi(String kataSandi) async {
    final sesi = state;
    if (sesi == null) return;
    final penyimpanan = ref.read(penyimpananProvider);
    final hash = hashSandiDariJson(penyimpanan.sandiPerangkat);
    if (hash == null) {
      final hasil = await _login(sesi.username, kataSandi);
      await ref.read(manajerTokenProvider).updateSignedInUser(hasil.token);
      return;
    }
    final sekarang = ref.read(jamProvider)();
    final riwayat = penyimpanan.gagalSandi;
    if (_pembatasSandiKeluar.periksa(riwayat, sekarang) is Gagal) {
      throw const GagalMasuk(
        'Terlalu banyak kata sandi yang salah. Tunggu 30 detik, '
        'lalu coba lagi.',
      );
    }
    if (!await ref.read(penyandiLokalProvider).cocok(kataSandi, hash)) {
      await penyimpanan.simpanGagalSandi(
        _pembatasSandiKeluar.catatGagal(riwayat, sekarang),
      );
      throw const GagalMasuk('Kata sandi salah. Periksa lalu coba lagi.');
    }
    await penyimpanan.simpanGagalSandi(const []);
  }

  Future<void> keluar() async {
    // Mencabut token di server bila terjangkau; token lokal tetap dihapus.
    await ref.read(manajerTokenProvider).signOutDevice();
    await lupakan();
  }

  /// Menghapus sesi dan token di HP tanpa menghubungi server, mis. sesudah
  /// Reset Data Demo mematikan semua token.
  Future<void> lupakan() async {
    await ref.read(manajerTokenProvider).updateSignedInUser(null);
    final penyimpanan = ref.read(penyimpananProvider);
    await penyimpanan.simpanSandiPerangkat(null);
    await penyimpanan.simpanGagalSandi(const []);
    await penyimpanan.simpanSesi(null);
    state = null;
  }

  Future<HasilLogin> _login(String username, String kataSandi) async {
    try {
      return await ref
          .read(klienProvider)
          .akun
          .login(username.trim(), kataSandi);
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

/// Logout bersandi Perangkat Kelas: 5 kali salah → jeda 30 detik, sama
/// dengan PIN Profil (PRD §5.10).
const _pembatasSandiKeluar = PembatasPercobaan.pinProfil;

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
