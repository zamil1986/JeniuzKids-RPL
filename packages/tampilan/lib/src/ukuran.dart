import 'package:flutter/widgets.dart';

import 'warna.dart';

/// Skala ruang (padding, gap) dalam dp.
abstract final class Ruang {
  static const double r1 = 4;
  static const double r2 = 8;
  static const double r3 = 12;
  static const double r4 = 16;
  static const double r6 = 24;
  static const double r8 = 32;
}

/// Tebal garis pemisah dan garis tepi tipis.
abstract final class TebalGaris {
  static const double tipis = 1;
}

/// Radius sudut.
abstract final class RadiusJeniuzKids {
  static const kecil = Radius.circular(8);
  static const sedang = Radius.circular(12);
  static const besar = Radius.circular(20);
  static const penuh = Radius.circular(9999);
}

/// Target sentuh minimum per register (dp).
abstract final class TargetSentuh {
  /// Layar anak (Latihan Anak, Perangkat Kelas): ≥ 64 dp.
  static const double anak = 64;

  /// Layar pendamping, guru, dan kepala sekolah: ≥ 48 dp.
  static const double pendamping = 48;
}

/// Ukuran `Numpad` (dp). Tiga tombol dan selanya muat di HP selebar 320 dp.
abstract final class UkuranNumpad {
  static const double lebarTombol = 88;
  static const double tinggiTombol = TargetSentuh.anak;

  /// Kotak isian di atas tombol, satu per angka.
  static const double lebarKotak = 48;
  static const double tinggiKotak = 56;

  /// Titik pengganti angka saat isian disembunyikan (PIN Profil).
  static const double titik = 16;
}

/// Lebar maksimum isi layar pendamping di layar lebar (dp). Di HP isi
/// memakai lebar penuh dikurangi [Ruang.r4] di kiri-kanan.
abstract final class LebarIsi {
  /// Formulir satu kolom, mis. layar login JeniuzKids Sekolah.
  static const double formulir = 420;

  /// Dasbor JeniuzKids Sekolah.
  static const double dasbor = 1200;
}

/// Bayangan kartu dan elemen melayang.
abstract final class Bayangan {
  static const kartu = [
    BoxShadow(color: Color(0x1414303C), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x0F14303C), offset: Offset(0, 2), blurRadius: 6),
  ];

  static const melayang = [
    BoxShadow(color: Color(0x1414303C), offset: Offset(0, 4), blurRadius: 8),
    BoxShadow(
      color: Color(0x2914303C),
      offset: Offset(0, 16),
      blurRadius: 32,
      spreadRadius: -4,
    ),
  ];
}

/// Cincin fokus: celah warna kertas 2 dp lalu garis tinta 3 dp.
abstract final class CincinFokus {
  static const celah = 2.0;
  static const tebal = 3.0;
  static const warnaCelah = WarnaJeniuzKids.kertas;
  static const warna = WarnaJeniuzKids.tinta;
}

/// Gerak: satu transisi lembut ≤ 300 ms, tanpa kilat atau kedip.
abstract final class Gerak {
  static const durasiMaksimal = Duration(milliseconds: 300);
  static const durasi = Duration(milliseconds: 200);
  static const kurva = Curves.easeOut;
}
