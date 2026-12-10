import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

/// Pintu JeniuzKids Sekolah ke endpoint akun server. Uji widget menggantinya
/// dengan server palsu lewat `layananAkunProvider.overrideWithValue`.
abstract interface class LayananAkun {
  /// `akun.login(username, kataSandi)`. Galat bisnis datang sebagai
  /// `GalatJeniuzKids` (403, 422, 429).
  Future<HasilLogin> masuk(String username, String kataSandi);

  /// Melupakan token di peramban ini.
  Future<void> keluar();
}

/// Layanan akun yang dipasang di `main.dart`.
final layananAkunProvider = Provider<LayananAkun>(
  (ref) => throw UnimplementedError(
    'layananAkunProvider wajib di-override di main.dart atau di uji.',
  ),
);

/// [LayananAkun] sungguhan lewat klien Serverpod. Token JWT hanya disimpan
/// di memori tab ini: memuat ulang halaman berarti login lagi.
final class LayananAkunServerpod implements LayananAkun {
  LayananAkunServerpod(String alamatServer)
    : _klien = Client(alamatServer),
      _sesi = ClientAuthSessionManager(storage: _PenyimpananMemori()) {
    _klien.authSessionManager = _sesi;
  }

  final Client _klien;
  final ClientAuthSessionManager _sesi;

  /// Klien yang sudah membawa token, untuk endpoint lain sesudah login.
  Client get klien => _klien;

  @override
  Future<HasilLogin> masuk(String username, String kataSandi) async {
    final hasil = await _klien.akun.login(username, kataSandi);
    await _sesi.updateSignedInUser(hasil.token);
    return hasil;
  }

  @override
  Future<void> keluar() => _sesi.updateSignedInUser(null);
}

final class _PenyimpananMemori implements ClientAuthSuccessStorage {
  AuthSuccess? _isi;

  @override
  Future<AuthSuccess?> get() async => _isi;

  @override
  Future<void> set(AuthSuccess? data) async => _isi = data;
}
