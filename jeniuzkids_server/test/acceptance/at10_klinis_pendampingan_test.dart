@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_asesmen_ulang.dart';
import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-10 (REQ-D07, PRD §5.7, §5.12, §11): catatan berisi "Disleksia" →
/// 422. Gagal ke-3 berturut → Perlu Pendampingan Khusus, tanpa label medis.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-10 istilah klinis dan pendampingan', (
    sessionBuilder,
    endpoints,
  ) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() => db = sessionBuilder.build());

    Future<TestSessionBuilder> guru() => bantuan.sebagai(
      FixturAsesmenUlang.usernameGuru,
      FixturAsesmenUlang.sandiGuru,
    );

    test('catatan "Disleksia" → 422 dan tidak ada yang berubah', () async {
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level2,
        jumlahBab: 2,
      );
      final sesi = await f.sesiDikirim([90, 55]);

      await expectLater(
        () async => endpoints.asesmen.sahkanAsesmenUlang(
          await guru(),
          sesi.id!,
          catatanPedagogis: 'Kemungkinan Disleksia, perlu dicek.',
        ),
        melemparGalat('ERR_CLINICAL_TERM_FORBIDDEN', 422),
      );

      expect(
        (await SesiAsesmenUlang.db.findById(db, sesi.id!))!.statusSesi,
        'DIKIRIM',
      );
      expect(await RiwayatAsesmen.db.count(db), 0);
      expect((await f.siswaTerbaru()).statusBelajar, 'SIAP_ASESMEN_ULANG');
    });

    test('gagal ke-3 berturut → Perlu Pendampingan Khusus', () async {
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level2,
        jumlahBab: 2,
        gagalBeruntun: 2,
      );
      final sesi = await f.sesiDikirim([60, 50]);

      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
        await guru(),
        sesi.id!,
        catatanPedagogis: 'Masih menebak saat membaca kata baru.',
      );

      expect(hasil.perluPendampinganKhusus, isTrue);
      expect(hasil.statusBelajarBaru, 'REMEDIAL_BAB');
      final siswa = await f.siswaTerbaru();
      expect(siswa.jumlahGagalAsesmenBeruntun, 3);
      expect(siswa.perluPendampinganKhusus, isTrue);
      // Penandanya hanya boolean; teks yang tampil di layar non-klinis.
      expect(
        periksaIstilahKlinis(teksPerluPendampinganKhusus),
        isA<Berhasil>(),
      );
    });

    test('gagal ke-2 berturut belum Perlu Pendampingan Khusus', () async {
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level2,
        jumlahBab: 2,
        gagalBeruntun: 1,
      );
      final sesi = await f.sesiDikirim([60, 50]);

      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
        await guru(),
        sesi.id!,
      );

      expect(hasil.perluPendampinganKhusus, isFalse);
      expect((await f.siswaTerbaru()).jumlahGagalAsesmenBeruntun, 2);
    });
  });
}
