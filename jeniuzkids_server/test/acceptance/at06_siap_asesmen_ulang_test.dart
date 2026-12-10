@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/bantuan_sinkron.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-6 (PRD §11, REQ-F05): 8/10 → `BERLATIH` (80,00); bab ke-9 tersinkron →
/// `SIAP_ASESMEN_ULANG` (90,00) dalam respons sinkron yang sama.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-6 Siap Asesmen Ulang', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa budi;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      budi = await siswaSeed(db, 'Budi');
    });

    test('8/10 tetap BERLATIH 80,00; Bab 9 tuntas → SIAP_ASESMEN_ULANG 90,00 '
        'dalam respons yang sama', () async {
      final wali = await bantuan.wali();
      final bab9 = await babSeed(db, 9);

      final belum = await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budi, bab9, 70)]),
      );
      final r1 = belum.ringkasan(budi);
      expect(
        (r1.idLevelAktif, r1.persentaseProgres, r1.statusBelajar),
        ('LEVEL_1', 80.0, 'BERLATIH'),
      );

      final siap = await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budi, bab9, 90)]),
      );
      final r2 = siap.ringkasan(budi);
      expect(
        (r2.idLevelAktif, r2.persentaseProgres, r2.statusBelajar),
        ('LEVEL_1', 90.0, 'SIAP_ASESMEN_ULANG'),
      );
      expect(r2.statusBab, hasLength(10));
      final status = siap.statusBab(budi, bab9);
      expect(
        (status.skorBab, status.isTuntas, status.sumberTuntas),
        (90.0, true, 'LATIHAN'),
      );

      // Dasbor guru membaca kolom siswa, bukan respons ini.
      final tersimpan = await siswaSeed(db, 'Budi');
      expect(
        (tersimpan.persentaseProgres, tersimpan.statusBelajar),
        (90.0, 'SIAP_ASESMEN_ULANG'),
      );
    });
  });
}
