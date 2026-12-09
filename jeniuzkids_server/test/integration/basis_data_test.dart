@Tags(['integration'])
library;

import 'dart:io';

import 'package:test/test.dart';

import '../../tool/sql_tangan.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Server terhubung ke PostgreSQL dari docker compose', (
    sessionBuilder,
    endpoints,
  ) {
    test('basis datanya PostgreSQL 16', () async {
      final session = sessionBuilder.build();

      final hasil = await session.db.unsafeQuery('SHOW server_version_num');

      final versi = int.parse(hasil.first.first as String);
      expect(versi ~/ 10000, 16);
    });

    test('basis data kosong sampai di migrasi terbaru', () async {
      final session = sessionBuilder.build();

      final hasil = await session.db.unsafeQuery(
        "SELECT version FROM serverpod_migrations WHERE module = 'jeniuzkids'",
      );

      expect(hasil.map((b) => b.first), [
        versiTerbaru(Directory('migrations')),
      ]);
    });

    test('SQL tangan ikut terpasang dari basis data kosong', () async {
      final session = sessionBuilder.build();

      final index = await session.db.unsafeQuery(
        "SELECT 1 FROM pg_indexes WHERE indexname = 'uq_token_aktif'",
      );
      final level = await session.db.unsafeQuery(
        'SELECT count(*) FROM level_pembelajaran',
      );

      expect(index, hasLength(1));
      expect(level.first.first, 3);
    });
  });
}
