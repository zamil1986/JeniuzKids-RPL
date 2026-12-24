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

/// AT-12 (PRD §11, D28): percobaan Bab 4 skor 90 dengan `waktu_kerja_asli`
/// sebelum remedial → riwayat tersimpan, remedial tetap. Percobaan sesudahnya
/// → remedial hilang, status dihitung ulang. Citra (binaan TBM) remedial di
/// Bab 4 dan Bab 10 sejak 7 hari lalu; 8 bab lain tuntas.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-12 Remedial vs latihan lama', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    final sekarang = DateTime.now().toUtc();
    final sebelumRemedial = sekarang.subtract(const Duration(days: 8));
    final sesudahRemedial = sekarang.subtract(const Duration(days: 1));
    late Session db;
    late Siswa citra;
    late MateriBab bab4;
    late MateriBab bab10;
    late TestSessionBuilder relawan;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: sekarang);
      citra = await siswaSeed(db, 'Citra');
      bab4 = await babSeed(db, 4);
      bab10 = await babSeed(db, 10);
      relawan = await bantuan.relawan();
    });

    Future<HasilSinkron> kirim(List<PercobaanKirim> antrean) =>
        endpoints.sinkronisasi.kirimLatihanBatch(relawan, batch(antrean));

    test(
      'latihan sebelum remedial: riwayat tersimpan, remedial tetap',
      () async {
        final sebelum = await riwayat(db, citra, bab4);
        final lama = percobaan(citra, bab4, 90, waktu: sebelumRemedial);

        final hasil = await kirim([lama]);

        expect(hasil.ackIds, [lama.idPercobaanLokal]);
        expect(await riwayat(db, citra, bab4), hasLength(sebelum.length + 1));
        final status = hasil.statusBab(citra, bab4);
        expect(
          (status.skorBab, status.wajibUlangRemedial, status.isTuntas),
          (90.0, true, false),
        );
        final r = hasil.ringkasan(citra);
        expect((r.persentaseProgres, r.statusBelajar), (80.0, 'REMEDIAL_BAB'));
      },
    );

    test('latihan sesudah remedial: penanda hilang, status dihitung ulang '
        'per bab', () async {
      final satu = await kirim([
        percobaan(citra, bab4, 90, waktu: sesudahRemedial),
      ]);

      final bab4Baru = satu.statusBab(citra, bab4);
      expect(
        (
          bab4Baru.wajibUlangRemedial,
          bab4Baru.waktuRemedialDitetapkan,
          bab4Baru.isTuntas,
          bab4Baru.sumberTuntas,
        ),
        (false, null, true, 'LATIHAN'),
      );
      // Bab 10 masih remedial walau progres sudah 90.
      final r1 = satu.ringkasan(citra);
      expect((r1.persentaseProgres, r1.statusBelajar), (90.0, 'REMEDIAL_BAB'));

      final dua = await kirim([
        percobaan(citra, bab10, 80, waktu: sesudahRemedial),
      ]);
      final r2 = dua.ringkasan(citra);
      expect(
        (r2.persentaseProgres, r2.statusBelajar),
        (100.0, 'SIAP_ASESMEN_ULANG'),
      );
    });

    test('urutan tiba di server tidak berpengaruh', () async {
      final hasil = await kirim([
        percobaan(citra, bab4, 80, waktu: sesudahRemedial),
        percobaan(citra, bab4, 100, waktu: sebelumRemedial),
      ]);

      final status = hasil.statusBab(citra, bab4);
      expect(
        (status.skorBab, status.wajibUlangRemedial, status.isTuntas),
        (100.0, false, true),
      );
    });
  });
}
