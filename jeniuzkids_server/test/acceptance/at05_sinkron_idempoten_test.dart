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

/// AT-5 (PRD §11, REQ-F06): kirim ulang UUID yang sama tidak menduplikasi;
/// HP wali 80 + HP TBM 90 → Skor Bab 90 dan 2 baris riwayat; item tak berhak
/// ditolak per item tanpa menggagalkan batch. Bab 9 Budi belum pernah
/// dilatih di seed.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-5 Sinkronisasi', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa budi;
    late MateriBab bab9;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      budi = await siswaSeed(db, 'Budi');
      bab9 = await babSeed(db, 9);
    });

    test(
      'UUID yang sama dikirim ulang → di-ack lagi, tanpa duplikat',
      () async {
        final wali = await bantuan.wali();
        final kiriman = batch([percobaan(budi, bab9, 90)]);
        final id = kiriman.antreanPercobaan.single.idPercobaanLokal;

        final pertama = await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          kiriman,
        );
        final kedua = await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          kiriman,
        );

        expect(pertama.ackIds, [id]);
        expect(kedua.toJson(), pertama.toJson());
        final tersimpan = (await riwayat(db, budi, bab9)).single;
        expect(tersimpan.idPercobaanLokal, id);
        expect(tersimpan.idPerangkat, 'hp-uji');
        expect(tersimpan.idPendamping, budi.idWali);
        expect(tersimpan.skorLatihan, 90);
        expect(tersimpan.isTuntas, isTrue);
      },
    );

    test('HP wali 80 + HP TBM 90 → Skor Bab 90 dan 2 baris riwayat', () async {
      await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([percobaan(budi, bab9, 80)], idPerangkat: 'hp-wali'),
      );
      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.relawan(),
        batch([percobaan(budi, bab9, 90)], idPerangkat: 'hp-tbm'),
      );

      expect(hasil.statusBab(budi, bab9).skorBab, 90);
      expect(
        [
          for (final r in await riwayat(db, budi, bab9))
            (r.skorLatihan, r.idPerangkat),
        ],
        [(80.0, 'hp-wali'), (90.0, 'hp-tbm')],
      );
    });

    test(
      'skor lebih rendah yang datang belakangan tidak menurunkan Skor Bab, '
      'tetapi tersimpan di riwayat',
      () async {
        final wali = await bantuan.wali();
        await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([percobaan(budi, bab9, 90)]),
        );
        final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([percobaan(budi, bab9, 40)]),
        );

        final status = hasil.statusBab(budi, bab9);
        expect((status.skorBab, status.isTuntas), (90.0, true));
        expect(await riwayat(db, budi, bab9), hasLength(2));
      },
    );

    test(
      'item tak berhak ditolak per item, item lain tetap diterima',
      () async {
        final citra = await siswaSeed(db, 'Citra');
        final bab10 = await babSeed(db, 10);
        final milikBudi = percobaan(budi, bab9, 90);
        final milikCitra = percobaan(citra, bab9, 90);
        final milikBudiLagi = percobaan(budi, bab10, 80);

        final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
          await bantuan.wali(),
          batch([milikBudi, milikCitra, milikBudiLagi]),
        );

        expect(hasil.ackIds, [
          milikBudi.idPercobaanLokal,
          milikBudiLagi.idPercobaanLokal,
        ]);
        expect(hasil.penolakan, [
          (milikCitra.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        ]);
        // Citra bukan anak wali ini: keadaannya tidak dibocorkan.
        expect([for (final r in hasil.ringkasanSiswa) r.idSiswa], [budi.id]);
        expect(hasil.profilDicabut, [citra.id]);
        expect(
          await RiwayatLatihan.db.count(
            db,
            where: (r) =>
                r.idPercobaanLokal.equals(milikCitra.idPercobaanLokal),
          ),
          0,
        );
      },
    );
  });
}
