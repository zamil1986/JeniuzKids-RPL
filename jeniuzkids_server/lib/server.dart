import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

import 'src/generated/serverpod.dart';

/// Titik awal server JeniuzKids.
///
/// Konfigurasi basis data dibaca dari `config/<mode>.yaml`, lalu ditimpa oleh
/// variabel lingkungan `SERVERPOD_DATABASE_*` dan `SERVERPOD_PASSWORD_database`
/// yang diturunkan dari `.env` root (lihat `compose.yaml` dan `env-lokal.sh`).
///
/// Token login adalah JWT dari modul auth Serverpod (ADR-0014). Kuncinya
/// dibaca dari `SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey` dan
/// `SERVERPOD_PASSWORD_jwtRefreshTokenHashPepper`, juga dari `.env`.
Future<void> run(List<String> args) async {
  final pod = Serverpod(args);
  pod.initializeAuthServices(tokenManagerBuilders: [JwtConfigFromPasswords()]);
  await pod.start();
}
