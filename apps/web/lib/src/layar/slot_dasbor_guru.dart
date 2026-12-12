/// Titik sambung Dasbor Guru (Layar 3). Fitur baru menulis widget-nya di
/// berkas sendiri, lalu menambah satu baris di salah satu daftar di bawah;
/// `dasbor_guru.dart` tidak perlu diubah. Urutan daftar = urutan tampil.
///
/// Sesudah mengubah data siswa, widget memanggil `muatUlangDasborGuru(ref)`.
library;

import 'package:flutter/widgets.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';

import 'asesmen/asesmen_awal.dart';
import 'formulir_perangkat_kelas.dart';
import 'kelola_bab.dart';
import 'keterangan_level.dart';
import 'status_keanggotaan.dart';
import 'status_siswa.dart';

/// Tombol di header rombel, di sebelah Daftarkan Siswa. Pakai
/// `OutlinedButton.icon`: hanya Daftarkan Siswa yang memakai warna aksi.
typedef TombolRombel = Widget Function(RingkasanRombel rombel);

/// Bagian baris satu siswa. Kembalikan `null` bila tidak berlaku untuk siswa
/// itu. Dipanggil juga untuk siswa Lulus dan Pindah, jadi fitur yang hanya
/// untuk siswa aktif memeriksa `siswa.statusKeanggotaan` sendiri.
typedef BagianSiswa =
    Widget? Function(RingkasanRombel rombel, SiswaRombel siswa);

const List<TombolRombel> slotTombolRombel = [
  TombolKelolaBab.new,
  TombolPerangkatKelas.new,
];

/// Di bawah nama siswa: teks dan `Lencana`.
const List<BagianSiswa> slotKeteranganSiswa = [
  KeteranganLevel.new,
  LencanaStatusSiswa.baru,
  KeteranganSinkron.new,
];

/// Di sisi kanan baris siswa (di bawahnya pada HP).
const List<BagianSiswa> slotTombolSiswa = [
  tombolAsesmenAwal,
  // Tiket 42: Buat Token dan pengesahan (asesmen/asesmen_ulang.dart).
  TombolStatusKeanggotaan.new,
];
