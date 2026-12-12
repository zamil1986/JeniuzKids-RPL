@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_materi.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-3 bagian validasi (PRD §11, REQ-F03/D-03): bab Literasi dengan < 40%
/// `PEMAHAMAN_ISI` ditolak; soal Level 1 tanpa audio ditolak; paket > 1.536 KB
/// ditolak. Selain Guru Kelas → 403.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-3 Validasi materi', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder guru;

    Future<int> jumlahBab() => MateriBab.db.count(db);

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      guru = await bantuan.guru();
    });

    test('bab Literasi: 3 dari 10 PEMAHAMAN_ISI ditolak, 4 dari 10 diterima; '
        'Numerasi tidak terikat aturan ini', () async {
      await expectLater(
        endpoints.materiPaket.simpanBab(
          guru,
          babUji(),
          soalBabUji(pemahamanIsi: 3),
        ),
        melemparGalat('ERR_PEMAHAMAN_ISI_KURANG', 422),
      );
      expect(await jumlahBab(), 30);

      await endpoints.materiPaket.simpanBab(guru, babUji(), soalBabUji());
      await endpoints.materiPaket.simpanBab(
        guru,
        babUji(kompetensi: 'NUMERASI', nomor: 12),
        soalBabUji(pemahamanIsi: 0),
      );
      expect(await jumlahBab(), 32);
    });

    test('soal Level 1 tanpa audio ditolak dan pesannya menyebut soalnya; '
        'dengan audio diterima', () async {
      final bab = babUji(level: 'LEVEL_1');
      final audio = await endpoints.materiPaket.unggahBerkasSoal(
        guru,
        'AUDIO',
        audioUji(),
      );
      final soal = soalBabUji(audio: audio);

      await expectLater(
        endpoints.materiPaket.simpanBab(guru, bab, [
          ...soal.take(11),
          soal.last.copyWith(kunciAudio: null),
        ]),
        throwsA(
          isA<GalatJeniuzKids>()
              .having((g) => g.kode, 'kode', 'ERR_AUDIO_WAJIB')
              .having((g) => g.kategori, 'kategori', 422)
              .having(
                (g) => g.pesan,
                'pesan',
                startsWith('Soal asesmen ulang nomor 2:'),
              ),
        ),
      );
      expect(await jumlahBab(), 30);

      await endpoints.materiPaket.simpanBab(guru, bab, soal);
      expect(await jumlahBab(), 31);
    });

    test('paket lebih dari 1.536 KB ditolak; audio ikut dihitung', () async {
      final audio = await endpoints.materiPaket.unggahBerkasSoal(
        guru,
        'AUDIO',
        audioUji(ukuran: 50 * 1024),
      );
      // 12 audio × 50 KB = 600 KB. Teks 936 KB + JSON soal melewati batas
      // hanya karena audionya.
      final soal = soalBabUji(audio: audio);

      await expectLater(
        endpoints.materiPaket.simpanBab(
          guru,
          babUji(teksBacaan: 'a' * (936 * 1024)),
          soal,
        ),
        melemparGalat('ERR_PAKET_TERLALU_BESAR', 422),
      );
      expect(await jumlahBab(), 30);

      final tersimpan = await endpoints.materiPaket.simpanBab(
        guru,
        babUji(teksBacaan: 'a' * (930 * 1024)),
        soal,
      );
      expect(tersimpan.ukuranPaketKb, inInclusiveRange(1531, 1536));
    });

    test('wali, TBM, kepala sekolah, dan Perangkat Kelas → 403 di semua '
        'method', () async {
      final bab = (await endpoints.materiPaket.daftarBab(guru)).first;
      final soal = (await endpoints.materiPaket.detailBab(
        guru,
        bab.id,
      )).soal.first;
      for (final sesi in [
        await bantuan.wali(),
        await bantuan.relawan(),
        await bantuan.kepsek(),
        await bantuan.perangkat3A(),
      ]) {
        for (final panggil in <Future<Object?> Function()>[
          () => endpoints.materiPaket.daftarBab(sesi),
          () => endpoints.materiPaket.detailBab(sesi, bab.id),
          () => endpoints.materiPaket.simpanBab(sesi, babUji(), soalBabUji()),
          () => endpoints.materiPaket.simpanSoal(sesi, soal),
          () => endpoints.materiPaket.unggahBerkasSoal(
            sesi,
            'AUDIO',
            audioUji(),
          ),
          () => endpoints.materiPaket.berkasSoal(sesi, soal.kunciAudio!),
        ]) {
          await expectLater(
            panggil(),
            melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
          );
        }
      }
      expect(await jumlahBab(), 30);
    });
  });
}
