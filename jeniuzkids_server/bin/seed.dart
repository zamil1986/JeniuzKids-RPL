/// Mengosongkan basis data lalu mengisi ulang seed SD Negeri Jlarem 1
/// (PRD §10). SEMUA data dan akun yang ada dihapus.
///
///   . ./env-lokal.sh && dart run bin/seed.dart   # dari jeniuzkids_server/
///
/// Skema harus sudah dimigrasi (server pernah menyala dengan
/// `--apply-migrations`). Mode Demo memanggil fungsi yang sama lewat
/// `demo.resetDataDemo`.
library;

import 'dart:io';

import 'package:jeniuzkids_server/src/generated/serverpod.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';

Future<void> main(List<String> args) async {
  final pod = Serverpod(args);
  pod.initializeAuthServices(tokenManagerBuilders: [JwtConfigFromPasswords()]);
  await pod.withSession(
    (session) => pulihkanSeedJlarem(session, sekarang: DateTime.now().toUtc()),
    enableLogging: false,
  );
  stdout.writeln('Seed SD Negeri Jlarem 1 selesai dipulihkan.');
  await pod.shutdown(exitProcess: false);
}
