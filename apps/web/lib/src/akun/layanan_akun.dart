import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

import 'penyimpanan_sesi.dart';

/// Pintu JeniuzKids Sekolah ke endpoint akun server. Uji widget menggantinya
/// dengan server palsu lewat `layananAkunProvider.overrideWithValue`.
abstract interface class LayananAkun {
  /// `akun.login(username, kataSandi)`. Galat bisnis datang sebagai
  /// `GalatJeniuzKids` (403, 422, 429).
  Future<HasilLogin> masuk(String username, String kataSandi);

  /// Mencabut token di server bila terjangkau, lalu melupakannya di
  /// peramban ini.
  Future<void> keluar();

  /// Memuat token tersimpan lalu memeriksanya ke server. `false` bila tidak
  /// ada token atau server menolaknya (kedaluwarsa, tidak sah); token itu
  /// sudah dilupakan. Gangguan jaringan diteruskan sebagai galat.
  Future<bool> pulihkan();
}

/// Layanan akun yang dipasang di `main.dart`.
final layananAkunProvider = Provider<LayananAkun>(
  (ref) => throw UnimplementedError(
    'layananAkunProvider wajib di-override di main.dart atau di uji.',
  ),
);

/// Kunci token JWT di [PenyimpananSesi].
const kunciToken = 'jeniuzkids.token';

/// [LayananAkun] sungguhan lewat klien Serverpod. Token JWT (termasuk hasil
/// pembaruan otomatis) disimpan di [PenyimpananSesi], sehingga sesi bertahan
/// saat halaman dimuat ulang.
final class LayananAkunServerpod implements LayananAkun {
  ///
  /// [httpKlien] menggantikan klien HTTP bawaan; uji memakainya untuk server
  /// palsu.
  LayananAkunServerpod(
    String alamatServer,
    PenyimpananSesi penyimpanan, {
    http.Client? httpKlien,
  }) : _klien = Client(alamatServer, httpClientOverride: httpKlien),
       _sesi = ClientAuthSessionManager(
         storage: CachedClientAuthSuccessStorage(
           delegate: KeyValueClientAuthSuccessStorage(
             keyValueStorage: _KunciNilai(penyimpanan),
             authSuccessStorageKey: kunciToken,
           ),
         ),
       ) {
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

  /// Mencabut token di server bila terjangkau (sama dengan JeniuzKids di HP);
  /// token di peramban tetap dihapus walau server tak terjangkau.
  @override
  Future<void> keluar() => _sesi.signOutDevice();

  @override
  Future<bool> pulihkan() async {
    await _sesi.restore();
    if (!_sesi.isAuthenticated) return false;
    // Token refresh ditolak atau `status.isSignedIn` false → modul auth
    // mengeluarkan perangkat ini dan menghapus token tersimpan.
    await _sesi.validateAuthentication();
    return _sesi.isAuthenticated;
  }
}

final class _KunciNilai implements KeyValueStorage {
  _KunciNilai(this._penyimpanan);

  final PenyimpananSesi _penyimpanan;

  @override
  Future<String?> get(String key) => _penyimpanan.baca(key);

  @override
  Future<void> set(String key, String? value) => _penyimpanan.tulis(key, value);
}
