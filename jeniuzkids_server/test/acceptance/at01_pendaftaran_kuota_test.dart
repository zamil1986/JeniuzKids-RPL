@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_rombel.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-1 (PRD §11, REQ-F01/D-05): daftar siswa tanpa email →
/// `BELUM_ASESMEN_AWAL`; siswa aktif ke-29 → 422; siswa `LULUS` tidak
/// dihitung kuota; siswa `PINDAH` kembali ke `AKTIF` di rombel berisi 28
/// siswa aktif → 422; setiap perubahan status menambah satu Jejak Perubahan.
/// Seed: Kelas I-A 27 aktif; Kelas III-A 26 aktif + Rina (`LULUS`).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-1 Pendaftaran dan kuota', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder guru;

    Future<UuidValue> rombel(String nama) async =>
        (await endpoints.rombelPdp.daftarRombel(
          guru,
        )).singleWhere((r) => r.namaRombel == nama).id;

    Future<int> siswaAktif(String nama) async =>
        (await endpoints.rombelPdp.daftarRombel(
          guru,
        )).singleWhere((r) => r.namaRombel == nama).jumlahSiswaAktif;

    Future<List<JejakPerubahan>> jejak(UuidValue idSiswa) =>
        JejakPerubahan.db.find(
          db,
          where: (j) => j.idSiswa.equals(idSiswa),
          orderBy: (j) => j.waktu,
        );

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      guru = await bantuan.guru();
    });

    test('siswa baru BELUM_ASESMEN_AWAL, tanpa level, persetujuan MENUNGGU; '
        'siswa aktif ke-29 ditolak', () async {
      final iA = await rombel('Kelas I-A');

      final hasil = await endpoints.rombelPdp.daftarkanSiswa(
        guru,
        iA,
        dataSiswaBaru(1),
      );

      expect(hasil.siswa.statusBelajar, 'BELUM_ASESMEN_AWAL');
      expect(hasil.siswa.idLevelAktif, isNull);
      expect(hasil.siswa.statusKeanggotaan, 'AKTIF');
      final persetujuan = await PersetujuanWali.db.findFirstRow(
        db,
        where: (p) => p.idSiswa.equals(hasil.siswa.id),
      );
      expect(persetujuan!.statusPersetujuan, 'MENUNGGU');
      expect(persetujuan.izinBerbagiTbm, isFalse);
      expect(await siswaAktif('Kelas I-A'), 28);

      await expectLater(
        endpoints.rombelPdp.daftarkanSiswa(guru, iA, dataSiswaBaru(2)),
        melemparGalat('ERR_KUOTA_ROMBEL_PENUH', 422),
      );
      expect(await siswaAktif('Kelas I-A'), 28);
    });

    test('siswa LULUS tidak dihitung kuota', () async {
      final iiiA = await rombel('Kelas III-A');

      await endpoints.rombelPdp.daftarkanSiswa(guru, iiiA, dataSiswaBaru(1));
      await endpoints.rombelPdp.daftarkanSiswa(guru, iiiA, dataSiswaBaru(2));

      expect(await siswaAktif('Kelas III-A'), 28);
      expect(
        await endpoints.rombelPdp.daftarSiswa(guru, iiiA),
        hasLength(29),
      );
      await expectLater(
        endpoints.rombelPdp.daftarkanSiswa(guru, iiiA, dataSiswaBaru(3)),
        melemparGalat('ERR_KUOTA_ROMBEL_PENUH', 422),
      );
    });

    test('PINDAH lalu kembali ke AKTIF: satu jejak per perubahan, berisi guru '
        'dan waktunya', () async {
      final andi = await siswaSeed(db, 'Andi');
      final idGuru = (await Rombel.db.findById(db, andi.idRombel))!.idGuruWali;
      final sebelum = DateTime.now().toUtc();

      final pindah = await endpoints.rombelPdp.ubahStatusKeanggotaan(
        guru,
        andi.id!,
        'PINDAH',
      );
      expect(pindah.statusKeanggotaan, 'PINDAH');
      expect((await jejak(andi.id!)).map((j) => j.jenisPerubahan), ['PINDAH']);
      expect(await siswaAktif('Kelas I-A'), 26);

      await endpoints.rombelPdp.ubahStatusKeanggotaan(guru, andi.id!, 'AKTIF');
      final semua = await jejak(andi.id!);
      expect(semua.map((j) => j.jenisPerubahan), ['PINDAH', 'AKTIF']);
      expect(semua.map((j) => j.idPenggunaPelaku).toSet(), {idGuru});
      for (final j in semua) {
        expect(
          j.waktu.difference(sebelum).abs(),
          lessThan(const Duration(minutes: 1)),
        );
      }
      expect(await siswaAktif('Kelas I-A'), 27);
    });

    test('kembali ke AKTIF saat rombel berisi 28 siswa aktif → 422, tanpa '
        'jejak', () async {
      final andi = await siswaSeed(db, 'Andi');
      await endpoints.rombelPdp.ubahStatusKeanggotaan(
        guru,
        andi.id!,
        'PINDAH',
      );
      for (final nomor in [1, 2]) {
        await endpoints.rombelPdp.daftarkanSiswa(
          guru,
          andi.idRombel,
          dataSiswaBaru(nomor),
        );
      }

      await expectLater(
        endpoints.rombelPdp.ubahStatusKeanggotaan(guru, andi.id!, 'AKTIF'),
        melemparGalat('ERR_KUOTA_ROMBEL_PENUH', 422),
      );

      expect(
        (await Siswa.db.findById(db, andi.id!))!.statusKeanggotaan,
        'PINDAH',
      );
      expect((await jejak(andi.id!)).map((j) => j.jenisPerubahan), ['PINDAH']);
    });
  });
}
