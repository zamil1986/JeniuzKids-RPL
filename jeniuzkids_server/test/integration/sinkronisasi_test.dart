@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'bantuan_sinkron.dart';
import 'test_tools/serverpod_test_tools.dart';

/// sinkronisasi.kirimLatihanBatch di luar contoh AT-5, 6, 12, 13: penolakan
/// per item, kiriman ulang setelah respons hilang, dan batch serentak
/// (PRD §5.8, §8.1; ADR-0003).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('kirimLatihanBatch', (sessionBuilder, endpoints) {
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

    test('item tidak sah ditolak dengan kodenya, item sah tetap tersimpan, '
        'dan tidak ada riwayat dari item yang ditolak', () async {
      final andi = await siswaSeed(db, 'Andi');
      await Siswa.db.updateRow(db, andi.copyWith(idWali: budi.idWali));
      final jumlahAwal = await RiwayatLatihan.db.count(db);
      final siswaHantu = budi.copyWith(id: const Uuid().v4obj());
      final babHantu = bab9.copyWith(id: const Uuid().v4obj());
      final siswaTakDikenal = percobaan(siswaHantu, bab9, 90);
      final babTakDikenal = percobaan(budi, babHantu, 90);
      final skorTidakSah = percobaan(budi, bab9, 101);
      final levelDiAtas = percobaan(
        budi,
        await babSeed(db, 1, level: 'LEVEL_2'),
        90,
      );
      final belumAsesmen = percobaan(andi, bab9, 90);
      final sah = percobaan(budi, bab9, 90);

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([
          siswaTakDikenal,
          babTakDikenal,
          skorTidakSah,
          levelDiAtas,
          belumAsesmen,
          sah,
        ]),
      );

      expect(hasil.ackIds, [sah.idPercobaanLokal]);
      expect(hasil.penolakan, [
        (siswaTakDikenal.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        (babTakDikenal.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        (skorTidakSah.idPercobaanLokal, 'ERR_MASUKAN_TIDAK_SAH'),
        (levelDiAtas.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        (belumAsesmen.idPercobaanLokal, 'ERR_PREREQUISITE_NOT_MET'),
      ]);
      expect(hasil.profilDicabut, [siswaHantu.id]);
      expect(hasil.ringkasan(andi).idLevelAktif, isNull);
      expect(hasil.ringkasan(budi).persentaseProgres, 90);
      expect(await RiwayatLatihan.db.count(db), jumlahAwal + 1);
    });

    test('bab level lama tetap tersimpan, tetapi progres, status, dan status '
        'bab di ringkasan hanya dari level aktif', () async {
      await Siswa.db.updateRow(
        db,
        budi.copyWith(idLevelAktif: 'LEVEL_2', persentaseProgres: 0),
      );

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([percobaan(budi, bab9, 90)]),
      );

      expect(hasil.ackIds, hasLength(1));
      final tersimpan = await StatusBabSiswa.db.findFirstRow(
        db,
        where: (s) => s.idSiswa.equals(budi.id!) & s.idBab.equals(bab9.id!),
      );
      expect(tersimpan?.skorBab, 90);
      final r = hasil.ringkasan(budi);
      expect(
        (r.idLevelAktif, r.persentaseProgres, r.statusBelajar),
        ('LEVEL_2', 0.0, 'BERLATIH'),
      );
      // Satu bentuk dengan profilAnakPerangkat: hanya bab level aktif.
      expect(r.statusBab.where((s) => s.idBab == bab9.id), isEmpty);
    });

    test(
      'UUID milik siswa lain tidak di-ack dan tidak mengubah apa pun',
      () async {
        final wali = await bantuan.wali();
        final siti = await siswaSeed(db, 'Siti');
        final milikBudi = percobaan(budi, bab9, 90);
        await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([milikBudi]),
        );

        final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([percobaan(siti, bab9, 70, id: milikBudi.idPercobaanLokal)]),
        );

        expect(hasil.ackIds, isEmpty);
        expect(hasil.penolakan, [
          (milikBudi.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        ]);
        expect(await riwayat(db, siti, bab9), isEmpty);
        expect(await riwayat(db, budi, bab9), hasLength(1));
      },
    );

    test('siswa yang sudah LULUS: ditolak dan profil dicabut, juga dari HP '
        'walinya', () async {
      await Siswa.db.updateRow(db, budi.copyWith(statusKeanggotaan: 'LULUS'));

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([percobaan(budi, bab9, 90)]),
      );

      expect(hasil.ackIds, isEmpty);
      expect(hasil.penolakan.single.$2, 'ERR_TIDAK_BERHAK');
      expect(hasil.profilDicabut, [budi.id]);
      expect(hasil.ringkasanSiswa, isEmpty);
    });

    test('respons hilang, lalu HP mengirim ulang bersama percobaan baru → '
        'yang lama di-ack, yang baru disimpan', () async {
      final wali = await bantuan.wali();
      final lama = percobaan(budi, bab9, 70);
      // Respons pertama sengaja diabaikan: HP tidak pernah menerimanya.
      await endpoints.sinkronisasi.kirimLatihanBatch(wali, batch([lama]));
      final baru = percobaan(budi, bab9, 90);

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([lama, baru]),
      );

      expect(hasil.ackIds, [lama.idPercobaanLokal, baru.idPercobaanLokal]);
      expect(hasil.ringkasan(budi).statusBelajar, 'SIAP_ASESMEN_ULANG');
      expect(
        [for (final r in await riwayat(db, budi, bab9)) r.skorLatihan],
        [70.0, 90.0],
      );
    });

    test('respons hilang dan izin TBM dicabut sebelum kirim ulang → tetap '
        'di-ack, profil dicabut, tanpa ringkasan', () async {
      final relawan = await bantuan.relawan();
      final kiriman = batch([percobaan(budi, bab9, 90)]);
      await endpoints.sinkronisasi.kirimLatihanBatch(relawan, kiriman);
      // Jam HP bisa lebih cepat, sehingga waktu kerjanya sesudah pencabutan.
      await PersetujuanWali.db.updateWhere(
        db,
        columnValues: (p) => [
          p.izinBerbagiTbm(false),
          p.waktuIzinTbmDicabut(
            DateTime.now().toUtc().subtract(const Duration(hours: 2)),
          ),
        ],
        where: (p) => p.idSiswa.equals(budi.id!),
      );

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        relawan,
        kiriman,
      );

      expect(hasil.ackIds, [
        kiriman.antreanPercobaan.single.idPercobaanLokal,
      ]);
      expect(hasil.ditolak, isEmpty);
      expect(hasil.profilDicabut, [budi.id]);
      expect(hasil.ringkasanSiswa, isEmpty);
      expect(await riwayat(db, budi, bab9), hasLength(1));
    });

    test('batch kosong → respons kosong', () async {
      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([]),
      );
      expect(hasil.ackIds, isEmpty);
      expect(hasil.ringkasanSiswa, isEmpty);
    });

    test('id perangkat lebih dari 64 karakter → 422, tidak ada yang '
        'tersimpan', () async {
      final wali = await bantuan.wali();
      await expectLater(
        () => endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([percobaan(budi, bab9, 90)], idPerangkat: 'x' * 65),
        ),
        melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
      );
      expect(await riwayat(db, budi, bab9), isEmpty);
    });

    test('guru dan Perangkat Kelas → 403', () async {
      for (final sesi in [await bantuan.guru(), await bantuan.perangkat3A()]) {
        await expectLater(
          () => endpoints.sinkronisasi.kirimLatihanBatch(
            sesi,
            batch([percobaan(budi, bab9, 90)]),
          ),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      }
    });
  });

  // Transaksi serentak tidak didukung mode rollback test tools, jadi grup ini
  // memakai basis data sementara tanpa rollback.
  withServerpod(
    'kirimLatihanBatch serentak',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      final bantuan = BantuanSeed(sessionBuilder, endpoints);
      late Session db;
      late Siswa budi;
      late MateriBab bab9;
      late MateriBab bab10;

      setUp(() async {
        db = sessionBuilder.build();
        await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
        budi = await siswaSeed(db, 'Budi');
        bab9 = await babSeed(db, 9);
        bab10 = await babSeed(db, 10);
      });

      test('HP wali dan HP TBM mengirim serentak untuk siswa yang sama → '
          'tidak ada pembaruan yang hilang', () async {
        final wali = await bantuan.wali();
        final relawan = await bantuan.relawan();
        // Keduanya menyentuh kedua bab; skor tertinggi Bab 9 ada di HP wali,
        // skor tertinggi Bab 10 di HP TBM.
        final dariWali = [
          for (final skor in [50.0, 100.0, 60.0, 30.0]) ...[
            percobaan(budi, bab9, skor),
            percobaan(budi, bab10, skor / 2),
          ],
        ];
        final dariTbm = [
          for (final skor in [40.0, 90.0, 20.0, 70.0]) ...[
            percobaan(budi, bab10, skor),
            percobaan(budi, bab9, skor / 2),
          ],
        ];
        final sebelumBab10 = (await riwayat(db, budi, bab10)).length;

        final hasil = await Future.wait([
          endpoints.sinkronisasi.kirimLatihanBatch(
            wali,
            batch(dariWali, idPerangkat: 'hp-wali'),
          ),
          endpoints.sinkronisasi.kirimLatihanBatch(
            relawan,
            batch(dariTbm, idPerangkat: 'hp-tbm'),
          ),
        ]);

        expect([for (final h in hasil) h.ackIds.length], [8, 8]);
        expect(await riwayat(db, budi, bab9), hasLength(8));
        expect(await riwayat(db, budi, bab10), hasLength(sebelumBab10 + 8));
        // Keadaan akhir dibaca lewat kiriman ulang satu item.
        final akhir = await endpoints.sinkronisasi.kirimLatihanBatch(
          wali,
          batch([dariWali.first]),
        );
        expect(akhir.statusBab(budi, bab9).skorBab, 100);
        expect(akhir.statusBab(budi, bab10).skorBab, 90);
        final r = akhir.ringkasan(budi);
        expect(
          (r.persentaseProgres, r.statusBelajar),
          (100.0, 'SIAP_ASESMEN_ULANG'),
        );
      });

      test('dua HP bertemu di bab yang sama: skor rendah yang selesai '
          'belakangan tidak menimpa skor tinggi', () async {
        final wali = await bantuan.wali();
        final relawan = await bantuan.relawan();
        const jeda = Duration(milliseconds: 500);
        late final Future<HasilSinkron> tinggi;
        late final Future<HasilSinkron> rendah;

        // Baris status Bab 10 ditahan dari luar. Tanpa kunci per siswa, kedua
        // HP sama-sama membaca skor lama (50) lalu menulis bergantian, dan
        // skor 60 menimpa skor 90.
        await db.db.transaction((t) async {
          await StatusBabSiswa.db.lockRows(
            db,
            where: (s) =>
                s.idSiswa.equals(budi.id!) & s.idBab.equals(bab10.id!),
            lockMode: LockMode.forUpdate,
            transaction: t,
          );
          tinggi = endpoints.sinkronisasi.kirimLatihanBatch(
            wali,
            batch([percobaan(budi, bab10, 90)], idPerangkat: 'hp-wali'),
          );
          await Future<void>.delayed(jeda);
          rendah = endpoints.sinkronisasi.kirimLatihanBatch(
            relawan,
            batch([percobaan(budi, bab10, 60)], idPerangkat: 'hp-tbm'),
          );
          await Future<void>.delayed(jeda);
        });

        await tinggi;
        final akhir = await rendah;
        final status = akhir.statusBab(budi, bab10);
        expect((status.skorBab, status.isTuntas), (90.0, true));
        final r = akhir.ringkasan(budi);
        expect(
          (r.persentaseProgres, r.statusBelajar),
          (90.0, 'SIAP_ASESMEN_ULANG'),
        );
      });

      test('batch yang sama terkirim serentak beberapa kali → semua di-ack, '
          'satu baris per percobaan', () async {
        final wali = await bantuan.wali();
        final kiriman = batch([
          percobaan(budi, bab9, 80),
          percobaan(budi, bab9, 90),
        ]);

        final hasil = await Future.wait([
          for (var i = 0; i < 4; i++)
            endpoints.sinkronisasi.kirimLatihanBatch(wali, kiriman),
        ]);

        for (final h in hasil) {
          expect(h.ackIds, [
            for (final p in kiriman.antreanPercobaan) p.idPercobaanLokal,
          ]);
          expect(h.ditolak, isEmpty);
        }
        expect(
          [for (final r in await riwayat(db, budi, bab9)) r.skorLatihan],
          [80.0, 90.0],
        );
      });

      test('UUID yang sama serentak untuk dua siswa → tepat satu di-ack, '
          'tanpa galat', () async {
        final wali = await bantuan.wali();
        final siti = await siswaSeed(db, 'Siti');
        for (var i = 0; i < 5; i++) {
          final id = const Uuid().v4obj();
          final hasil = await Future.wait([
            for (final s in [budi, siti])
              endpoints.sinkronisasi.kirimLatihanBatch(
                wali,
                batch([percobaan(s, bab9, 90, id: id)]),
              ),
          ]);

          expect([for (final h in hasil) ...h.ackIds], [id]);
          expect(
            [for (final h in hasil) ...h.penolakan],
            [(id, 'ERR_TIDAK_BERHAK')],
          );
        }
      });
    },
  );
}
