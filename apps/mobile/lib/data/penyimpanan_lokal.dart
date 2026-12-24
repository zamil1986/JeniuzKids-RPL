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
  static const _kunciGagalToken = 'gagal_token_perangkat';
  static const _kunciIdPerangkat = 'id_perangkat';
  static const _kunciIdAkun = 'id_akun';

  /// Id akun server terakhir per username (huruf kecil) yang pernah masuk di
  /// HP ini. Id yang berubah berarti seed server sudah dipulihkan.
  Map<String, String> get idAkun {
    final teks = _prefs.getString(_kunciIdAkun);
    if (teks == null) return const {};
    return (jsonDecode(teks) as Map<String, dynamic>).cast<String, String>();
  }

  Future<void> simpanIdAkun(String username, String id) => _prefs.setString(
    _kunciIdAkun,
    jsonEncode({...idAkun, username: id}),
  );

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
  List<DateTime> get gagalSandi => _waktu(_kunciGagalSandi);

  Future<void> simpanGagalSandi(List<DateTime> waktu) =>
      _simpanWaktu(_kunciGagalSandi, waktu);

  /// Waktu Token Sesi Asesmen salah di Perangkat Kelas, agar hitung mundurnya
  /// tetap benar setelah aplikasi dibuka ulang.
  List<DateTime> get gagalToken => _waktu(_kunciGagalToken);

  Future<void> simpanGagalToken(List<DateTime> waktu) =>
      _simpanWaktu(_kunciGagalToken, waktu);

  List<DateTime> _waktu(String kunci) => [
    for (final w in _prefs.getStringList(kunci) ?? const <String>[])
      DateTime.parse(w),
  ];

  Future<void> _simpanWaktu(String kunci, List<DateTime> waktu) => waktu.isEmpty
      ? _prefs.remove(kunci)
      : _prefs.setStringList(kunci, [
          for (final w in waktu) w.toUtc().toIso8601String(),
        ]);

  /// `id_perangkat` HP ini untuk sinkronisasi (PRD §8.1), atau `null` bila
  /// belum pernah sinkron. Dibuat sekali lalu tetap, juga saat akun berganti.
  String? get idPerangkat => _prefs.getString(_kunciIdPerangkat);

  Future<void> simpanIdPerangkat(String id) =>
      _prefs.setString(_kunciIdPerangkat, id);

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
