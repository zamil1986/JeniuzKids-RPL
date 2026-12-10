@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'test_tools/serverpod_test_tools.dart';

/// akun.login dan pembuatan akun (PRD §5.14, §8; tiket 23).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('akun.login', (sessionBuilder, endpoints) {
    setUp(() async {
      await buatAkun(
        sessionBuilder.build(),
        namaLengkap: 'Bu Sri',
        username: 'bu.sri',
        kataSandi: 'rahasia123',
        peran: Peran.guruKelas,
      );
    });

    test('login benar → token dan peran', () async {
      final hasil = await endpoints.akun.login(
        sessionBuilder,
        'bu.sri',
        'rahasia123',
      );

      expect(hasil.peran, 'GURU_KELAS');
      expect(hasil.namaLengkap, 'Bu Sri');
      expect(hasil.token.token, isNotEmpty);
      expect(hasil.token.scopeNames, {'GURU_KELAS'});
    });

    test('username tidak peka huruf besar dan spasi tepi', () async {
      final hasil = await endpoints.akun.login(
        sessionBuilder,
        '  Bu.Sri ',
        'rahasia123',
      );
      expect(hasil.peran, 'GURU_KELAS');
    });

    test('kata sandi salah → ERR_LOGIN_GAGAL', () async {
      await expectLater(
        endpoints.akun.login(sessionBuilder, 'bu.sri', 'salah-sandi'),
        throwsA(_galat('ERR_LOGIN_GAGAL', 403)),
      );
    });

    test('username tidak terdaftar → ERR_LOGIN_GAGAL yang sama', () async {
      await expectLater(
        endpoints.akun.login(sessionBuilder, 'tidak.ada', 'rahasia123'),
        throwsA(_galat('ERR_LOGIN_GAGAL', 403)),
      );
    });

    test(
      'salah ke-6 dalam 15 menit → 429, walau kata sandinya benar',
      () async {
        for (var i = 0; i < 5; i++) {
          await expectLater(
            endpoints.akun.login(sessionBuilder, 'bu.sri', 'salah-sandi'),
            throwsA(_galat('ERR_LOGIN_GAGAL', 403)),
          );
        }
        await expectLater(
          endpoints.akun.login(sessionBuilder, 'bu.sri', 'salah-sandi'),
          throwsA(_galat('ERR_TERLALU_BANYAK_PERCOBAAN', 429)),
        );
        await expectLater(
          endpoints.akun.login(sessionBuilder, 'bu.sri', 'rahasia123'),
          throwsA(
            _galat('ERR_TERLALU_BANYAK_PERCOBAAN', 429).having(
              (g) => g.pesan,
              'pesan',
              'Terlalu banyak percobaan masuk. Tunggu 15 menit, '
                  'lalu coba lagi.',
            ),
          ),
        );
      },
    );

    test('login berhasil mengosongkan hitungan gagal', () async {
      for (var i = 0; i < 4; i++) {
        await expectLater(
          endpoints.akun.login(sessionBuilder, 'bu.sri', 'salah-sandi'),
          throwsA(_galat('ERR_LOGIN_GAGAL', 403)),
        );
      }
      await endpoints.akun.login(sessionBuilder, 'bu.sri', 'rahasia123');
      await expectLater(
        endpoints.akun.login(sessionBuilder, 'bu.sri', 'salah-sandi'),
        throwsA(_galat('ERR_LOGIN_GAGAL', 403)),
      );
      final hasil = await endpoints.akun.login(
        sessionBuilder,
        'bu.sri',
        'rahasia123',
      );
      expect(hasil.peran, 'GURU_KELAS');
    });
  });

  // Transaksi serentak tidak didukung mode rollback test tools, jadi grup ini
  // memakai basis data sementara tanpa rollback.
  withServerpod(
    'akun.login serentak',
    rollbackDatabase: RollbackDatabase.disabled,
    (
      sessionBuilder,
      endpoints,
    ) {
      setUpAll(() async {
        await buatAkun(
          sessionBuilder.build(),
          namaLengkap: 'Bu Sri',
          username: 'bu.sri',
          kataSandi: 'rahasia123',
          peran: Peran.guruKelas,
        );
      });

      test('tebakan salah serentak tetap dibatasi 5 per 15 menit', () async {
        final hasil = await Future.wait([
          for (var i = 0; i < 8; i++)
            endpoints.akun
                .login(sessionBuilder, 'bu.sri', 'salah-sandi')
                .then<Object>((h) => h, onError: (Object e) => e),
        ]);
        final diperiksa = hasil.whereType<GalatJeniuzKids>().where(
          (g) => g.kode == 'ERR_LOGIN_GAGAL',
        );
        expect(diperiksa.length, 5);
        await expectLater(
          endpoints.akun.login(sessionBuilder, 'bu.sri', 'rahasia123'),
          throwsA(_galat('ERR_TERLALU_BANYAK_PERCOBAAN', 429)),
        );
      });
    },
  );

  withServerpod('buatAkun', (sessionBuilder, endpoints) {
    test('hash yang tersimpan adalah bcrypt cost 12', () async {
      final session = sessionBuilder.build();
      await buatAkun(
        session,
        namaLengkap: 'Pak Budi',
        username: '081234567890',
        kataSandi: 'rahasia123',
        peran: Peran.wali,
      );

      final baris = await session.db.unsafeQuery(
        "SELECT password_hash FROM pengguna "
        "WHERE no_hp_atau_username = '081234567890'",
      );
      final hash = baris.single.single as String;
      expect(hash, matches(RegExp(r'^\$2[aby]\$12\$[./A-Za-z0-9]{53}$')));
      expect(hash, isNot(contains('rahasia123')));
    });

    test('kata sandi < 8 karakter ditolak saat akun dibuat', () async {
      final session = sessionBuilder.build();
      await expectLater(
        buatAkun(
          session,
          namaLengkap: 'Pak Budi',
          username: 'pak.budi',
          kataSandi: 'rahasia',
          peran: Peran.wali,
        ),
        throwsA(_galat('ERR_KATA_SANDI_TERLALU_PENDEK', 422)),
      );
      expect(await Pengguna.db.count(session), 0);
    });
  });
}

TypeMatcher<GalatJeniuzKids> _galat(String kode, int kategori) =>
    isA<GalatJeniuzKids>()
        .having((g) => g.kode, 'kode', kode)
        .having((g) => g.kategori, 'kategori', kategori);
