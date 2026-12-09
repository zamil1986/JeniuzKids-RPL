import 'package:flutter/widgets.dart';

/// Warna design system JeniuzKids, tema Terang (satu-satunya tema aplikasi v1).
///
/// Aturan (ADR-0007):
/// - [galat] hanya untuk galat sistem dan tombol Anonimkan. Status siswa tidak pernah merah.
/// - Wajib Ulang/Remedial Bab memakai amber ([babWajibUlang]), bukan oranye.
/// - Level dan kompetensi tidak diberi warna.
/// - Offline berwarna abu hangat ([offline]) karena offline adalah keadaan normal.
abstract final class WarnaJeniuzKids {
  static const kertas = Color(0xFFF4F9FB);
  static const permukaan = Color(0xFFFFFFFF);
  static const permukaanRedup = Color(0xFFE6F1F6);
  static const garis = Color(0xFFCFE0E8);
  static const garisKuat = Color(0xFF5F7884);
  static const tinta = Color(0xFF14303C);
  static const tintaLembut = Color(0xFF3F5966);

  /// Tombol aksi utama (biru turunan logo, ADR-0009). Paling banyak satu per layar.
  static const aksi = Color(0xFF1F6B88);
  static const aksiTekan = Color(0xFF17546B);
  static const padaAksi = Color(0xFFFFFFFF);
  static const aksiLembut = Color(0xFFDCEDF5);

  static const babTuntas = Color(0xFF3E6B2A);
  static const babTuntasLembut = Color(0xFFE4F1DA);

  static const babWajibUlang = Color(0xFFF2B33D);
  static const padaBabWajibUlang = Color(0xFF3A2A00);
  static const babWajibUlangLembut = Color(0xFFFDF0D2);
  static const babWajibUlangTeks = Color(0xFF7A4B00);

  static const babSiap = Color(0xFF2D4F8F);
  static const babSiapLembut = Color(0xFFE3E9F6);

  static const pendampingan = Color(0xFF6B4E8F);
  static const pendampinganLembut = Color(0xFFEEE7F5);

  static const galat = Color(0xFFB3243A);
  static const padaGalat = Color(0xFFFFFFFF);
  static const galatLembut = Color(0xFFFBE4E7);

  static const offline = Color(0xFF56646B);
  static const offlineLembut = Color(0xFFE7ECEE);

  /// Pita Mode Demo (hanya tampil bila DEMO_MODE=true).
  static const demo = Color(0xFF14303C);
  static const demoGaris = Color(0xFF2E4A57);
  static const padaDemo = Color(0xFFF4F9FB);
}
