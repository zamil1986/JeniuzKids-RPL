@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'bantuan_auth.dart';
import 'bantuan_seed.dart';
import 'bantuan_sinkron.dart';
import 'test_tools/serverpod_test_tools.dart';

/// `rombelPdp.simpanPersetujuanWali` dan `rombelPdp.siswaBinaanTbm`
/// (PRD §5.9, §8).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Persetujuan Wali dan Siswa Binaan', (
    sessionBuilder,
    endpoints,
  ) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late Siswa budi;
    late Siswa siti;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      budi = await siswaSeed(db, 'Budi');
      siti = await siswaSeed(db, 'Siti');
    });

    Future<PersetujuanWali> tersimpan(Siswa siswa) async =>
        (await PersetujuanWali.db.findFirstRow(
          db,
          where: (p) => p.idSiswa.equals(siswa.id!),
        ))!;

    Future<PersetujuanSiswa> simpan(
      Siswa siswa,
      String status,
      bool izin,
    ) async => endpoints.rombelPdp.simpanPersetujuanWali(
      await bantuan.wali(),
      siswa.id!,
      status,
      izin,
    );

    group('simpanPersetujuanWali', () {
      test('mencatat waktu persetujuan dan metode consent digital', () async {
        final andi = await siswaSeed(db, 'Andi');
        await Siswa.db.updateRow(db, andi.copyWith(idWali: budi.idWali));
        final sebelum = DateTime.now().toUtc();

        final hasil = await simpan(andi, 'DISETUJUI', true);

        expect(
          (hasil.idSiswa, hasil.statusPersetujuan, hasil.izinBerbagiTbm),
          (andi.id, 'DISETUJUI', true),
        );
        final baris = await tersimpan(andi);
        expect(baris.metodePersetujuan, 'CONSENT_DIGITAL_WALI');
        expect(baris.waktuPersetujuan!.isBefore(sebelum), isFalse);
        expect(baris.waktuIzinTbmDicabut, isNull);
      });

      test('siswa tanpa baris persetujuan dianggap MENUNGGU', () async {
        await PersetujuanWali.db.deleteWhere(
          db,
          where: (p) => p.idSiswa.equals(siti.id!),
        );
        await simpan(siti, 'DISETUJUI', true);
        final baris = await tersimpan(siti);
        expect(
          (baris.statusPersetujuan, baris.izinBerbagiTbm),
          (
            'DISETUJUI',
            true,
          ),
        );
      });

      test('persetujuan dicabut saat izin TBM menyala: waktu pencabutan '
          'tercatat dan TBM kehilangan siswa itu', () async {
        final hasil = await simpan(budi, 'DICABUT', false);

        expect(
          (hasil.statusPersetujuan, hasil.izinBerbagiTbm),
          (
            'DICABUT',
            false,
          ),
        );
        expect((await tersimpan(budi)).waktuIzinTbmDicabut, isNotNull);
        final binaan = await endpoints.rombelPdp.siswaBinaanTbm(
          await bantuan.relawan(),
        );
        expect([for (final s in binaan) s.idSiswa], isNot(contains(budi.id)));
      });

      test('AT-13 lewat endpoint: percobaan TBM sebelum pencabutan diterima, '
          'sesudahnya ditolak', () async {
        await simpan(budi, 'DISETUJUI', false);
        final dicabut = (await tersimpan(budi)).waktuIzinTbmDicabut!;
        final sebelum = percobaan(
          budi,
          await babSeed(db, 9),
          90,
          waktu: dicabut.subtract(const Duration(minutes: 30)),
        );
        final sesudah = percobaan(
          budi,
          await babSeed(db, 10),
          90,
          waktu: dicabut.add(const Duration(minutes: 30)),
        );

        final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
          await bantuan.relawan(),
          batch([sebelum, sesudah]),
        );

        expect(hasil.ackIds, [sebelum.idPercobaanLokal]);
        expect(hasil.penolakan, [
          (sesudah.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
        ]);
        expect(hasil.profilDicabut, [budi.id]);
      });

      test('wali tidak bisa kembali ke MENUNGGU, dan izin TBM butuh '
          'persetujuan → 422', () async {
        await expectLater(
          simpan(budi, 'MENUNGGU', false),
          melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
        );
        await expectLater(
          simpan(budi, 'DICABUT', true),
          melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
        );
        await expectLater(
          simpan(budi, 'BOLEH', true),
          melemparGalat('ERR_MASUKAN_TIDAK_SAH', 422),
        );
        expect((await tersimpan(budi)).izinBerbagiTbm, isTrue);
      });

      test('hanya wali: Relawan TBM dan guru → 403', () async {
        for (final pemanggil in [
          await bantuan.relawan(),
          await bantuan.guru(),
        ]) {
          await expectLater(
            endpoints.rombelPdp.simpanPersetujuanWali(
              pemanggil,
              budi.id!,
              'DICABUT',
              false,
            ),
            melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
          );
        }
      });
    });

    group('siswaBinaanTbm', () {
      test(
        'atribut minimal Budi: level aktif, progres, dan bab belum tuntas',
        () async {
          final hasil = await endpoints.rombelPdp.siswaBinaanTbm(
            await bantuan.relawan(),
          );
          final b = hasil.singleWhere((s) => s.idSiswa == budi.id);
          expect(
            (
              b.namaRombel,
              b.idLevelAktif,
              b.statusBelajar,
              b.persentaseProgres,
            ),
            ('Kelas I-A', 'LEVEL_1', 'BERLATIH', 80.0),
          );
          // Budi: 8/10 tuntas, Bab 9 belum dikerjakan, Bab 10 = 50.
          expect(
            [for (final bab in b.babBelumTuntas) bab.nomorUrutBab],
            [9, 10],
          );
          final citra = hasil.singleWhere((s) => s.namaPanggilan == 'Citra');
          expect(
            [
              for (final bab in citra.babBelumTuntas)
                (bab.nomorUrutBab, bab.wajibUlangRemedial),
            ],
            [(4, true), (10, true)],
          );
        },
      );

      test('siswa binaan yang tidak AKTIF tidak dikirim', () async {
        await Siswa.db.updateRow(
          db,
          budi.copyWith(statusKeanggotaan: 'PINDAH'),
        );
        final hasil = await endpoints.rombelPdp.siswaBinaanTbm(
          await bantuan.relawan(),
        );
        expect([for (final s in hasil) s.namaPanggilan], ['Citra']);
      });

      test('hanya Relawan TBM: wali → 403', () async {
        expect(
          endpoints.rombelPdp.siswaBinaanTbm(await bantuan.wali()),
          melemparGalat('ERR_UNAUTHORIZED_ROLE', 403),
        );
      });
    });
  });
}
