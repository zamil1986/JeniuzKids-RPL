import 'src/generated/serverpod.dart';

/// Titik awal server JeniuzKids.
///
/// Konfigurasi basis data dibaca dari `config/<mode>.yaml`, lalu ditimpa oleh
/// variabel lingkungan `SERVERPOD_DATABASE_*` dan `SERVERPOD_PASSWORD_database`
/// yang diturunkan dari `.env` root (lihat `compose.yaml` dan `env-lokal.sh`).
Future<void> run(List<String> args) async {
  final pod = Serverpod(args);
  await pod.start();
}
