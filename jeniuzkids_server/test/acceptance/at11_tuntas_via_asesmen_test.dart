@Tags(['integration'])
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import '../integration/bantuan_asesmen_ulang.dart';
import '../integration/bantuan_auth.dart';
import '../integration/bantuan_seed.dart';
import '../integration/test_tools/serverpod_test_tools.dart';

/// AT-11 (D26, PRD §5.4, §5.7, §11): siswa 9/10 (Bab 10 belum pernah
/// dilatih) gagal asesmen, tetapi skor Bab 10 = 85 → Bab 10 tuntas dengan
/// sumber `ASESMEN`.
void main() {
  setUpAll(pasangLayananAuthUji);

  withServerpod('AT-11 bab tuntas via asesmen', (sessionBuilder, endpoints) {
    final bantuan = BantuanSeed(sessionBuilder, endpoints);

    test(
      'Bab 10 belum pernah dilatih, skor asesmen 85 → tuntas ASESMEN',
      () async {
        final db = sessionBuilder.build();
        final f = await FixturAsesmenUlang.buat(
          db,
          level: Level.level2,
          jumlahBab: 10,
        );
        // Bab 1–9 tuntas di latihan; Bab 10 tidak punya baris status sama
        // sekali.
        for (final b in f.bab.take(9)) {
          await StatusBabSiswa.db.insertRow(
            db,
            StatusBabSiswa(
              idSiswa: f.siswa.id!,
              idBab: b.id!,
              skorBab: 90,
              isTuntas: true,
              sumberTuntas: 'LATIHAN',
              diperbaruiPada: DateTime.utc(2026, 11, 30),
            ),
          );
        }
        final sesi = await f.sesiDikirim([...List.filled(9, 60.0), 85]);

        final hasil = await endpoints.asesmen.sahkanAsesmenUlang(
          await bantuan.sebagai(
            FixturAsesmenUlang.usernameGuru,
            FixturAsesmenUlang.sandiGuru,
          ),
          sesi.id!,
        );

        expect(hasil.keputusanAsesmen, 'TETAP_PADA_LEVEL_REMEDIAL');
        expect(hasil.nilaiTotal, 62.5);
        expect(hasil.daftarBabRemedial, [for (final b in f.bab.take(9)) b.id]);
        final bab10 = (await f.statusBab())[10]!;
        expect(bab10.isTuntas, isTrue);
        expect(bab10.sumberTuntas, 'ASESMEN');
        expect(bab10.skorBab, isNull, reason: 'belum pernah dilatih');
        expect(bab10.skorAsesmenTerakhir, 85);
        expect(bab10.wajibUlangRemedial, isFalse);
        final siswa = await f.siswaTerbaru();
        expect(siswa.statusBelajar, 'REMEDIAL_BAB');
        expect(siswa.persentaseProgres, 10);
      },
    );
  });
}
