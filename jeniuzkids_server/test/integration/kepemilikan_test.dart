@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/akun/akun.dart';
import 'package:jeniuzkids_server/src/akun/kepemilikan.dart';
import 'package:jeniuzkids_server/src/akun/peran.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'test_tools/serverpod_test_tools.dart';

/// Pemeriksaan kepemilikan yang dipakai bersama banyak endpoint (PRD §3,
/// §5.8, §5.9). Data dari seed Jlarem: Budi dan Siti anak `wali_slamet`;
/// Budi dan Citra siswa binaan, Siti tidak.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Kepemilikan', (sessionBuilder, endpoints) {
    late Session db;
    final tidakBerhak = melemparGalat('ERR_TIDAK_BERHAK', 403);
    final takDikenal = UuidValue.fromString(
      '00000000-0000-4000-8000-000000000000',
    );

    Future<IdentitasPengguna> identitas(String username) async {
      final p = (await Pengguna.db.findFirstRow(
        db,
        where: (t) => t.noHpAtauUsername.equals(username),
      ))!;
      return IdentitasPengguna(
        idPengguna: p.id!,
        peran: Peran.dariKode(p.peran),
        idRombelPerangkat: p.idRombelPerangkat,
      );
    }

    Future<Siswa> luluskan(Siswa siswa) =>
        Siswa.db.updateRow(db, siswa.copyWith(statusKeanggotaan: 'LULUS'));

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
    });

    test('guru hanya berhak atas rombel yang ia pegang', () async {
      final budi = await siswaSeed(db, 'Budi');
      await buatAkun(
        db,
        namaLengkap: 'Guru Lain',
        username: 'guru.lain',
        kataSandi: 'rahasia123',
        peran: Peran.guruKelas,
      );
      final guru = await identitas('guru_jlarem1');

      final rombel = await pastikanGuruRombel(db, guru, budi.idRombel);

      expect(rombel.id, budi.idRombel);
      await expectLater(
        pastikanGuruRombel(db, await identitas('guru.lain'), budi.idRombel),
        tidakBerhak,
      );
      await expectLater(pastikanGuruRombel(db, guru, takDikenal), tidakBerhak);
    });

    test('wali hanya berhak atas anaknya, termasuk yang sudah lulus', () async {
      final wali = await identitas('wali_slamet');
      final budi = await siswaSeed(db, 'Budi');
      final citra = await siswaSeed(db, 'Citra');

      expect((await pastikanWaliSiswa(db, wali, budi.id!)).id, budi.id);
      await expectLater(pastikanWaliSiswa(db, wali, citra.id!), tidakBerhak);
      await expectLater(pastikanWaliSiswa(db, wali, takDikenal), tidakBerhak);

      await luluskan(budi);
      expect((await pastikanWaliSiswa(db, wali, budi.id!)).id, budi.id);
    });

    test('pendamping: wali untuk anaknya, TBM untuk siswa binaan', () async {
      final wali = await identitas('wali_slamet');
      final relawan = await identitas('relawan_tbm');
      final budi = await siswaSeed(db, 'Budi');
      final siti = await siswaSeed(db, 'Siti');
      final citra = await siswaSeed(db, 'Citra');

      for (final (pendamping, siswa) in [
        (wali, budi),
        (wali, siti),
        (relawan, budi),
        (relawan, citra),
      ]) {
        final hasil = await pastikanPendampingSiswa(db, pendamping, siswa.id!);
        expect(hasil.id, siswa.id);
      }
      for (final (pendamping, idSiswa) in [
        (wali, citra.id!),
        (relawan, siti.id!),
        (relawan, takDikenal),
        (await identitas('guru_jlarem1'), budi.id!),
      ]) {
        await expectLater(
          pastikanPendampingSiswa(db, pendamping, idSiswa),
          tidakBerhak,
        );
      }
    });

    test('siswa yang tidak AKTIF tidak bisa didampingi lagi', () async {
      final budi = await luluskan(await siswaSeed(db, 'Budi'));

      for (final username in ['wali_slamet', 'relawan_tbm']) {
        await expectLater(
          pastikanPendampingSiswa(db, await identitas(username), budi.id!),
          tidakBerhak,
        );
      }
    });

    test('siswa tanpa baris persetujuan bukan siswa binaan', () async {
      final budi = await siswaSeed(db, 'Budi');
      await PersetujuanWali.db.deleteWhere(
        db,
        where: (t) => t.idSiswa.equals(budi.id!),
      );

      await expectLater(
        pastikanPendampingSiswa(
          db,
          await identitas('relawan_tbm'),
          budi.id!,
        ),
        tidakBerhak,
      );
    });
  });
}
