import 'package:flutter/widgets.dart';

/// Satu-satunya tempat memilih ikon Phosphor untuk JeniuzKids.
/// Widget memakai nama domain, bukan nama Phosphor. Jangan memakai emoji di UI.
///
/// Huruf ikon Phosphor Bold dan Fill dibundel di `assets/ikon/` (ADR-0010).
/// Kode glyph diambil dari phosphor_flutter 2.1.0; komentar di ujung baris
/// adalah nama ikon Phosphor-nya.
abstract final class IkonJeniuzKids {
  static const _paket = 'jeniuzkids_tampilan';
  static const _bold = 'PhosphorBold';
  static const _fill = 'PhosphorFill';

  /// Bab Tuntas
  static const IconData tuntas = IconData(
    0xe184,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // checkCircle

  /// Wajib Ulang, Remedial Bab
  static const IconData wajibUlang = IconData(
    0xe038,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // arrowCounterClockwise

  /// Bab Siap Dikerjakan
  static const IconData siap = IconData(
    0xe3d2,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // playCircle

  /// Bab Disarankan
  static const IconData disarankan = IconData(
    0xe46a,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // star

  /// Bintang yang didapat di Hasil Latihan
  static const IconData bintang = IconData(
    0xe46a,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // star

  /// Bintang yang belum didapat
  static const IconData bintangKosong = IconData(
    0xe46a,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // star

  /// Dengarkan soal (memutar file audio paket)
  static const IconData audio = IconData(
    0xe44a,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // speakerHigh

  /// Kompetensi Literasi
  static const IconData literasi = IconData(
    0xe0e6,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // bookOpen

  /// Kompetensi Numerasi
  static const IconData numerasi = IconData(
    0xe31e,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // mathOperations

  /// Siap Asesmen Ulang
  static const IconData siapAsesmenUlang = IconData(
    0xe0ce,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // bell

  /// Uji Asesmen Awal
  static const IconData ujiAsesmenAwal = IconData(
    0xe198,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // clipboardText

  /// Perlu Pendampingan Khusus
  static const IconData pendampingan = IconData(
    0xe810,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // handHeart

  /// Lulus Fase
  static const IconData lulusFase = IconData(
    0xe62c,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // graduationCap

  /// Offline
  static const IconData offline = IconData(
    0xe1b6,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // cloudSlash

  /// Online, semua terkirim
  static const IconData online = IconData(
    0xe1b0,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // cloudCheck

  /// Sinkronkan Sekarang
  static const IconData sinkronkan = IconData(
    0xe094,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // arrowsClockwise

  /// Pesan galat sistem
  static const IconData galat = IconData(
    0xe4e2,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // warningCircle

  /// Pemberitahuan netral
  static const IconData info = IconData(
    0xe2ce,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // info

  /// Hapus angka di numpad
  static const IconData hapus = IconData(
    0xe0ae,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // backspace

  /// Numpad dijeda setelah 5 kali salah
  static const IconData jeda = IconData(
    0xe308,
    fontFamily: _fill,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // lockSimple

  /// Ganti Teman (ganti profil anak)
  static const IconData gantiTeman = IconData(
    0xe756,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // userSwitch

  /// Anonimkan siswa
  static const IconData anonimkan = IconData(
    0xe224,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // eyeSlash

  /// Unduh paket offline
  static const IconData unduh = IconData(
    0xe20c,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // downloadSimple

  /// HP Bersama / Perangkat Kelas, terakhir sinkron
  static const IconData perangkat = IconData(
    0xe1e0,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // deviceMobile

  /// Mode Demo
  static const IconData demo = IconData(
    0xe79e,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // flask

  /// Antrean Tertunda, waktu
  static const IconData waktu = IconData(
    0xe19a,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // clock

  /// Tutup
  static const IconData tutup = IconData(
    0xe4f6,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // x

  /// Lanjut
  static const IconData lanjut = IconData(
    0xe13a,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // caretRight

  /// Jawaban terpilih, Diterima
  static const IconData centang = IconData(
    0xe182,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // check

  /// Keluar (logout)
  static const IconData keluar = IconData(
    0xe42a,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // signOut

  /// Tambah (siswa, bab, soal)
  static const IconData tambah = IconData(
    0xe3d4,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // plus

  /// Ubah isi yang sudah ada
  static const IconData ubah = IconData(
    0xe3b4,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // pencilSimple

  /// Unggah berkas audio atau gambar
  static const IconData unggah = IconData(
    0xe4c0,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // uploadSimple

  /// Kembali ke layar sebelumnya
  static const IconData kembali = IconData(
    0xe058,
    fontFamily: _bold,
    fontPackage: _paket,
    matchTextDirection: true,
  ); // arrowLeft

  /// Semua ikon menurut nama domain, untuk galeri dan uji.
  static const Map<String, IconData> semua = {
    'tuntas': tuntas,
    'wajibUlang': wajibUlang,
    'siap': siap,
    'disarankan': disarankan,
    'bintang': bintang,
    'bintangKosong': bintangKosong,
    'audio': audio,
    'literasi': literasi,
    'numerasi': numerasi,
    'siapAsesmenUlang': siapAsesmenUlang,
    'ujiAsesmenAwal': ujiAsesmenAwal,
    'pendampingan': pendampingan,
    'lulusFase': lulusFase,
    'offline': offline,
    'online': online,
    'sinkronkan': sinkronkan,
    'galat': galat,
    'info': info,
    'hapus': hapus,
    'jeda': jeda,
    'gantiTeman': gantiTeman,
    'anonimkan': anonimkan,
    'unduh': unduh,
    'perangkat': perangkat,
    'demo': demo,
    'waktu': waktu,
    'tutup': tutup,
    'lanjut': lanjut,
    'centang': centang,
    'keluar': keluar,
    'tambah': tambah,
    'ubah': ubah,
    'unggah': unggah,
    'kembali': kembali,
  };
}
