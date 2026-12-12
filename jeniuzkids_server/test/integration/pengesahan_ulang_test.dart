@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_asesmen.dart';
import 'bantuan_asesmen_ulang.dart';
import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'test_tools/serverpod_test_tools.dart';

/// `asesmen.sahkanAsesmenUlang` (PRD §5.6, §5.7, §8.2; tiket 42): prasyarat,
/// otorisasi, dan Observasi Lisan Level 1. Kasus AT-7, 8, 10, 11 ada di
/// `test/acceptance/`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Pengesahan asesmen ulang', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;

    setUp(() => db = sessionBuilder.build());

    Future<TestSessionBuilder> guru() => bantuan.sebagai(
      FixturAsesmenUlang.usernameGuru,
      FixturAsesmenUlang.sandiGuru,
    );

    Future<FixturAsesmenUlang> level2() =>
        FixturAsesmenUlang.buat(db, level: Level.level2, jumlahBab: 2);

    group('Observasi Lisan Level 1', () {
      test('tanpa observasi → ERR_OBSERVASI_WAJIB', () async {
        final f = await FixturAsesmenUlang.buat(
          db,
          level: Level.level1,
          jumlahBab: 2,
        );
        final sesi = await f.sesiDikirim([90, 90]);
        final g = await guru();

        await expectLater(
          () => endpoints.asesmen.sahkanAsesmenUlang(g, sesi.id!),
          melemparGalat('ERR_OBSERVASI_WAJIB', 422),
        );
        await expectLater(
          () => endpoints.asesmen.sahkanAsesmenUlang(
            g,
            sesi.id!,
            skorObservasiLisan: {'kelancaran_dekode_kata': 80},
          ),
          melemparGalat('ERR_OBSERVASI_WAJIB', 422),
        );
        expect(
          (await SesiAsesmenUlang.db.findById(db, sesi.id!))!.statusSesi,
          'DIKIRIM',
        );
      });

      test('contoh PRD §5.7: observasi 85/80/85, bab 90 dan 55 → 76,83 '
          'gagal', () async {
        final f = await FixturAsesmenUlang.buat(
          db,
          level: Level.level1,
          jumlahBab: 2,
        );
        final sesi = await f.sesiDikirim([90, 55]);

        final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
          await guru(),
          sesi.id!,
          skorObservasiLisan: observasiUji(85, 80, 85),
        );

        expect(hasil.nilaiTotal, 76.83);
        expect(hasil.keputusanAsesmen, 'TETAP_PADA_LEVEL_REMEDIAL');
        expect(hasil.daftarBabRemedial, [f.bab[1].id]);
      });

      test('gagal karena observasi walau semua bab ≥ 80 → tetap '
          'SIAP_ASESMEN_ULANG, gagal beruntun +1 (PRD §13 no. 7)', () async {
        final f = await FixturAsesmenUlang.buat(
          db,
          level: Level.level1,
          jumlahBab: 2,
        );
        final sesi = await f.sesiDikirim([80, 80]);

        final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
          await guru(),
          sesi.id!,
          skorObservasiLisan: observasiUji(50, 50, 50),
        );

        expect(hasil.nilaiTotal, 68);
        expect(hasil.statusBelajarBaru, 'SIAP_ASESMEN_ULANG');
        expect(hasil.daftarBabRemedial, isEmpty);
        final siswa = await f.siswaTerbaru();
        expect(siswa.statusBelajar, 'SIAP_ASESMEN_ULANG');
        expect(siswa.persentaseProgres, 100);
        expect(siswa.jumlahGagalAsesmenBeruntun, 1);
      });
    });

    group('prasyarat', () {
      test('sesi belum DIKIRIM atau sudah DISAHKAN → 422', () async {
        final f = await level2();
        final g = await guru();
        for (final status in ['MENUNGGU', 'DIKERJAKAN', 'KEDALUWARSA']) {
          final sesi = await f.sesiDikirim([90, 90], status: status);
          await expectLater(
            () => endpoints.asesmen.sahkanAsesmenUlang(g, sesi.id!),
            melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
            reason: status,
          );
          await SesiAsesmenUlang.db.deleteRow(db, sesi);
        }

        final sesi = await f.sesiDikirim([90, 55]);
        await endpoints.asesmen.sahkanAsesmenUlang(g, sesi.id!);
        await expectLater(
          () => endpoints.asesmen.sahkanAsesmenUlang(g, sesi.id!),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
        expect(await RiwayatAsesmen.db.count(db), 1);
      });

      test('siswa tidak SIAP_ASESMEN_ULANG → 422', () async {
        final f = await level2();
        final sesi = await f.sesiDikirim([90, 90]);
        await Siswa.db.updateRow(
          db,
          f.siswa.copyWith(statusBelajar: StatusBelajar.berlatih.kode),
        );

        await expectLater(
          () async => endpoints.asesmen.sahkanAsesmenUlang(
            await guru(),
            sesi.id!,
          ),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('siswa Lulus atau Pindah → 422', () async {
        final f = await level2();
        final sesi = await f.sesiDikirim([90, 90]);
        final g = await guru();
        for (final status in ['LULUS', 'PINDAH']) {
          await Siswa.db.updateRow(
            db,
            f.siswa.copyWith(statusKeanggotaan: status),
          );
          await expectLater(
            () => endpoints.asesmen.sahkanAsesmenUlang(g, sesi.id!),
            melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
            reason: status,
          );
        }
      });
    });

    group('otorisasi', () {
      test('guru yang bukan wali rombel → 403', () async {
        final f = await level2();
        final sesi = await f.sesiDikirim([90, 90]);
        await buatAkun(
          db,
          namaLengkap: 'Guru Lain',
          username: 'guru.lain',
          kataSandi: 'rahasia123',
          peran: Peran.guruKelas,
        );

        await expectLater(
          () async => endpoints.asesmen.sahkanAsesmenUlang(
            await bantuan.sebagai('guru.lain', 'rahasia123'),
            sesi.id!,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('sesi tidak dikenal → 403', () async {
        await level2();
        await expectLater(
          () async => endpoints.asesmen.sahkanAsesmenUlang(
            await guru(),
            UuidValue.fromString('00000000-0000-4000-8000-000000000000'),
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('peran selain guru → ERR_UNAUTHORIZED_ROLE', () async {
        final f = await level2();
        final sesi = await f.sesiDikirim([90, 90]);
        await buatAkun(
          db,
          namaLengkap: 'Wali Uji',
          username: 'wali.uji',
          kataSandi: 'rahasia123',
          peran: Peran.wali,
        );

        await expectLater(
          () async => endpoints.asesmen.sahkanAsesmenUlang(
            await bantuan.sebagai('wali.uji', 'rahasia123'),
            sesi.id!,
          ),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });
    });

    test('alur lengkap dengan seed: token → Perangkat Kelas → tinjauan → '
        'sahkan', () async {
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      final siti = await Siswa.db.updateRow(
        db,
        (await siswaSeed(db, 'Siti')).copyWith(
          statusBelajar: StatusBelajar.siapAsesmenUlang.kode,
        ),
      );
      final g = await bantuan.guru();
      final perangkat = await bantuan.perangkat3A();

      final token = await endpoints.asesmen.buatToken(g, siti.id!);
      final masuk = await endpoints.asesmen.masukSesi(perangkat, token.token);
      final kunci = {
        for (final s in await Soal.db.find(
          db,
          where: (s) => s.id.inSet({for (final s in masuk.soal) s.id}),
        ))
          s.id!: s.kunciJawaban,
      };
      await endpoints.asesmen.kirimJawaban(perangkat, masuk.idSesi, [
        for (final s in masuk.soal)
          JawabanSesi(idSoal: s.id, jawaban: kunci[s.id]!),
      ]);
      final tinjauan = await endpoints.asesmen.tinjauanSesi(g, masuk.idSesi);
      expect(tinjauan.statusSesi, 'DIKIRIM');

      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(g, masuk.idSesi);

      expect(hasil.nilaiTotal, 100);
      expect(hasil.keputusanAsesmen, 'NAIK_LEVEL');
      expect(hasil.idLevelAktifBaru, 'LEVEL_3');
      expect(hasil.rincianSkorPerBab, {
        for (final b in tinjauan.skorPerBab) b.idBab.uuid: b.skor,
      });
      expect(
        (await endpoints.asesmen.tinjauanSesi(g, masuk.idSesi)).statusSesi,
        'DISAHKAN',
      );
    });
  });
}
