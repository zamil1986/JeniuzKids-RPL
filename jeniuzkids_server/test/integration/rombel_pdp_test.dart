@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_rombel.dart';
import 'bantuan_seed.dart';
import 'test_tools/serverpod_test_tools.dart';

/// `rombelPdp` bagian Guru Kelas (PRD §5.1, §5.11, §8; tiket 30) selain yang
/// sudah dibuktikan AT-1.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('rombelPdp', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder guru;
    late Siswa andi;
    late Siswa siti;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      guru = await bantuan.guru();
      andi = await siswaSeed(db, 'Andi');
      siti = await siswaSeed(db, 'Siti');
    });

    /// Semua method guru, dipanggil dengan sesi [s] dan data milik guru seed.
    Map<String, Future<Object?> Function()> semuaMethod(TestSessionBuilder s) =>
        {
          'daftarSiswa': () =>
              endpoints.rombelPdp.daftarSiswa(s, andi.idRombel),
          'daftarkanSiswa': () => endpoints.rombelPdp.daftarkanSiswa(
            s,
            andi.idRombel,
            dataSiswaBaru(1),
          ),
          'ubahStatusKeanggotaan': () =>
              endpoints.rombelPdp.ubahStatusKeanggotaan(s, andi.id!, 'PINDAH'),
          'buatPerangkatKelas': () => endpoints.rombelPdp.buatPerangkatKelas(
            s,
            andi.idRombel,
            'perangkat_1a',
            'Kelas1A!x',
          ),
        };

    test('guru rombel lain → 403 di setiap method', () async {
      await buatAkun(
        db,
        namaLengkap: 'Pak Guru Lain',
        username: 'guru_lain',
        kataSandi: 'Guru4567!',
        peran: Peran.guruKelas,
      );
      final lain = await bantuan.sebagai('guru_lain', 'Guru4567!');

      expect(await endpoints.rombelPdp.daftarRombel(lain), isEmpty);
      for (final MapEntry(key: nama, value: panggil) in semuaMethod(
        lain,
      ).entries) {
        await expectLater(
          panggil(),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
          reason: nama,
        );
      }
    });

    test(
      'Perangkat Kelas, wali, TBM, dan kepala sekolah → 403 (AT-9)',
      () async {
        for (final s in [
          await bantuan.perangkat3A(),
          await bantuan.wali(),
          await bantuan.relawan(),
          await bantuan.kepsek(),
        ]) {
          final method = {
            ...semuaMethod(s),
            'daftarRombel': () => endpoints.rombelPdp.daftarRombel(s),
            'buatRombel': () =>
                endpoints.rombelPdp.buatRombel(s, 'Kelas II-A', 2, '2026/2027'),
          };
          for (final MapEntry(key: nama, value: panggil) in method.entries) {
            await expectLater(
              panggil(),
              melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
              reason: nama,
            );
          }
        }
      },
    );

    test(
      'daftarRombel memuat kedua rombel guru dengan jumlah siswa aktif',
      () async {
        final daftar = await endpoints.rombelPdp.daftarRombel(guru);

        expect(
          daftar.map(
            (r) => (r.namaRombel, r.jumlahSiswaAktif, r.kuotaMaksimal),
          ),
          [('Kelas I-A', 27, 28), ('Kelas III-A', 26, 28)],
        );
      },
    );

    test(
      'siswa Kelas III bisa berada di Level 1, 2, dan 3 (REQ-D01)',
      () async {
        final rombel = (await endpoints.rombelPdp.daftarRombel(
          guru,
        )).singleWhere((r) => r.tingkatKelas == 3);

        final siswa = await endpoints.rombelPdp.daftarSiswa(guru, rombel.id);

        expect(siswa.map((s) => s.idLevelAktif).toSet(), {
          'LEVEL_1',
          'LEVEL_2',
          'LEVEL_3',
        });
        final citra = siswa.singleWhere((s) => s.namaPanggilan == 'Citra');
        expect(citra.idLevelAktif, 'LEVEL_1');
      },
    );

    group('daftarkanSiswa', () {
      test('PIN disimpan sebagai hash bersalt yang cocok', () async {
        final hasil = await endpoints.rombelPdp.daftarkanSiswa(
          guru,
          andi.idRombel,
          dataSiswaBaru(1),
        );

        final baris = (await Siswa.db.findById(db, hasil.siswa.id))!;
        expect(baris.pinHash, isNot(contains('4321')));
        expect(
          verifikasiPin(
            pin: '4321',
            saltHex: baris.pinSalt!,
            hashHex: baris.pinHash!,
          ),
          isTrue,
        );
      });

      test(
        'username wali yang sudah ada ditautkan; sandi lamanya tetap',
        () async {
          final hasil = await endpoints.rombelPdp.daftarkanSiswa(
            guru,
            andi.idRombel,
            dataSiswaBaru(
              1,
              usernameWali: ' Wali_Slamet ',
              namaWali: 'Nama Lain',
              kataSandiWali: 'sandiLain1',
            ),
          );

          expect(hasil.waliSudahPunyaAkun, isTrue);
          expect(hasil.siswa.namaWali, 'Pak Slamet Raharjo');
          await bantuan.wali();
        },
      );

      test('username baru membuat akun wali yang bisa login', () async {
        final hasil = await endpoints.rombelPdp.daftarkanSiswa(
          guru,
          andi.idRombel,
          dataSiswaBaru(
            1,
            usernameWali: '081234567890',
            namaWali: 'Bu Wati',
            kataSandiWali: 'BuWati12',
          ),
        );

        expect(hasil.waliSudahPunyaAkun, isFalse);
        expect(hasil.siswa.namaWali, 'Bu Wati');
        final login = await endpoints.akun.login(
          sessionBuilder,
          '081234567890',
          'BuWati12',
        );
        expect(login.peran, 'ORANG_TUA');
      });

      test('username milik peran lain → 422', () async {
        await expectLater(
          endpoints.rombelPdp.daftarkanSiswa(
            guru,
            andi.idRombel,
            dataSiswaBaru(1, usernameWali: 'relawan_tbm'),
          ),
          melemparGalat('ERR_USERNAME_TERPAKAI', 422),
        );
      });

      test('NISN ganda → 422 dan akun wali baru tidak tertinggal', () async {
        await expectLater(
          endpoints.rombelPdp.daftarkanSiswa(
            guru,
            andi.idRombel,
            dataSiswaBaru(
              1,
              usernameWali: 'wali_baru',
              namaWali: 'Bu Wati',
              kataSandiWali: 'BuWati12',
            ).copyWith(nisnLokal: andi.nisnLokal),
          ),
          melemparGalat('ERR_NISN_GANDA', 422),
        );
        expect(
          await Pengguna.db.count(
            db,
            where: (p) => p.noHpAtauUsername.equals('wali_baru'),
          ),
          0,
        );
      });

      test('isian yang salah → 422', () async {
        final sah = dataSiswaBaru(1);
        for (final (nama, data, kode) in [
          ('nama', sah.copyWith(namaLengkap: ' '), 'ERR_MASUKAN_TIDAK_SAH'),
          (
            'panggilan',
            sah.copyWith(namaPanggilan: 'a' * 31),
            'ERR_MASUKAN_TIDAK_SAH',
          ),
          ('nisn', sah.copyWith(nisnLokal: ''), 'ERR_MASUKAN_TIDAK_SAH'),
          ('pin', sah.copyWith(pin: '12'), 'ERR_MASUKAN_TIDAK_SAH'),
          (
            'tanggal',
            sah.copyWith(tanggalLahir: DateTime.utc(2999)),
            'ERR_MASUKAN_TIDAK_SAH',
          ),
          (
            'wali baru tanpa nama',
            sah.copyWith(usernameWali: 'wali_baru'),
            'ERR_MASUKAN_TIDAK_SAH',
          ),
          (
            'sandi wali pendek',
            sah.copyWith(
              usernameWali: 'wali_baru',
              namaWali: 'Bu Wati',
              kataSandiWali: 'pendek',
            ),
            'ERR_KATA_SANDI_TERLALU_PENDEK',
          ),
        ]) {
          await expectLater(
            endpoints.rombelPdp.daftarkanSiswa(guru, andi.idRombel, data),
            melemparGalat(kode, 422),
            reason: nama,
          );
        }
      });
    });

    group('ubahStatusKeanggotaan', () {
      Future<int> jumlahJejak(UuidValue idSiswa) => JejakPerubahan.db.count(
        db,
        where: (j) => j.idSiswa.equals(idSiswa),
      );

      test('status yang sama tidak menambah jejak', () async {
        await endpoints.rombelPdp.ubahStatusKeanggotaan(
          guru,
          andi.id!,
          'AKTIF',
        );
        expect(await jumlahJejak(andi.id!), 0);
      });

      test('siswa yang sudah dianonimkan → 422 tanpa jejak baru', () async {
        final rina = await siswaSeed(db, 'Rina');
        await Siswa.db.updateRow(
          db,
          rina.copyWith(dianonimkanPada: DateTime.now().toUtc()),
        );
        final sebelum = await jumlahJejak(rina.id!);

        await expectLater(
          endpoints.rombelPdp.ubahStatusKeanggotaan(guru, rina.id!, 'AKTIF'),
          melemparGalat('ERR_SISWA_DIANONIMKAN', 422),
        );
        expect(await jumlahJejak(rina.id!), sebelum);
      });

      test('status tak dikenal dan ANONIMISASI → 422', () async {
        for (final status in ['KELUAR', 'ANONIMISASI']) {
          await expectLater(
            endpoints.rombelPdp.ubahStatusKeanggotaan(guru, andi.id!, status),
            melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
          );
        }
      });

      test('siswa yang tidak ada → 403', () async {
        await expectLater(
          endpoints.rombelPdp.ubahStatusKeanggotaan(
            guru,
            const Uuid().v4obj(),
            'LULUS',
          ),
          melemparGalat('ERR_TIDAK_BERHAK', 403),
        );
      });
    });

    group('buatRombel', () {
      test('rombel baru diampu pemanggil, kosong, kuota 28', () async {
        final baru = await endpoints.rombelPdp.buatRombel(
          guru,
          ' Kelas II-A ',
          2,
          '2026/2027',
        );

        expect(baru.namaRombel, 'Kelas II-A');
        expect((baru.jumlahSiswaAktif, baru.kuotaMaksimal), (0, 28));
        expect(await endpoints.rombelPdp.daftarSiswa(guru, baru.id), isEmpty);
        expect(await endpoints.rombelPdp.daftarRombel(guru), hasLength(3));
      });

      test('isian yang salah → 422', () async {
        for (final (nama, tingkat, tahun) in [
          ('', 2, '2026/2027'),
          ('Kelas VII-A', 7, '2026/2027'),
          ('Kelas II-A', 2, '2026'),
        ]) {
          await expectLater(
            endpoints.rombelPdp.buatRombel(guru, nama, tingkat, tahun),
            melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
          );
        }
      });
    });

    group('buatPerangkatKelas', () {
      test('akun terikat ke rombel itu dan bisa login', () async {
        final username = await endpoints.rombelPdp.buatPerangkatKelas(
          guru,
          andi.idRombel,
          'Perangkat_1A',
          'Kelas1A!x',
        );

        expect(username, 'perangkat_1a');
        final login = await endpoints.akun.login(
          sessionBuilder,
          username,
          'Kelas1A!x',
        );
        expect(login.peran, 'PERANGKAT_KELAS');
        expect(login.idRombelPerangkat, andi.idRombel);
      });

      test('username terpakai atau sandi pendek → 422', () async {
        await expectLater(
          endpoints.rombelPdp.buatPerangkatKelas(
            guru,
            andi.idRombel,
            'perangkat_3a',
            'Kelas1A!x',
          ),
          melemparGalat('ERR_USERNAME_TERPAKAI', 422),
        );
        await expectLater(
          endpoints.rombelPdp.buatPerangkatKelas(
            guru,
            andi.idRombel,
            'perangkat_1a',
            'pendek',
          ),
          melemparGalat('ERR_KATA_SANDI_TERLALU_PENDEK', 422),
        );
      });
    });

    test('daftarSiswa memuat sesi asesmen terakhir, statusnya menurut jam '
        'server (K7)', () async {
      final sekarang = DateTime.now().toUtc();
      final idGuru = (await Rombel.db.findById(db, siti.idRombel))!.idGuruWali;
      Future<SesiAsesmenUlang> sesi(
        String token,
        String status,
        Duration selisih,
      ) => SesiAsesmenUlang.db.insertRow(
        db,
        SesiAsesmenUlang(
          idSiswa: siti.id!,
          idRombel: siti.idRombel,
          idLevelDiuji: 'LEVEL_2',
          idGuruPembuat: idGuru,
          token: token,
          kedaluwarsaPada: sekarang.add(selisih),
          statusSesi: status,
        ),
      );
      Future<SesiAsesmenRingkas?> terakhir() async =>
          (await endpoints.rombelPdp.daftarSiswa(
            guru,
            siti.idRombel,
          )).singleWhere((s) => s.id == siti.id).sesiAsesmenTerakhir;

      expect(await terakhir(), isNull);

      final lewat = await sesi('1111', 'MENUNGGU', -const Duration(hours: 1));
      expect((await terakhir())!.idSesi, lewat.id);
      expect((await terakhir())!.statusSesi, 'KEDALUWARSA');

      final baru = await sesi('2222', 'DIKERJAKAN', const Duration(minutes: 9));
      expect((await terakhir())!.idSesi, baru.id);
      expect((await terakhir())!.statusSesi, 'DIKERJAKAN');
    });
  });

  // Transaksi serentak sungguhan tidak didukung mode rollback.
  withServerpod(
    'kuota serentak',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      test(
        'dua pendaftaran bersamaan di kursi terakhir: satu ditolak',
        () async {
          final db = sessionBuilder.build();
          await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
          final guru = await BantuanSeed(sessionBuilder, endpoints).guru();
          final iA = (await siswaSeed(db, 'Andi')).idRombel;

          final hasil = await Future.wait([
            for (final nomor in [1, 2])
              endpoints.rombelPdp
                  .daftarkanSiswa(guru, iA, dataSiswaBaru(nomor))
                  .then<Object>((h) => h, onError: (Object e) => e),
          ]);

          expect(hasil.whereType<HasilPendaftaranSiswa>(), hasLength(1));
          expect(
            hasil.whereType<GalatJeniuzKids>().map((g) => g.kode),
            ['ERR_KUOTA_ROMBEL_PENUH'],
          );
        },
      );
    },
  );
}
