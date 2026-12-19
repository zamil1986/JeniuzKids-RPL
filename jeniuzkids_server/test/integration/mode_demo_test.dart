@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/demo/reset_demo.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'bantuan_sinkron.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Tiket 45, PRD §4 dan §8 `demo.resetDataDemo`: reset hanya berjalan bila
/// `DEMO_MODE=true`, dan mengembalikan seed Jlarem sehingga Budi kembali ke
/// 80% dan percobaan Bab 9 bisa dibuat ulang.
void main() {
  setUpAll(pasangLayananAuthUji);

  test('DEMO_MODE hanya aktif bila bernilai tepat "true"', () {
    expect(modeDemoDariLingkungan({'DEMO_MODE': 'true'}), isTrue);
    expect(modeDemoDariLingkungan({'DEMO_MODE': 'false'}), isFalse);
    expect(modeDemoDariLingkungan({'DEMO_MODE': 'TRUE'}), isFalse);
    expect(modeDemoDariLingkungan({'DEMO_MODE': '1'}), isFalse);
    expect(modeDemoDariLingkungan({}), isFalse);
  });

  withServerpod('Mode Demo', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
    });

    tearDown(() => bacaModeDemo = bacaModeDemoBawaan);

    test('DEMO_MODE mati → reset ditolak ERR_MODE_DEMO_MATI 403 dan data '
        'tidak tersentuh', () async {
      bacaModeDemo = () => false;
      final wali = await bantuan.wali();
      final budi = await siswaSeed(db, 'Budi');
      await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budi, await babSeed(db, 9), 90)]),
      );

      for (final akun in [
        await bantuan.guru(),
        await bantuan.kepsek(),
        wali,
      ]) {
        await expectLater(
          endpoints.demo.resetDataDemo(akun),
          melemparGalat('ERR_MODE_DEMO_MATI', 403),
        );
      }
      final tetap = await siswaSeed(db, 'Budi');
      expect((tetap.id, tetap.persentaseProgres), (budi.id, 90.0));
    });

    test('reset tanpa login ditolak walau DEMO_MODE hidup', () async {
      bacaModeDemo = () => true;
      await expectLater(
        endpoints.demo.resetDataDemo(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('Reset → Budi kembali ke 80%, akun lama tidak berlaku, dan '
        'percobaan Bab 9 bisa dibuat ulang', () async {
      bacaModeDemo = () => true;
      final wali = await bantuan.wali();
      final budiLama = await siswaSeed(db, 'Budi');
      final siap = await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budiLama, await babSeed(db, 9), 90)]),
      );
      expect(siap.ringkasan(budiLama).persentaseProgres, 90.0);

      // Peran mana pun boleh me-reset (PRD §8); di sini Perangkat Kelas.
      await endpoints.demo.resetDataDemo(await bantuan.perangkat3A());

      final budi = await siswaSeed(db, 'Budi');
      expect(budi.id, isNot(budiLama.id));
      expect(
        (budi.persentaseProgres, budi.statusBelajar),
        (80.0, 'BERLATIH'),
      );
      final bab9 = await babSeed(db, 9);
      expect(await riwayat(db, budi, bab9), isEmpty);

      // Id akun berganti: sesi lama ditolak, login ulang diperlukan.
      await expectLater(
        endpoints.sinkronisasi.kirimLatihanBatch(wali, batch([])),
        melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
      );

      final waliBaru = await bantuan.wali();
      final ulang = await endpoints.sinkronisasi.kirimLatihanBatch(
        waliBaru,
        batch([percobaan(budi, bab9, 90)]),
      );
      expect(ulang.ackIds, hasLength(1));
      expect(
        (
          ulang.ringkasan(budi).persentaseProgres,
          ulang.ringkasan(budi).statusBelajar,
        ),
        (90.0, 'SIAP_ASESMEN_ULANG'),
      );
    });
  });
}
