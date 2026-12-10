import 'dart:convert';

import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pengaturan kecil yang tetap ada setelah aplikasi ditutup: alamat server
/// (K-1), sesi login, dan token JWT dari modul auth Serverpod.
///
/// Data latihan dan profil anak tidak di sini, melainkan di drift
/// (`JeniuzKidsOfflineDb`).
class PenyimpananLokal implements KeyValueStorage {
  PenyimpananLokal(this._prefs);

  final SharedPreferences _prefs;

  static const _kunciAlamat = 'alamat_server';
  static const _kunciSesi = 'sesi';
  static const _kunciSandiPerangkat = 'sandi_perangkat';
  static const _kunciGagalSandi = 'gagal_sandi_perangkat';

  /// Alamat yang pernah diisi lewat "Ganti alamat server", atau `null`.
  String? get alamatServer => _prefs.getString(_kunciAlamat);

  Future<void> simpanAlamatServer(String alamat) =>
      _prefs.setString(_kunciAlamat, alamat);

  /// Sesi login terakhir (tanpa token), atau `null` bila belum masuk.
  Map<String, dynamic>? get sesi {
    final teks = _prefs.getString(_kunciSesi);
    return teks == null ? null : jsonDecode(teks) as Map<String, dynamic>;
  }

  Future<void> simpanSesi(Map<String, dynamic>? sesi) => sesi == null
      ? _prefs.remove(_kunciSesi)
      : _prefs.setString(_kunciSesi, jsonEncode(sesi));

  /// Hash kata sandi Perangkat Kelas (lihat `sandi_lokal.dart`), atau `null`.
  Map<String, dynamic>? get sandiPerangkat {
    final teks = _prefs.getString(_kunciSandiPerangkat);
    return teks == null ? null : jsonDecode(teks) as Map<String, dynamic>;
  }

  Future<void> simpanSandiPerangkat(Map<String, Object>? hash) => hash == null
      ? _prefs.remove(_kunciSandiPerangkat)
      : _prefs.setString(_kunciSandiPerangkat, jsonEncode(hash));

  /// Waktu kata sandi logout Perangkat Kelas salah, untuk pembatas percobaan.
  List<DateTime> get gagalSandi => [
    for (final w in _prefs.getStringList(_kunciGagalSandi) ?? const <String>[])
      DateTime.parse(w),
  ];

  Future<void> simpanGagalSandi(List<DateTime> waktu) => waktu.isEmpty
      ? _prefs.remove(_kunciGagalSandi)
      : _prefs.setStringList(_kunciGagalSandi, [
          for (final w in waktu) w.toUtc().toIso8601String(),
        ]);

  /// Dipakai `ClientAuthSessionManager` untuk menyimpan token JWT.
  @override
  Future<String?> get(String key) async => _prefs.getString(key);

  @override
  Future<void> set(String key, String? value) async {
    if (value == null) {
      await _prefs.remove(key);
    } else {
      await _prefs.setString(key, value);
    }
  }
}
