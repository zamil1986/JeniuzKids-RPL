@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// Bagian unduh dari AT-2 (belum asesmen awal → 422) dan AT-3 (paket di atas
/// level aktif → 403), serta profil yang berhak di HP (PRD §5.9, §8).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-2/AT-3 Paket Offline', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
    });

    Future<Soal> soal(String idLevel, String peruntukan) async {
      final bab = await MateriBab.db.findFirstRow(
        db,
        where: (b) => b.idLevel.equals(idLevel),
      );
      return (await Soal.db.findFirstRow(
        db,
        where: (s) =>
            s.idBab.equals(bab!.id) & s.peruntukanSoal.equals(peruntukan),
      ))!;
    }

    group('paketOffline', () {
      test('AT-2: siswa BELUM_ASESMEN_AWAL → 422', () async {
        final wali = await bantuan.wali();
        final budi = await siswaSeed(db, 'Budi');
        var andi = await siswaSeed(db, 'Andi');
        andi = await Siswa.db.updateRow(db, andi.copyWith(idWali: budi.idWali));

        await expectLater(
          endpoints.materiPaket.paketOffline(wali, 'LEVEL_1', andi.id!),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('AT-3: wali meminta paket di atas level aktif → 403', () async {
        final budi = await siswaSeed(db, 'Budi');

        await expectLater(
          endpoints.materiPaket.paketOffline(
            await bantuan.wali(),
            'LEVEL_2',
            budi.id!,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('siswa yang tidak berhak → 403, peran lain → 403', () async {
        final citra = await siswaSeed(db, 'Citra');
        final siti = await siswaSeed(db, 'Siti');

        await expectLater(
          endpoints.materiPaket.paketOffline(
            await bantuan.wali(),
            'LEVEL_1',
            citra.id!,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
        await expectLater(
          endpoints.materiPaket.paketOffline(
            await bantuan.relawan(),
            'LEVEL_2',
            siti.id!,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
        await expectLater(
          endpoints.materiPaket.paketOffline(
            await bantuan.guru(),
            'LEVEL_1',
            citra.id!,
          ),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });

      test('level yang tidak dikenal → 422', () async {
        final budi = await siswaSeed(db, 'Budi');
        await expectLater(
          endpoints.materiPaket.paketOffline(
            await bantuan.wali(),
            'LEVEL_9',
            budi.id!,
          ),
          melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
        );
      });

      test('berisi 10 bab urut dengan 10 soal latihan beraudio, tanpa soal '
          'asesmen ulang', () async {
        final budi = await siswaSeed(db, 'Budi');

        final paket = await endpoints.materiPaket.paketOffline(
          await bantuan.wali(),
          'LEVEL_1',
          budi.id!,
        );

        expect(
          [for (final b in paket.bab) b.nomorUrutBab],
          [1, 2, 3, 4, 5, 6, 7, 8, 9, 10],
        );
        final semua = [for (final b in paket.bab) ...b.soal];
        expect([for (final b in paket.bab) b.soal.length], List.filled(10, 10));
        expect(semua.map((s) => s.berkasAudio), everyElement(endsWith('.mp3')));
        final ulang = await Soal.db.find(
          db,
          where: (s) => s.peruntukanSoal.equals('ASESMEN_ULANG'),
        );
        expect(
          {for (final s in semua) s.id}.intersection({
            for (final s in ulang) s.id,
          }),
          isEmpty,
        );
      });
    });

    group('audioSoal', () {
      test('mengirim berkas audio soal latihan', () async {
        final budi = await siswaSeed(db, 'Budi');
        final latihan = await soal('LEVEL_1', 'LATIHAN_BAB');

        final audio = await endpoints.materiPaket.audioSoal(
          await bantuan.wali(),
          budi.id!,
          latihan.id!,
        );

        final asli = await db.storage.retrieveFile(
          storageId: storageAudio,
          path: latihan.urlAudioPrompt!,
        );
        expect(audio.lengthInBytes, greaterThan(0));
        expect(
          audio.buffer.asUint8List(audio.offsetInBytes, audio.lengthInBytes),
          asli.buffer.asUint8List(asli.offsetInBytes, asli.lengthInBytes),
        );
      });

      test('soal asesmen ulang, level di atas, dan anak lain → 403', () async {
        final wali = await bantuan.wali();
        final budi = await siswaSeed(db, 'Budi');
        final citra = await siswaSeed(db, 'Citra');

        for (final (siswa, s) in [
          (budi, await soal('LEVEL_1', 'ASESMEN_ULANG')),
          (budi, await soal('LEVEL_2', 'LATIHAN_BAB')),
          (citra, await soal('LEVEL_1', 'LATIHAN_BAB')),
        ]) {
          await expectLater(
            endpoints.materiPaket.audioSoal(wali, siswa.id!, s.id!),
            melemparGalat('ERR_TIDAK_BERHAK', 403),
          );
        }
      });

      test(
        'berkas yang hilang dari storage → 403, bukan galat server',
        () async {
          final budi = await siswaSeed(db, 'Budi');
          final latihan = await soal('LEVEL_1', 'LATIHAN_BAB');
          await Soal.db.updateRow(
            db,
            latihan.copyWith(
              urlAudioPrompt: 'materi/audio/tidak-ada.mp3',
              urlIlustrasi: 'materi/ilustrasi/tidak-ada.webp',
            ),
          );

          await expectLater(
            endpoints.materiPaket.audioSoal(
              await bantuan.wali(),
              budi.id!,
              latihan.id!,
            ),
            melemparGalat('ERR_TIDAK_BERHAK', 403),
          );
          await expectLater(
            endpoints.materiPaket.ilustrasiSoal(
              await bantuan.wali(),
              budi.id!,
              latihan.id!,
            ),
            melemparGalat('ERR_TIDAK_BERHAK', 403),
          );
        },
      );
    });

    group('profilAnakPerangkat', () {
      Future<List<String>> nama(TestSessionBuilder sesi) async => [
        for (final p in await endpoints.materiPaket.profilAnakPerangkat(sesi))
          p.namaPanggilan,
      ];

      test('wali menerima anaknya sendiri lengkap dengan PIN, level, dan '
          'status bab', () async {
        final budi = await siswaSeed(db, 'Budi');

        final profil = await endpoints.materiPaket.profilAnakPerangkat(
          await bantuan.wali(),
        );

        expect([for (final p in profil) p.namaPanggilan], ['Budi', 'Siti']);
        final b = profil.first;
        expect(b.idSiswa, budi.id);
        expect(b.namaRombel, 'Kelas I-A');
        expect(b.idLevelAktif, 'LEVEL_1');
        expect(b.statusBelajar, 'BERLATIH');
        expect(b.persentaseProgres, 80);
        expect(b.pinHash, budi.pinHash);
        expect(b.pinSalt, budi.pinSalt);
        expect(b.statusPersetujuan, 'DISETUJUI');
        expect(b.izinBerbagiTbm, isTrue);
        // Bab 1-8 tuntas dan Bab 10 pernah dicoba; Bab 9 belum punya baris.
        expect(b.statusBab, hasLength(9));
        expect(b.statusBab.where((s) => s.isTuntas), hasLength(8));
        expect(b.ukuranPaketKb, greaterThan(1000));
        expect(profil.last.statusBab, isEmpty);
      });

      test('TBM menerima Siswa Binaan saja, tanpa Siti', () async {
        expect(await nama(await bantuan.relawan()), ['Budi', 'Citra']);
      });

      test(
        'profil hilang setelah izin TBM dicabut atau siswa pindah',
        () async {
          final relawan = await bantuan.relawan();
          final wali = await bantuan.wali();
          final budi = await siswaSeed(db, 'Budi');
          final izin = (await PersetujuanWali.db.findFirstRow(
            db,
            where: (p) => p.idSiswa.equals(budi.id),
          ))!;
          await PersetujuanWali.db.updateRow(
            db,
            izin.copyWith(izinBerbagiTbm: false),
          );
          expect(await nama(relawan), ['Citra']);
          expect(await nama(wali), ['Budi', 'Siti']);

          await Siswa.db.updateRow(
            db,
            budi.copyWith(statusKeanggotaan: 'PINDAH'),
          );
          expect(await nama(wali), ['Siti']);
        },
      );

      test('peran selain pendamping → 403', () async {
        await expectLater(
          endpoints.materiPaket.profilAnakPerangkat(
            await bantuan.perangkat3A(),
          ),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });
    });
  });
}
