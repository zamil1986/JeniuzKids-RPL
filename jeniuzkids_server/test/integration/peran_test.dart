@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/akun/peran.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Scope lima peran dan helper otorisasi endpoint (PRD §3, §8; tiket 23).
/// Setiap test login sungguhan, memvalidasi token JWT-nya, lalu memakai
/// identitas hasil validasi itu sebagai identitas sesi.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Scope peran', (sessionBuilder, endpoints) {
    late Session sesiAwal;

    setUp(() => sesiAwal = sessionBuilder.build());

    Future<Pengguna> akun(
      String username,
      Peran peran, {
      UuidValue? idRombelPerangkat,
    }) => buatAkun(
      sesiAwal,
      namaLengkap: username,
      username: username,
      kataSandi: 'rahasia123',
      peran: peran,
      idRombelPerangkat: idRombelPerangkat,
    );

    /// Sesi yang membawa token hasil `akun.login` untuk [username].
    Future<Session> sesiDenganToken(String username) async {
      final hasil = await endpoints.akun.login(
        sessionBuilder,
        username,
        'rahasia123',
      );
      final info = await AuthServices.instance.tokenManager.validateToken(
        sesiAwal,
        hasil.token.token,
      );
      return sessionBuilder
          .copyWith(
            authentication: AuthenticationOverride.authenticationInfo(
              info!.userIdentifier,
              info.scopes,
            ),
          )
          .build();
    }

    test(
      'endpoint khusus guru dengan token wali → 403 ERR_UNAUTHORIZED_ROLE',
      () async {
        await akun('pak.wali', Peran.wali);
        final sesiWali = await sesiDenganToken('pak.wali');

        expect(
          () => pastikanPeran(sesiWali, {Peran.guruKelas}),
          throwsA(
            isA<GalatJeniuzKids>()
                .having((g) => g.kode, 'kode', 'ERR_UNAUTHORIZED_ROLE')
                .having((g) => g.kategori, 'kategori', 403),
          ),
        );
      },
    );

    test('token guru lolos dan peran dikembalikan', () async {
      await akun('bu.guru', Peran.guruKelas);
      final sesiGuru = await sesiDenganToken('bu.guru');

      expect(pastikanPeran(sesiGuru, {Peran.guruKelas}), Peran.guruKelas);
    });

    test('setiap peran punya satu scope bernama kode perannya', () {
      expect(
        {for (final p in Peran.values) scopePeran(p).name},
        {
          'GURU_KELAS',
          'ORANG_TUA',
          'RELAWAN_TBM',
          'KEPALA_SEKOLAH',
          'PERANGKAT_KELAS',
        },
      );
    });

    test('identitas Perangkat Kelas memuat id_rombel_perangkat', () async {
      final guru = await akun('bu.guru', Peran.guruKelas);
      final rombel = await Rombel.db.insertRow(
        sesiAwal,
        Rombel(
          namaRombel: 'III-A',
          tingkatKelas: 3,
          tahunAjaran: '2026/2027',
          idGuruWali: guru.id!,
        ),
      );
      final perangkat = await akun(
        'perangkat.3a',
        Peran.perangkatKelas,
        idRombelPerangkat: rombel.id,
      );
      final sesi = await sesiDenganToken('perangkat.3a');

      final identitas = await identitasPengguna(sesi, {Peran.perangkatKelas});

      expect(identitas.idPengguna, perangkat.id);
      expect(identitas.peran, Peran.perangkatKelas);
      expect(identitas.idRombelPerangkat, rombel.id);
    });

    test('identitas akun yang sudah dinonaktifkan → 403', () async {
      final wali = await akun('pak.wali', Peran.wali);
      final sesi = await sesiDenganToken('pak.wali');
      await Pengguna.db.updateRow(sesiAwal, wali.copyWith(statusAktif: false));

      await expectLater(
        identitasPengguna(sesi, {Peran.wali}),
        throwsA(
          isA<GalatJeniuzKids>().having(
            (g) => g.kode,
            'kode',
            'ERR_UNAUTHORIZED_ROLE',
          ),
        ),
      );
    });
  });
}
