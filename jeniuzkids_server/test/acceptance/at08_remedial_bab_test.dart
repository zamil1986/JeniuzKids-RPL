@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import '../integration/bantuan_asesmen_ulang.dart';
import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-8 (REQ-F08 remedial, PRD §5.7, §11; fixture level 2 bab, Level 2):
/// Bab 1 = 90, Bab 2 = 55 → Nilai Total 72,50. Hanya Bab 2 remedial, Bab 1
/// tuntas. Progres turun.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-8 remedial bab', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);

    test('Bab 1 = 90, Bab 2 = 55 → 72,50, hanya Bab 2 remedial, progres '
        'turun', () async {
      final db = sessionBuilder.build();
      final f = await FixturAsesmenUlang.buat(
        db,
        level: Level.level2,
        jumlahBab: 2,
      );
      // Sebelum asesmen: kedua bab tuntas di latihan (progres 100).
      for (final b in f.bab) {
        await StatusBabSiswa.db.insertRow(
          db,
          StatusBabSiswa(
            idSiswa: f.siswa.id!,
            idBab: b.id!,
            skorBab: 85,
            isTuntas: true,
            sumberTuntas: 'LATIHAN',
            diperbaruiPada: DateTime.utc(2026, 11, 30),
          ),
        );
      }
      f.siswa = await Siswa.db.updateRow(
        db,
        f.siswa.copyWith(persentaseProgres: 100),
      );
      final sesi = await f.sesiDikirim([90, 55]);
      final sebelum = DateTime.now().toUtc();

      final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
        await bantuan.sebagai(
          FixturAsesmenUlang.usernameGuru,
          FixturAsesmenUlang.sandiGuru,
        ),
        sesi.id!,
      );

      expect(hasil.nilaiTotal, 72.5);
      expect(hasil.keputusanAsesmen, 'TETAP_PADA_LEVEL_REMEDIAL');
      expect(hasil.idLevelAktifBaru, 'LEVEL_2');
      expect(hasil.statusBelajarBaru, 'REMEDIAL_BAB');
      expect(hasil.daftarBabRemedial, [f.bab[1].id]);
      expect(hasil.perluPendampinganKhusus, isFalse);

      final status = await f.statusBab();
      expect(status[1]!.isTuntas, isTrue);
      expect(status[1]!.sumberTuntas, 'ASESMEN');
      expect(status[1]!.skorAsesmenTerakhir, 90);
      expect(status[1]!.wajibUlangRemedial, isFalse);
      expect(status[2]!.isTuntas, isFalse);
      expect(status[2]!.wajibUlangRemedial, isTrue);
      expect(status[2]!.skorAsesmenTerakhir, 55);
      expect(status[2]!.skorBab, 85, reason: 'Skor Bab latihan tetap');
      expect(
        status[2]!.waktuRemedialDitetapkan!.isBefore(sebelum),
        isFalse,
        reason: 'penanda dipasang pada waktu pengesahan',
      );

      final siswa = await f.siswaTerbaru();
      expect(siswa.statusBelajar, 'REMEDIAL_BAB');
      expect(siswa.persentaseProgres, 50);
      expect(siswa.jumlahGagalAsesmenBeruntun, 1);
      expect(siswa.idLevelAktif, 'LEVEL_2');
      expect(
        (await SesiAsesmenUlang.db.findById(db, sesi.id!))!.statusSesi,
        'DISAHKAN',
      );
      final riwayat = await RiwayatAsesmen.db.findFirstRow(
        db,
        where: (r) => r.idSiswa.equals(siswa.id),
      );
      expect(riwayat!.idLevelHasil, 'LEVEL_2');
      expect(riwayat.keputusanAsesmen, 'TETAP_PADA_LEVEL_REMEDIAL');
      expect(riwayat.catatanPedagogisGuru, isNull);
    });
  });
}
