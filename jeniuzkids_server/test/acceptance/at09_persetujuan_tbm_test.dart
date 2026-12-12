@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-9 bagian TBM (PRD §11, REQ-F09/N-02/D-06): izin TBM mati → Relawan TBM
/// menerima 0 siswa itu; wali lain mengubah persetujuan → 403; respons TBM
/// hanya memuat atribut minimal §5.9. Seed: binaan TBM Budi dan Citra; Siti
/// disetujui tanpa izin TBM; Citra tanpa wali.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-9 Persetujuan Wali dan TBM', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);

    setUp(() async {
      await pulihkanSeedJlarem(
        sessionBuilder.build(),
        sekarang: DateTime.now().toUtc(),
      );
    });

    Future<List<String>> binaan() async => [
      for (final s in await endpoints.rombelPdp.siswaBinaanTbm(
        await bantuan.relawan(),
      ))
        s.namaPanggilan,
    ];

    test('izin TBM mati: Siti tidak pernah sampai ke TBM', () async {
      expect(await binaan(), ['Budi', 'Citra']);
    });

    test('izin TBM dimatikan wali: berlaku pada query berikutnya', () async {
      final budi = await siswaSeed(sessionBuilder.build(), 'Budi');
      await endpoints.rombelPdp.simpanPersetujuanWali(
        await bantuan.wali(),
        budi.id!,
        'DISETUJUI',
        false,
      );
      expect(await binaan(), ['Citra']);
    });

    test('wali lain mengubah persetujuan → 403', () async {
      final citra = await siswaSeed(sessionBuilder.build(), 'Citra');
      await expectLater(
        endpoints.rombelPdp.simpanPersetujuanWali(
          await bantuan.wali(),
          citra.id!,
          'DICABUT',
          false,
        ),
        melemparGalat('ERR_TIDAK_BERHAK', 403),
      );
    });

    test(
      'respons TBM tanpa nama lengkap, tanggal lahir, maupun data wali',
      () async {
        final hasil = await endpoints.rombelPdp.siswaBinaanTbm(
          await bantuan.relawan(),
        );
        final kunci = {
          for (final s in hasil) ...s.toJson().keys,
        }..remove('__className__');
        expect(kunci, {
          'idSiswa',
          'namaPanggilan',
          'namaRombel',
          'idLevelAktif',
          'statusBelajar',
          'persentaseProgres',
          'babBelumTuntas',
        });
        final teks = hasil.map((s) => s.toJson()).toString();
        for (final terlarang in [
          'Budi Raharjo',
          'Citra Lestari',
          'Slamet',
          'wali_slamet',
        ]) {
          expect(teks, isNot(contains(terlarang)));
        }
      },
    );
  });
}
