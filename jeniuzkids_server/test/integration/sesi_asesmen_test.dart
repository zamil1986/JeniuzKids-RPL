@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Token Sesi Asesmen dan sesi asesmen ulang di server (PRD §5.6 butir 1–3,
/// §8; ADR-0005; REQ-F07; AT-14; tiket 40). Data awal dari seed Jlarem:
/// Siti (Kelas III-A, Level 2) dijadikan `SIAP_ASESMEN_ULANG`, Budi (Kelas
/// I-A) tetap `BERLATIH`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Sesi asesmen ulang', (sessionBuilder, endpoints) {
    late Session db;
    late Siswa siti;
    late Siswa budi;

    Future<TestSessionBuilder> sebagai(String username, String sandi) async {
      final hasil = await endpoints.akun.login(sessionBuilder, username, sandi);
      final info = await AuthServices.instance.tokenManager.validateToken(
        db,
        hasil.token.token,
      );
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          info!.userIdentifier,
          info.scopes,
        ),
      );
    }

    Future<TestSessionBuilder> guru() => sebagai('guru_jlarem1', 'Guru123!');
    Future<TestSessionBuilder> perangkat3A() =>
        sebagai('perangkat_3a', 'Kelas3A!');

    Future<Siswa> siswa(String namaPanggilan) async =>
        (await Siswa.db.findFirstRow(
          db,
          where: (t) => t.namaPanggilan.equals(namaPanggilan),
        ))!;

    Future<SesiAsesmenUlang> sesi(UuidValue id) async =>
        (await SesiAsesmenUlang.db.findById(db, id))!;

    Matcher galat(String kode, int kategori) => throwsA(
      isA<GalatJeniuzKids>()
          .having((g) => g.kode, 'kode', kode)
          .having((g) => g.kategori, 'kategori', kategori),
    );

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      siti = await siswa('Siti');
      siti = await Siswa.db.updateRow(
        db,
        siti.copyWith(statusBelajar: StatusBelajar.siapAsesmenUlang.kode),
      );
      budi = await siswa('Budi');
    });

    group('buatToken', () {
      test(
        'siswa SIAP_ASESMEN_ULANG → token 4 digit berlaku 60 menit',
        () async {
          final sebelum = DateTime.now().toUtc();
          final token = await endpoints.asesmen.buatToken(
            await guru(),
            siti.id!,
          );

          expect(token.token, matches(RegExp(r'^[0-9]{4}$')));
          expect(
            token.kedaluwarsaPada.difference(sebelum).inMinutes,
            inInclusiveRange(59, 60),
          );
          final tersimpan = await sesi(token.idSesi);
          expect(tersimpan.statusSesi, 'MENUNGGU');
          expect(tersimpan.idRombel, siti.idRombel);
          expect(tersimpan.idLevelDiuji, siti.idLevelAktif);
        },
      );

      test('siswa yang tidak SIAP_ASESMEN_ULANG → 422', () async {
        await expectLater(
          () async => endpoints.asesmen.buatToken(await guru(), budi.id!),
          galat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('token aktif di satu rombel selalu unik', () async {
        final g = await guru();
        final rombel = await Siswa.db.find(
          db,
          where: (t) =>
              t.idRombel.equals(siti.idRombel) &
              t.statusKeanggotaan.equals('AKTIF') &
              t.idLevelAktif.notEquals(null),
        );
        final tokens = <String>{};
        for (final s in rombel) {
          await Siswa.db.updateRow(
            db,
            s.copyWith(statusBelajar: StatusBelajar.siapAsesmenUlang.kode),
          );
          tokens.add((await endpoints.asesmen.buatToken(g, s.id!)).token);
        }
        expect(rombel.length, greaterThan(20));
        expect(tokens, hasLength(rombel.length));
      });

      test(
        'token baru untuk siswa yang sama mematikan token lamanya',
        () async {
          final g = await guru();
          final lama = await endpoints.asesmen.buatToken(g, siti.id!);
          await endpoints.asesmen.buatToken(g, siti.id!);

          expect((await sesi(lama.idSesi)).statusSesi, 'KEDALUWARSA');
        },
      );

      test('guru yang bukan wali rombel siswa → 403', () async {
        await buatAkun(
          db,
          namaLengkap: 'Guru Lain',
          username: 'guru.lain',
          kataSandi: 'rahasia123',
          peran: Peran.guruKelas,
        );
        await expectLater(
          () async => endpoints.asesmen.buatToken(
            await sebagai('guru.lain', 'rahasia123'),
            siti.id!,
          ),
          galat('ERR_TIDAK_BERHAK', 403),
        );
      });
    });

    group('masukSesi (AT-14)', () {
      test(
        'respons memuat nama panggilan dan soal semua bab level aktif, '
        'tanpa kunci jawaban; sesi menjadi DIKERJAKAN',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await guru(),
            siti.id!,
          );

          final masuk = await endpoints.asesmen.masukSesi(
            await perangkat3A(),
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
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);
        final p = await perangkat3A();
        await endpoints.asesmen.masukSesi(p, token.token);

        await expectLater(
          () => endpoints.asesmen.masukSesi(p, token.token),
          galat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('token kedaluwarsa → 422 dan sesi ditandai KEDALUWARSA', () async {
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);
        final lama = await sesi(token.idSesi);
        await SesiAsesmenUlang.db.updateRow(
          db,
          lama.copyWith(
            kedaluwarsaPada: DateTime.now().toUtc().subtract(
              const Duration(minutes: 1),
            ),
          ),
        );
        final p = await perangkat3A();

        await expectLater(
          () => endpoints.asesmen.masukSesi(p, token.token),
          galat('ERR_PREREQUISITE_NOT_MET', 422),
        );
        expect((await sesi(token.idSesi)).statusSesi, 'KEDALUWARSA');
      });

      test('Perangkat Kelas dari rombel lain → 403', () async {
        final rombelIA = budi.idRombel;
        await buatAkun(
          db,
          namaLengkap: 'Tablet Kelas I-A',
          username: 'perangkat_1a',
          kataSandi: 'Kelas1A!x',
          peran: Peran.perangkatKelas,
          idRombelPerangkat: rombelIA,
        );
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);

        await expectLater(
          () async => endpoints.asesmen.masukSesi(
            await sebagai('perangkat_1a', 'Kelas1A!x'),
            token.token,
          ),
          galat('ERR_TIDAK_BERHAK', 403),
        );
        expect((await sesi(token.idSesi)).statusSesi, 'MENUNGGU');
      });

      test(
        '5 kali salah token → terkunci (429) walau token ke-6 benar',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await guru(),
            siti.id!,
          );
          final salah = token.token == '0000' ? '1111' : '0000';
          final p = await perangkat3A();
          for (var i = 0; i < 5; i++) {
            await expectLater(
              () => endpoints.asesmen.masukSesi(p, salah),
              galat('ERR_PREREQUISITE_NOT_MET', 422),
            );
          }

          await expectLater(
            () => endpoints.asesmen.masukSesi(p, token.token),
            throwsA(
              isA<GalatJeniuzKids>()
                  .having((g) => g.kategori, 'kategori', 429)
                  .having(
                    (g) => g.pesan,
                    'pesan',
                    'Terlalu banyak token yang salah. Tunggu 1 menit, '
                        'lalu coba lagi.',
                  ),
            ),
          );
          expect((await sesi(token.idSesi)).statusSesi, 'MENUNGGU');
        },
      );
    });

    group('kirimJawaban dan tinjauanSesi', () {
      test('jawaban dikirim → DIKIRIM; guru melihat skor per bab', () async {
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);
        final p = await perangkat3A();
        final masuk = await endpoints.asesmen.masukSesi(p, token.token);
        final kunci = {
          for (final s in await Soal.db.find(
            db,
            where: (t) => t.id.inSet({for (final s in masuk.soal) s.id}),
          ))
            s.id!: s.kunciJawaban,
        };
        // Bab pertama: semua benar. Bab lain: semua salah.
        final babPertama = masuk.soal.first.idBab;
        String salahDari(String k) => k == 'A' ? 'B' : 'A';
        await endpoints.asesmen.kirimJawaban(p, token.idSesi, [
          for (final s in masuk.soal)
            JawabanSesi(
              idSoal: s.id,
              jawaban: s.idBab == babPertama
                  ? kunci[s.id]!
                  : salahDari(kunci[s.id]!),
            ),
        ]);

        final tersimpan = await sesi(token.idSesi);
        expect(tersimpan.statusSesi, 'DIKIRIM');
        expect(tersimpan.waktuDikirim, isNotNull);

        final tinjauan = await endpoints.asesmen.tinjauanSesi(
          await guru(),
          token.idSesi,
        );
        expect(tinjauan.statusSesi, 'DIKIRIM');
        expect(tinjauan.idSiswa, siti.id);
        final skor = {for (final b in tinjauan.skorPerBab) b.idBab: b.skor};
        expect(skor.keys.toSet(), {for (final s in masuk.soal) s.idBab});
        expect(skor[babPertama], 100.0);
        expect(
          skor.entries.where((e) => e.key != babPertama).map((e) => e.value),
          everyElement(0.0),
        );
      });

      test('jawaban untuk sesi yang belum dimasuki → 422', () async {
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);

        await expectLater(
          () async => endpoints.asesmen.kirimJawaban(
            await perangkat3A(),
            token.idSesi,
            [],
          ),
          galat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('tinjauan sesi yang masih MENUNGGU: status tanpa skor', () async {
        final g = await guru();
        final token = await endpoints.asesmen.buatToken(g, siti.id!);

        final tinjauan = await endpoints.asesmen.tinjauanSesi(g, token.idSesi);

        expect(tinjauan.statusSesi, 'MENUNGGU');
        expect(tinjauan.skorPerBab, isEmpty);
      });
    });

    group('peran (REQ-F07, AT-9)', () {
      test('wali dan TBM memanggil endpoint asesmen → 403', () async {
        final token = await endpoints.asesmen.buatToken(await guru(), siti.id!);
        for (final (u, s) in [
          ('wali_slamet', 'Wali123!'),
          ('relawan_tbm', 'Tbm1234!'),
        ]) {
          final b = await sebagai(u, s);
          final ditolak = galat('ERR_UNAUTHORIZED_ROLE', 403);
          await expectLater(
            () => endpoints.asesmen.buatToken(b, siti.id!),
            ditolak,
          );
          await expectLater(
            () => endpoints.asesmen.masukSesi(b, token.token),
            ditolak,
          );
          await expectLater(
            () => endpoints.asesmen.kirimJawaban(b, token.idSesi, []),
            ditolak,
          );
          await expectLater(
            () => endpoints.asesmen.tinjauanSesi(b, token.idSesi),
            ditolak,
          );
        }
      });

      test(
        'Perangkat Kelas tidak bisa membaca skor atau membuat token → 403',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await guru(),
            siti.id!,
          );
          final p = await perangkat3A();
          final ditolak = galat('ERR_UNAUTHORIZED_ROLE', 403);

          await expectLater(
            () => endpoints.asesmen.tinjauanSesi(p, token.idSesi),
            ditolak,
          );
          await expectLater(
            () => endpoints.asesmen.buatToken(p, siti.id!),
            ditolak,
          );
        },
      );
    });
  });
}
