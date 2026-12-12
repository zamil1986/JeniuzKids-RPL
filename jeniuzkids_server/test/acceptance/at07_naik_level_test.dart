@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_asesmen.dart';
import '../integration/bantuan_asesmen_ulang.dart';
import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-7 (REQ-F08 naik level, PRD §5.6 butir 6, §11): Nilai Total 85,00 →
/// Level 1 ke Level 2, progres 0, gagal beruntun 0. Lulus di Level 3 →
/// `LULUS_FASE`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-7 asesmen ulang lulus', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() => db = sessionBuilder.build());

    Future<TestSessionBuilder> guru() => bantuan.sebagai(
      FixturAsesmenUlang.usernameGuru,
      FixturAsesmenUlang.sandiGuru,
    );

    test('Level 1 dengan Nilai Total 85,00 → Level 2, progres 0, gagal '
        'beruntun 0, pendampingan khusus mati', () async {
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level1,
        jumlahBab: 2,
        gagalBeruntun: 3,
      );
      final level2 = [
        for (var n = 1; n <= 3; n++)
          await FixturAsesmenUlang.babBaru(db, Level.level2, n),
      ];
      final sesi = await f.sesiDikirim([85, 85]);

      // 0,4 × 85 + 0,6 × 85 = 85,00.
      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
        await guru(),
        sesi.id!,
        skorObservasiLisan: observasiUji(85, 85, 85),
        catatanPedagogis: 'Budi lancar membaca kalimat pendek.',
      );

      expect(hasil.nilaiTotal, 85.0);
      expect(hasil.keputusanAsesmen, 'NAIK_LEVEL');
      expect(hasil.idLevelAktifBaru, 'LEVEL_2');
      expect(hasil.statusBelajarBaru, 'BERLATIH');
      expect(hasil.rincianSkorPerBab, {
        f.bab[0].id!.uuid: 85.0,
        f.bab[1].id!.uuid: 85.0,
      });
      expect(hasil.daftarBabRemedial, isEmpty);
      expect(hasil.perluPendampinganKhusus, isFalse);

      final siswa = await f.siswaTerbaru();
      expect(siswa.idLevelAktif, 'LEVEL_2');
      expect(siswa.statusBelajar, 'BERLATIH');
      expect(siswa.persentaseProgres, 0);
      expect(siswa.jumlahGagalAsesmenBeruntun, 0);
      expect(siswa.perluPendampinganKhusus, isFalse);

      // Status bab level baru disiapkan, semuanya belum tuntas.
      final statusL2 = await StatusBabSiswa.db.find(
        db,
        where: (s) =>
            s.idSiswa.equals(siswa.id) &
            s.idBab.inSet({for (final b in level2) b.id!}),
      );
      expect(statusL2, hasLength(3));
      expect(statusL2.every((s) => !s.isTuntas && s.skorBab == null), isTrue);

      final sesiBaru = await SesiAsesmenUlang.db.findById(db, sesi.id!);
      expect(sesiBaru!.statusSesi, 'DISAHKAN');

      final riwayat = await RiwayatAsesmen.db.find(
        db,
        where: (r) => r.idSiswa.equals(siswa.id),
      );
      expect(riwayat, hasLength(1));
      expect(riwayat.single.jenisAsesmen, 'ASESMEN_ULANG');
      expect(riwayat.single.idSesi, sesi.id);
      expect(riwayat.single.idLevelDiuji, 'LEVEL_1');
      expect(riwayat.single.idLevelHasil, 'LEVEL_2');
      expect(riwayat.single.nilaiTotal, 85.0);
      expect(riwayat.single.keputusanAsesmen, 'NAIK_LEVEL');
      expect(riwayat.single.idGuruPenguji, f.guru.id);
      expect(riwayat.single.skorObservasiLisan, observasiUji(85, 85, 85));
      expect(riwayat.single.rincianSkorPerBab, hasil.rincianSkorPerBab);
      expect(
        riwayat.single.catatanPedagogisGuru,
        'Budi lancar membaca kalimat pendek.',
      );
      expect(riwayat.single.waktuMulai, sesi.waktuMulai);
    });

    test('lulus di Level 3 → LULUS_FASE, level aktif tetap Level 3', () async {
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level3,
        jumlahBab: 2,
      );
      final sesi = await f.sesiDikirim([80, 90]);

      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
        await guru(),
        sesi.id!,
      );

      expect(hasil.nilaiTotal, 85.0);
      expect(hasil.keputusanAsesmen, 'LULUS_FASE');
      expect(hasil.statusBelajarBaru, 'LULUS_FASE');
      expect(hasil.idLevelAktifBaru, 'LEVEL_3');
      final siswa = await f.siswaTerbaru();
      expect(siswa.statusBelajar, 'LULUS_FASE');
      expect(siswa.idLevelAktif, 'LEVEL_3');
      expect(siswa.persentaseProgres, 0);
      final riwayat = await RiwayatAsesmen.db.findFirstRow(
        db,
        where: (r) => r.idSiswa.equals(siswa.id),
      );
      // PRD §7: id_level_hasil NULL bila LULUS_FASE.
      expect(riwayat!.idLevelHasil, isNull);
      expect(riwayat.keputusanAsesmen, 'LULUS_FASE');
      expect(riwayat.skorObservasiLisan, isNull);
    });
  });
}
