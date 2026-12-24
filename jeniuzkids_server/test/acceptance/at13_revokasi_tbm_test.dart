@Tags(['integration'])
library;

import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:jeniuzkids_server/src/seed/seed_jlarem.dart';
import 'package:test/test.dart';

import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/bantuan_sinkron.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-13 (PRD §11, D14): izin dicabut pukul 10.00. Batch TBM dengan percobaan
/// 09.30 dan 10.30 → 09.30 diterima, 10.30 ditolak, `profil_dicabut` berisi
/// siswa itu.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-13 Revokasi TBM offline', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);

    test('09.30 diterima, 10.30 ditolak, profil dicabut', () async {
      final db = sessionBuilder.build();
      await pulihkanSeedJlarem(db, sekarang: DateTime.now().toUtc());
      final budi = await siswaSeed(db, 'Budi');
      final citra = await siswaSeed(db, 'Citra');
      final bab9 = await babSeed(db, 9);
      final bab10 = await babSeed(db, 10);
      final dicabut = DateTime.utc(2026, 11, 3, 10);
      await PersetujuanWali.db.updateWhere(
        db,
        columnValues: (p) => [
          p.izinBerbagiTbm(false),
          p.waktuIzinTbmDicabut(dicabut),
        ],
        where: (p) => p.idSiswa.equals(budi.id!),
      );
      final pukul0930 = percobaan(
        budi,
        bab9,
        90,
        waktu: DateTime.utc(2026, 11, 3, 9, 30),
      );
      final pukul1030 = percobaan(
        budi,
        bab10,
        90,
        waktu: DateTime.utc(2026, 11, 3, 10, 30),
      );
      final milikCitra = percobaan(citra, bab9, 90);

      final hasil = await endpoints.sinkronisasi.kirimLatihanBatch(
        await bantuan.relawan(),
        batch([pukul1030, pukul0930, milikCitra]),
      );

      expect(hasil.ackIds, [
        pukul0930.idPercobaanLokal,
        milikCitra.idPercobaanLokal,
      ]);
      expect(hasil.penolakan, [
        (pukul1030.idPercobaanLokal, 'ERR_TIDAK_BERHAK'),
      ]);
      expect(hasil.profilDicabut, [budi.id]);
      // Data Budi tidak lagi dikirim ke relawan, tetapi latihannya dihitung.
      expect([for (final r in hasil.ringkasanSiswa) r.idSiswa], [citra.id]);
      final tersimpan = await siswaSeed(db, 'Budi');
      expect(
        (tersimpan.persentaseProgres, tersimpan.statusBelajar),
        (90.0, 'SIAP_ASESMEN_ULANG'),
      );
    });
  });
}
