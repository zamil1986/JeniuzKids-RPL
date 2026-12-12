@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_asesmen.dart';
import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-2 bagian pengesahan (PRD §11, REQ-F02, D-02) dan AT-10 bagian istilah
/// klinis (REQ-D07). Siswanya Andi dari seed Jlarem, `BELUM_ASESMEN_AWAL`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-2 Pengesahan asesmen awal', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa andi;
    late TestSessionBuilder guru;
    late List<JawabanSesi> separuhBenar;

    Future<HasilAsesmenAwal> sahkan({
      required String level,
      String? catatan,
    }) => endpoints.asesmen.sahkanAsesmenAwal(
      guru,
      idSiswa: andi.id!,
      skorObservasiLisan: observasiUji(70, 60, 65),
      jawabanDiagnostik: separuhBenar,
      idLevelDipilih: level,
      catatanPedagogis: catatan,
      waktuMulai: DateTime.now().toUtc(),
    );

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      andi = await siswaSeed(db, 'Andi');
      guru = await bantuan.guru();
      // Skor diagnostik tepat 50 butuh jumlah soal genap; seed punya 15.
      final soal = await endpoints.asesmen.soalDiagnostik(guru);
      await Soal.db.deleteWhere(db, where: (s) => s.id.equals(soal.last.id));
      separuhBenar = jawabanUji(soal.sublist(0, 14), benar: 7);
    });

    test('observasi 70/60/65 + diagnostik 50 → rekomendasi Level 2; '
        'pengesahan → BERLATIH', () async {
      final hasil = await sahkan(level: 'LEVEL_2');

      expect(hasil.skorDiagnostik, 50);
      expect(hasil.skorAwal, 56);
      expect(hasil.idLevelRekomendasi, 'LEVEL_2');
      expect(hasil.statusBelajar, 'BERLATIH');
      final tersimpan = await siswaSeed(db, 'Andi');
      expect(tersimpan.statusBelajar, 'BERLATIH');
      expect(tersimpan.idLevelAktif, 'LEVEL_2');
    });

    test('memilih Level 1 tanpa catatan → 422; dengan catatan → sah', () async {
      for (final catatan in [null, '   ']) {
        await expectLater(
          () => sahkan(level: 'LEVEL_1', catatan: catatan),
          melemparGalat('ERR_CATATAN_PEDAGOGIS_WAJIB', 422),
        );
      }
      expect(
        (await siswaSeed(db, 'Andi')).statusBelajar,
        'BELUM_ASESMEN_AWAL',
      );

      final hasil = await sahkan(
        level: 'LEVEL_1',
        catatan: 'Masih mengeja suku kata tertutup.',
      );
      expect(hasil.idLevelRekomendasi, 'LEVEL_2');
      expect(hasil.idLevelAktif, 'LEVEL_1');
    });

    test('AT-10: catatan berisi "Disleksia" → 422, juga saat level sesuai '
        'rekomendasi', () async {
      for (final level in ['LEVEL_1', 'LEVEL_2']) {
        await expectLater(
          () => sahkan(level: level, catatan: 'Sepertinya Disleksia.'),
          melemparGalat('ERR_CLINICAL_TERM_FORBIDDEN', 422),
        );
      }
      expect(await RiwayatAsesmen.db.count(db), 0);
    });
  });
}
