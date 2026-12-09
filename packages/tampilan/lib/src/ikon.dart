import 'package:flutter/widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Satu-satunya tempat memilih ikon Phosphor untuk JeniuzKids.
/// Widget memakai nama domain, bukan nama Phosphor. Jangan memakai emoji di UI.
abstract final class IkonJeniuzKids {
  /// Bab Tuntas
  static const IconData tuntas = PhosphorIconsFill.checkCircle;

  /// Wajib Ulang, Remedial Bab
  static const IconData wajibUlang = PhosphorIconsBold.arrowCounterClockwise;

  /// Bab Siap Dikerjakan
  static const IconData siap = PhosphorIconsFill.playCircle;

  /// Bab Disarankan
  static const IconData disarankan = PhosphorIconsFill.star;

  /// Bintang yang didapat di Hasil Latihan
  static const IconData bintang = PhosphorIconsFill.star;

  /// Bintang yang belum didapat
  static const IconData bintangKosong = PhosphorIconsBold.star;

  /// Dengarkan soal (memutar file audio paket)
  static const IconData audio = PhosphorIconsFill.speakerHigh;

  /// Kompetensi Literasi
  static const IconData literasi = PhosphorIconsBold.bookOpen;

  /// Kompetensi Numerasi
  static const IconData numerasi = PhosphorIconsBold.mathOperations;

  /// Siap Asesmen Ulang
  static const IconData siapAsesmenUlang = PhosphorIconsFill.bell;

  /// Uji Asesmen Awal
  static const IconData ujiAsesmenAwal = PhosphorIconsBold.clipboardText;

  /// Perlu Pendampingan Khusus
  static const IconData pendampingan = PhosphorIconsFill.handHeart;

  /// Lulus Fase
  static const IconData lulusFase = PhosphorIconsFill.graduationCap;

  /// Offline
  static const IconData offline = PhosphorIconsBold.cloudSlash;

  /// Online, semua terkirim
  static const IconData online = PhosphorIconsBold.cloudCheck;

  /// Sinkronkan Sekarang
  static const IconData sinkronkan = PhosphorIconsBold.arrowsClockwise;

  /// Pesan galat sistem
  static const IconData galat = PhosphorIconsFill.warningCircle;

  /// Pemberitahuan netral
  static const IconData info = PhosphorIconsFill.info;

  /// Hapus angka di numpad
  static const IconData hapus = PhosphorIconsBold.backspace;

  /// Numpad dijeda setelah 5 kali salah
  static const IconData jeda = PhosphorIconsFill.lockSimple;

  /// Ganti Teman (ganti profil anak)
  static const IconData gantiTeman = PhosphorIconsBold.userSwitch;

  /// Anonimkan siswa
  static const IconData anonimkan = PhosphorIconsBold.eyeSlash;

  /// Unduh paket offline
  static const IconData unduh = PhosphorIconsBold.downloadSimple;

  /// HP Bersama / Perangkat Kelas, terakhir sinkron
  static const IconData perangkat = PhosphorIconsBold.deviceMobile;

  /// Mode Demo
  static const IconData demo = PhosphorIconsBold.flask;

  /// Antrean Tertunda, waktu
  static const IconData waktu = PhosphorIconsBold.clock;

  /// Tutup
  static const IconData tutup = PhosphorIconsBold.x;

  /// Lanjut
  static const IconData lanjut = PhosphorIconsBold.caretRight;

  /// Jawaban terpilih, Diterima
  static const IconData centang = PhosphorIconsBold.check;
}
