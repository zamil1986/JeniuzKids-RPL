import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';

/// DDL versi 1 apa adanya dari `sqlite_master` (tiket 29).
const _skemaV1 = [
  'CREATE TABLE "profil_anak" ("id_siswa" TEXT NOT NULL, '
      '"nama_panggilan" TEXT NOT NULL, "nama_rombel" TEXT NOT NULL, '
      '"level_aktif" TEXT NULL, "status_belajar" TEXT NOT NULL, '
      '"pin_hash" TEXT NOT NULL, "pin_salt" TEXT NOT NULL, '
      '"izin_berbagi_tbm" INTEGER NOT NULL '
      'CHECK ("izin_berbagi_tbm" IN (0, 1)), "status_bab" TEXT NOT NULL, '
      '"last_synced_at" INTEGER NULL, PRIMARY KEY ("id_siswa"))',
  'CREATE TABLE "paket_level" ("id_level" TEXT NOT NULL, '
      '"isi" TEXT NOT NULL, "folder_berkas" TEXT NOT NULL, '
      '"ukuran_byte" INTEGER NOT NULL, "diunduh_pada" INTEGER NOT NULL, '
      'PRIMARY KEY ("id_level"))',
  'CREATE TABLE "antrean_latihan" ("id_percobaan_lokal" TEXT NOT NULL, '
      '"id_siswa" TEXT NOT NULL, "id_bab" TEXT NOT NULL, '
      '"id_pendamping" TEXT NOT NULL, "skor" REAL NOT NULL, '
      '"waktu_kerja_asli" INTEGER NOT NULL, '
      '"status" TEXT NOT NULL DEFAULT \'TERTUNDA\', '
      'PRIMARY KEY ("id_percobaan_lokal"))',
];

void main() {
  test('versi 1 → 2: Antrean Tertunda dan paket tetap ada, skema sesuai',
      () async {
    final db = JeniuzKidsOfflineDb(
      NativeDatabase.memory(
        setup: (mentah) {
          for (final ddl in _skemaV1) {
            mentah.execute(ddl);
          }
          mentah
            ..execute(
              "INSERT INTO profil_anak VALUES ('s1', 'Budi', 'Kelas I-A', "
              "'LEVEL_1', 'BERLATIH', 'ab', 'cd', 1, '[]', NULL)",
            )
            ..execute(
              "INSERT INTO paket_level VALUES ('LEVEL_1', '{}', 'f', 10, 0)",
            )
            ..execute(
              'INSERT INTO antrean_latihan (id_percobaan_lokal, id_siswa, '
              'id_bab, id_pendamping, skor, waktu_kerja_asli) '
              "VALUES ('u1', 's1', 'b9', 'p1', 90.0, 1760000000)",
            )
            ..execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(db.close);

    final antrean = await db.select(db.antreanLatihan).getSingle();
    expect(antrean.idPercobaanLokal, 'u1');
    expect(antrean.skor, 90);
    expect(antrean.status, StatusAntrean.tertunda);
    expect(antrean.kodeTolak, isNull);
    expect(await db.select(db.paketLevel).get(), hasLength(1));
    // Salinan server; diisi ulang saat profil diperbarui.
    expect(await db.select(db.profilAnak).get(), isEmpty);

    await db.validateDatabaseSchema();
  });
}
