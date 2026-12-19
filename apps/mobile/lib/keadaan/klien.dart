/// Alamat server (K-1, ADR-0012) dan klien Serverpod yang memakainya.
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart';

import '../data/basis_data.dart';
import '../data/penyimpanan_lokal.dart';
import 'mode_demo.dart';

/// Diisi di `main()` setelah `SharedPreferences.getInstance()`.
final penyimpananProvider = Provider<PenyimpananLokal>(
  (ref) => throw UnimplementedError('penyimpananProvider wajib di-override'),
);

/// Alamat bawaan dari `--dart-define=ALAMAT_SERVER=...`. Tanpa dart-define,
/// alamat emulator Android ke laptop pengembang.
final alamatBawaanProvider = Provider<String>(
  (ref) => normalkanAlamatServer(
        const String.fromEnvironment(
          'ALAMAT_SERVER',
          defaultValue: 'http://10.0.2.2:8080',
        ),
      ) ??
      'http://10.0.2.2:8080/',
);

/// Klien HTTP untuk Serverpod; `null` berarti klien bawaan. Uji menggantinya
/// dengan server palsu.
final httpKlienProvider = Provider<http.Client?>((ref) => null);

/// Klien HTTP yang benar-benar dipakai ke server: [httpKlienProvider],
/// dibungkus [KlienPemutus] saat Mode Demo hidup agar toggle Offline bisa
/// memutus semua panggilan. Pembungkus ini hidup lebih lama daripada
/// [klienProvider] (dibuat ulang saat alamat server diganti), jadi klien
/// Serverpod tidak boleh menutupnya; klien bawaan ditutup di sini.
final httpServerProvider = Provider<http.Client?>((ref) {
  final dalam = ref.watch(httpKlienProvider);
  if (!ref.watch(modeDemoProvider)) return dalam;
  final bawaan = dalam == null ? http.Client() : null;
  if (bawaan != null) ref.onDispose(bawaan.close);
  return KlienPemutus(
    dalam ?? bawaan!,
    () => ref.read(offlineDemoProvider),
  );
});

/// Mengubah isian pengguna menjadi alamat server, mis. `192.168.43.10:8080`
/// menjadi `http://192.168.43.10:8080/`. `null` bila bukan alamat.
String? normalkanAlamatServer(String masukan) {
  var teks = masukan.trim();
  if (teks.isEmpty || teks.contains(RegExp(r'\s'))) return null;
  if (!teks.contains('://')) teks = 'http://$teks';
  final uri = Uri.tryParse(teks);
  if (uri == null ||
      (uri.scheme != 'http' && uri.scheme != 'https') ||
      uri.host.isEmpty) {
    return null;
  }
  return teks.endsWith('/') ? teks : '$teks/';
}

/// Alamat server yang dipakai klien: isian "Ganti alamat server" bila ada,
/// selain itu alamat bawaan.
class AlamatServer extends Notifier<String> {
  @override
  String build() =>
      ref.watch(penyimpananProvider).alamatServer ??
      ref.watch(alamatBawaanProvider);

  /// Menyimpan alamat baru. Mengembalikan `false` bila isian bukan alamat.
  Future<bool> ganti(String masukan) async {
    final alamat = normalkanAlamatServer(masukan);
    if (alamat == null) return false;
    await ref.read(penyimpananProvider).simpanAlamatServer(alamat);
    state = alamat;
    return true;
  }
}

final alamatServerProvider =
    NotifierProvider<AlamatServer, String>(AlamatServer.new);

/// Klien `jeniuzkids_client` ke alamat server saat ini. Token JWT disimpan
/// lewat [ClientAuthSessionManager] di [PenyimpananLokal] dan diperbarui
/// otomatis dengan `refreshJwtTokens` (ADR-0014).
final klienProvider = Provider<Client>((ref) {
  final klien = Client(
    ref.watch(alamatServerProvider),
    httpClientOverride: ref.watch(httpServerProvider),
    connectionTimeout: const Duration(seconds: 10),
  );
  final manajer = ClientAuthSessionManager(
    caller: klien.modules.auth,
    storage: KeyValueClientAuthSuccessStorage(
      keyValueStorage: ref.watch(penyimpananProvider),
    ),
  );
  klien.authKeyProvider = manajer;
  unawaited(manajer.restore());
  ref.onDispose(klien.close);
  return klien;
});

/// Pengelola token JWT milik [klienProvider].
final manajerTokenProvider = Provider<ClientAuthSessionManager>(
  (ref) => ref.watch(klienProvider).authKeyProvider! as ClientAuthSessionManager,
);

/// Basis data offline di HP (PRD §4.1).
final basisDataProvider = Provider<JeniuzKidsOfflineDb>((ref) {
  final db = JeniuzKidsOfflineDb.diPerangkat();
  ref.onDispose(db.close);
  return db;
});
