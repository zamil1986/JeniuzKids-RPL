@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-14 (PRD §11, REQ-F07): token kedaluwarsa/terpakai → 422; token dari
/// perangkat rombel lain → 403; respons `masuk` tidak memuat kunci jawaban.
/// Data awal dari seed Jlarem: Siti (Kelas III-A, Level 2) dijadikan
/// `SIAP_ASESMEN_ULANG`; Budi ada di Kelas I-A.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-14 Token Sesi Asesmen', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa siti;
    late Siswa budi;

    Future<TestSessionBuilder> perangkat1A() async {
      await buatAkun(
        db,
        namaLengkap: 'Tablet Kelas I-A',
        username: 'perangkat_1a',
        kataSandi: 'Kelas1A!x',
        peran: Peran.perangkatKelas,
        idRombelPerangkat: budi.idRombel,
      );
      return bantuan.sebagai('perangkat_1a', 'Kelas1A!x');
    }

    Future<SesiAsesmenUlang> sesi(UuidValue id) async =>
        (await SesiAsesmenUlang.db.findById(db, id))!;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      siti = await siswaSeed(db, 'Siti');
      siti = await Siswa.db.updateRow(
        db,
        siti.copyWith(statusBelajar: StatusBelajar.siapAsesmenUlang.kode),
      );
      budi = await siswaSeed(db, 'Budi');
    });

    group('masukSesi', () {
      test(
        'respons memuat nama panggilan dan soal semua bab level aktif, '
        'tanpa kunci jawaban; sesi menjadi DIKERJAKAN',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await bantuan.guru(),
            siti.id!,
          );

          final masuk = await endpoints.asesmen.masukSesi(
            await bantuan.perangkat3A(),
            token.token,
          );

          expect(masuk.idSesi, token.idSesi);
          expect(masuk.namaPanggilan, 'Siti');
          final bab = await MateriBab.db.find(
            db,
            where: (t) => t.idLevel.equals(siti.idLevelAktif!),
          );
          expect(
            {for (final s in masuk.soal) s.idBab},
            {for (final b in bab) b.id},
          );
          final soalUlang = await Soal.db.find(
            db,
            where: (t) =>
                t.peruntukanSoal.equals('ASESMEN_ULANG') &
                t.idBab.inSet({for (final b in bab) b.id!}),
          );
          expect(masuk.soal, hasLength(soalUlang.length));
          final json = masuk.toJson().toString();
          expect(json, isNot(contains('kunci')));
          expect((await sesi(token.idSesi)).statusSesi, 'DIKERJAKAN');
        },
      );

      test('token yang sudah terpakai → 422', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        final p = await bantuan.perangkat3A();
        await endpoints.asesmen.masukSesi(p, token.token);

        await expectLater(
          () => endpoints.asesmen.masukSesi(p, token.token),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('token kedaluwarsa → 422 dan sesi ditandai KEDALUWARSA', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        final lama = await sesi(token.idSesi);
        await SesiAsesmenUlang.db.updateRow(
          db,
          lama.copyWith(
            kedaluwarsaPada: DateTime.now().toUtc().subtract(
              const Duration(minutes: 1),
            ),
          ),
        );
        final p = await bantuan.perangkat3A();

        await expectLater(
          () => endpoints.asesmen.masukSesi(p, token.token),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
        expect((await sesi(token.idSesi)).statusSesi, 'KEDALUWARSA');
      });

      test('Perangkat Kelas dari rombel lain → 403', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );

        await expectLater(
          () async => endpoints.asesmen.masukSesi(
            await perangkat1A(),
            token.token,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
        expect((await sesi(token.idSesi)).statusSesi, 'MENUNGGU');
      });

      test(
        'token aktif hanya di rombel lain → 403, walau rombel perangkat '
        'punya token lama terpakai dengan angka yang sama',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await bantuan.guru(),
            siti.id!,
          );
          final dariSiti = await sesi(token.idSesi);
          await SesiAsesmenUlang.db.insertRow(
            db,
            SesiAsesmenUlang(
              idSiswa: budi.id!,
              idRombel: budi.idRombel,
              idLevelDiuji: budi.idLevelAktif!,
              idGuruPembuat: dariSiti.idGuruPembuat,
              token: token.token,
              kedaluwarsaPada: DateTime.now().toUtc().subtract(
                const Duration(days: 1),
              ),
              statusSesi: StatusSesi.dikirim.kode,
            ),
          );

          await expectLater(
            () async =>
                endpoints.asesmen.masukSesi(await perangkat1A(), token.token),
            melemparGalat('ERR_TIDAK_BERHAK', 403),
          );
          expect((await sesi(token.idSesi)).statusSesi, 'MENUNGGU');
        },
      );
    });
  });
}
