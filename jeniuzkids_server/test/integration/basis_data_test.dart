@Tags(['integration'])
library;

import 'package:test/test.dart';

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

    test('migrasi jeniuzkids_server sudah diterapkan', () async {
      final session = sessionBuilder.build();

      final hasil = await session.db.unsafeQuery(
        "SELECT version FROM serverpod_migrations WHERE module = 'jeniuzkids'",
      );

      expect(hasil, hasLength(1));
    });
  });
}
