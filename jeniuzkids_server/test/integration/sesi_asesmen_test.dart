@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Token Sesi Asesmen dan sesi asesmen ulang di server (PRD §5.6 butir 1–3,
/// §8; ADR-0005; REQ-F07; tiket 40). Kasus AT-14 ada di
/// `test/acceptance/at14_token_sesi_test.dart`. Data awal dari seed Jlarem:
/// Siti (Kelas III-A, Level 2) dijadikan `SIAP_ASESMEN_ULANG`, Budi (Kelas
/// I-A) tetap `BERLATIH`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Sesi asesmen ulang', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa siti;
    late Siswa budi;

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

    group('buatToken', () {
      test(
        'siswa SIAP_ASESMEN_ULANG → token 4 digit berlaku 60 menit',
        () async {
          final sebelum = DateTime.now().toUtc();
          final token = await endpoints.asesmen.buatToken(
            await bantuan.guru(),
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
          () async =>
              endpoints.asesmen.buatToken(await bantuan.guru(), budi.id!),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('siswa Lulus atau Pindah → 422 dan token tidak dibuat', () async {
        final g = await bantuan.guru();
        for (final status in ['LULUS', 'PINDAH']) {
          await Siswa.db.updateRow(
            db,
            siti.copyWith(statusKeanggotaan: status),
          );
          await expectLater(
            () => endpoints.asesmen.buatToken(g, siti.id!),
            melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
          );
        }
        expect(await SesiAsesmenUlang.db.count(db), 0);
      });

      test('token aktif di satu rombel selalu unik', () async {
        final g = await bantuan.guru();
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
          final g = await bantuan.guru();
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
            await bantuan.sebagai('guru.lain', 'rahasia123'),
            siti.id!,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });
    });

    group('masukSesi', () {
      test(
        '5 kali salah token → terkunci (429) walau token ke-6 benar',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await bantuan.guru(),
            siti.id!,
          );
          final salah = token.token == '0000' ? '1111' : '0000';
          final p = await bantuan.perangkat3A();
          for (var i = 0; i < 5; i++) {
            await expectLater(
              () => endpoints.asesmen.masukSesi(p, salah),
              melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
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

      test('hanya soal pemahaman isi yang membawa teks bacaan babnya', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        final masuk = await endpoints.asesmen.masukSesi(
          await bantuan.perangkat3A(),
          token.token,
        );
        String? bacaanUntuk(String pertanyaan) => masuk.soal
            .singleWhere((s) => s.pertanyaanTeks == pertanyaan)
            .teksBacaan;

        // Bab 2 dan Bab 5 Level 2 (konten/level_2).
        expect(
          bacaanUntuk('Siapa yang pergi ke sawah?'),
          startsWith('Pak Darto pergi ke sawah pagi-pagi.'),
        );
        expect(
          bacaanUntuk('Siapa pemilik Si Belang?'),
          startsWith('Sari punya seekor kucing.'),
        );
        // Bacaan bab memuat kata yang ditanyakan (Literasi) atau cara
        // menghitungnya (Numerasi), jadi tidak ikut dikirim.
        expect(bacaanUntuk("Pilih tulisan 'caping'."), isNull);
        expect(bacaanUntuk('19 − 6 = ...'), isNull);
      });
    });

    group('kirimJawaban dan tinjauanSesi', () {
      test('jawaban dikirim → DIKIRIM; guru melihat skor per bab', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        final p = await bantuan.perangkat3A();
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
          await bantuan.guru(),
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

      test(
        'jawaban telat untuk sesi DIKERJAKAN tetap diterima → DIKIRIM',
        () async {
          final token = await endpoints.asesmen.buatToken(
            await bantuan.guru(),
            siti.id!,
          );
          final p = await bantuan.perangkat3A();
          final masuk = await endpoints.asesmen.masukSesi(p, token.token);
          final dibuka = await sesi(token.idSesi);
          await SesiAsesmenUlang.db.updateRow(
            db,
            dibuka.copyWith(
              kedaluwarsaPada: DateTime.now().toUtc().subtract(
                const Duration(minutes: 5),
              ),
            ),
          );

          // Guru memantau sesudah batas token: sesi tetap DIKERJAKAN.
          final dipantau = await endpoints.asesmen.tinjauanSesi(
            await bantuan.guru(),
            token.idSesi,
          );
          expect(dipantau.statusSesi, 'DIKERJAKAN');

          await endpoints.asesmen.kirimJawaban(p, token.idSesi, [
            JawabanSesi(idSoal: masuk.soal.first.id, jawaban: 'A'),
          ]);

          expect((await sesi(token.idSesi)).statusSesi, 'DIKIRIM');
        },
      );

      test('kiriman ulang dengan jawaban yang sama diterima tanpa mengubah '
          'sesi; jawaban yang berbeda → 422', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        final p = await bantuan.perangkat3A();
        final masuk = await endpoints.asesmen.masukSesi(p, token.token);
        List<JawabanSesi> semua(String jawaban) => [
          for (final s in masuk.soal)
            JawabanSesi(idSoal: s.id, jawaban: jawaban),
        ];
        await endpoints.asesmen.kirimJawaban(p, token.idSesi, semua('A'));
        final pertama = await sesi(token.idSesi);

        // Balasan pertama hilang di jaringan, jadi perangkat mengirim lagi.
        await endpoints.asesmen.kirimJawaban(p, token.idSesi, semua('A'));
        await expectLater(
          () => endpoints.asesmen.kirimJawaban(p, token.idSesi, semua('B')),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );

        final akhir = await sesi(token.idSesi);
        expect(akhir.statusSesi, 'DIKIRIM');
        expect(akhir.waktuDikirim, pertama.waktuDikirim);
        expect(akhir.jawaban!.map((j) => j.jawaban).toSet(), {'A'});
      });

      test('jawaban untuk sesi yang belum dimasuki → 422', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );

        await expectLater(
          () async => endpoints.asesmen.kirimJawaban(
            await bantuan.perangkat3A(),
            token.idSesi,
            [],
          ),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
      });

      test('tinjauan sesi yang masih MENUNGGU: status tanpa skor', () async {
        final g = await bantuan.guru();
        final token = await endpoints.asesmen.buatToken(g, siti.id!);

        final tinjauan = await endpoints.asesmen.tinjauanSesi(g, token.idSesi);

        expect(tinjauan.statusSesi, 'MENUNGGU');
        expect(tinjauan.skorPerBab, isEmpty);
      });
    });

    group('audioSoal', () {
      late TestSessionBuilder perangkat;

      /// Siti di [level], sudah memasukkan tokennya di perangkat III-A.
      Future<SesiAsesmenMasuk> masukDiLevel(String level) async {
        await Siswa.db.updateRow(db, siti.copyWith(idLevelAktif: level));
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        perangkat = await bantuan.perangkat3A();
        return endpoints.asesmen.masukSesi(perangkat, token.token);
      }

      test('semua soal Level 1 di sesi punya audio yang bisa diambil', () async {
        final masuk = await masukDiLevel('LEVEL_1');

        expect(masuk.soal.map((s) => s.urlAudioPrompt), everyElement(isNotNull));
        final audio = await endpoints.asesmen.audioSoal(
          perangkat,
          masuk.idSesi,
          masuk.soal.first.id,
        );
        expect(audio.lengthInBytes, inInclusiveRange(1, 50 * 1024));
      });

      test('soal latihan, soal level lain, dan soal tanpa audio → 403', () async {
        final masuk = await masukDiLevel('LEVEL_2');
        Future<Soal> soal(String level, String peruntukan) async {
          final bab = await MateriBab.db.find(
            db,
            where: (b) => b.idLevel.equals(level),
          );
          return (await Soal.db.findFirstRow(
            db,
            where: (s) =>
                s.idBab.inSet({for (final b in bab) b.id!}) &
                s.peruntukanSoal.equals(peruntukan),
          ))!;
        }

        for (final id in [
          (await soal('LEVEL_2', 'LATIHAN_BAB')).id!,
          (await soal('LEVEL_1', 'ASESMEN_ULANG')).id!,
          masuk.soal.first.id, // soal sesi ini, tetapi Level 2 tanpa audio
          const Uuid().v4obj(),
        ]) {
          await expectLater(
            () => endpoints.asesmen.audioSoal(perangkat, masuk.idSesi, id),
            melemparGalat('ERR_TIDAK_BERHAK', 403),
          );
        }
      });

      test('sesi milik perangkat lain atau tidak dikenal → 403', () async {
        final masuk = await masukDiLevel('LEVEL_1');
        await buatAkun(
          db,
          namaLengkap: 'Tablet Kedua III-A',
          username: 'perangkat_3a_2',
          kataSandi: 'Kelas3A!2',
          peran: Peran.perangkatKelas,
          idRombelPerangkat: siti.idRombel,
        );
        final lain = await bantuan.sebagai('perangkat_3a_2', 'Kelas3A!2');

        await expectLater(
          () => endpoints.asesmen.audioSoal(
            lain,
            masuk.idSesi,
            masuk.soal.first.id,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
        await expectLater(
          () => endpoints.asesmen.audioSoal(
            perangkat,
            const Uuid().v4obj(),
            masuk.soal.first.id,
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });

      test('sesudah jawaban dikirim → 422; akun wali → 403', () async {
        final masuk = await masukDiLevel('LEVEL_1');
        final idSoal = masuk.soal.first.id;
        await endpoints.asesmen.kirimJawaban(perangkat, masuk.idSesi, []);

        await expectLater(
          () => endpoints.asesmen.audioSoal(perangkat, masuk.idSesi, idSoal),
          melemparGalat('ERR_PREREQUISITE_NOT_MET', 422),
        );
        await expectLater(
          () async => endpoints.asesmen.audioSoal(
            await bantuan.wali(),
            masuk.idSesi,
            idSoal,
          ),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });
    });

    group('peran (REQ-F07, AT-9)', () {
      test('wali dan TBM memanggil endpoint asesmen → 403', () async {
        final token = await endpoints.asesmen.buatToken(
          await bantuan.guru(),
          siti.id!,
        );
        for (final (u, s) in [
          ('wali_slamet', 'Wali123!'),
          ('relawan_tbm', 'Tbm1234!'),
        ]) {
          final b = await bantuan.sebagai(u, s);
          final ditolak = melemparGalat('ERR_UNAUTHORIZED_ROLE', 403);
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
            await bantuan.guru(),
            siti.id!,
          );
          final p = await bantuan.perangkat3A();
          final ditolak = melemparGalat('ERR_UNAUTHORIZED_ROLE', 403);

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
