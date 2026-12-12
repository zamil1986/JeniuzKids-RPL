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

/// Lencana status dan "terakhir sinkron" di `rombelPdp.daftarSiswa` (PRD §9
/// Layar 3, REQ-F05, MD-04; tiket 39).
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('Dasbor Guru: status siswa', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);
    late Session db;
    late TestSessionBuilder guru;

    setUp(() async {
      db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      guru = await bantuan.guru();
    });

    Future<SiswaRombel> diDasbor(Siswa siswa) async =>
        (await endpoints.rombelPdp.daftarSiswa(
          guru,
          siswa.idRombel,
        )).singleWhere((s) => s.id == siswa.id);

    test('Budi tersinkron → Siap Asesmen Ulang saat dasbor dimuat ulang',
        () async {
      final budi = await siswaSeed(db, 'Budi');
      final sebelum = await diDasbor(budi);
      expect(
        (sebelum.statusBelajar, sebelum.persentaseProgres),
        ('BERLATIH', 80.0),
      );

      await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.wali(),
        batch([percobaan(budi, await babSeed(db, 9), 90)]),
      );

      final sesudah = await diDasbor(budi);
      expect(
        (sesudah.statusBelajar, sesudah.persentaseProgres),
        ('SIAP_ASESMEN_ULANG', 90.0),
      );
      expect(sesudah.nomorBabRemedial, isEmpty);
      expect(sesudah.perluPendampinganKhusus, isFalse);
    });

    test('Citra: Remedial Bab 4 dan 10, Perlu Pendampingan Khusus', () async {
      final citra = await diDasbor(await siswaSeed(db, 'Citra'));
      expect(citra.statusBelajar, 'REMEDIAL_BAB');
      expect(citra.nomorBabRemedial, [4, 10]);
      expect(citra.perluPendampinganKhusus, isTrue);
    });

    test('terakhir sinkron = waktu sinkron paling akhir per perangkat, '
        'terbaru dulu', () async {
      final budi = await siswaSeed(db, 'Budi');
      final wali = await bantuan.wali();
      final relawan = await bantuan.relawan();
      final bab9 = await babSeed(db, 9);
      final bab10 = await babSeed(db, 10);

      await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budi, bab9, 50)], idPerangkat: 'hp-a'),
      );
      await endpoints.sinkronisasi.kirimLatihanBatch(
        relawan,
        batch([percobaan(budi, bab10, 60)], idPerangkat: 'hp-b'),
      );
      final antara = DateTime.now().toUtc();
      await endpoints.sinkronisasi.kirimLatihanBatch(
        wali,
        batch([percobaan(budi, bab9, 70)], idPerangkat: 'hp-a'),
      );

      final sinkron = (await diDasbor(budi)).sinkronPerangkat;
      expect(
        [for (final p in sinkron) p.idPerangkat],
        ['hp-a', 'hp-b', 'hp-wali-demo'],
      );
      // hp-a dua kali sinkron: yang ditampilkan yang kedua.
      expect(sinkron[0].terakhirSinkron.isBefore(antara), isFalse);
      expect(sinkron[1].terakhirSinkron.isAfter(antara), isFalse);
    });

    test('siswa yang belum pernah sinkron tidak punya baris perangkat',
        () async {
      final andi = await diDasbor(await siswaSeed(db, 'Andi'));
      expect(andi.sinkronPerangkat, isEmpty);
      expect(andi.nomorBabRemedial, isEmpty);
    });
  });
}
