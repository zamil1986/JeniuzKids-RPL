import 'dart:ui' show FontVariation;

import 'package:flutter/painting.dart';

import 'warna.dart';

const _paket = 'jeniuzkids_tampilan';
const _keluarga = 'Nunito';

/// Gaya teks Nunito. Nunito adalah font variabel, jadi ketebalan diatur lewat
/// [FontWeight] dan sumbu `wght` sekaligus agar tampil sama di semua platform.
TextStyle _gaya(double ukuran, double tinggiBaris, int tebal) => TextStyle(
      package: _paket,
      fontFamily: _keluarga,
      fontSize: ukuran,
      height: tinggiBaris / ukuran,
      fontWeight: FontWeight.values[(tebal ~/ 100) - 1],
      fontVariations: [FontVariation('wght', tebal.toDouble())],
      color: WarnaJeniuzKids.tinta,
    );

/// Gaya teks register Anak (Layar 1 Latihan Anak dan Layar 6 Perangkat Kelas).
/// Teks ≥ 18 dp.
abstract final class TeksAnak {
  static final dasar = _gaya(22, 30, 700);
  static final judul = _gaya(32, 40, 800);
  static final bacaan = _gaya(24, 36, 700);
  static final tombol = _gaya(22, 28, 800);
  static final label = _gaya(18, 24, 700);
}

/// Gaya teks register Pendamping (semua layar selain layar anak).
abstract final class TeksPendamping {
  static final dasar = _gaya(16, 24, 500);
  static final angka = _gaya(40, 44, 800);
  static final judul = _gaya(24, 32, 800);
  static final subjudul = _gaya(20, 28, 700);
  static final isi = _gaya(16, 24, 500);
  static final keterangan = _gaya(14, 20, 600);
}
