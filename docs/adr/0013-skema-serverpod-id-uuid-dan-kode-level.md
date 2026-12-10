# Skema Serverpod: id UUID di setiap tabel, kode level dijaga CHECK, SQL tangan di satu berkas

Status: diterima (2026-12-09). Melengkapi PRD §7 dan [ADR-0008](0008-flutter-serverpod-semua-dart.md).

PRD §7 menulis DDL target dalam SQL biasa. Serverpod 4 membangun tabel dari model `.spy.yaml` dan punya batasan yang membuat DDL itu tidak bisa ditiru persis:

- Primary key selalu kolom `id` (`int` atau `UuidValue`), dan namanya tidak bisa diganti. Primary key gabungan tidak didukung.
- Tipe kolom terbatas: `text`, `bigint`, `double precision`, `timestamp without time zone`, `json`. Tidak ada `VARCHAR(n)`, `SMALLINT`, `NUMERIC(5,2)`, `TIMESTAMPTZ`, `JSONB`.
- CHECK dan index dengan `WHERE` tidak bisa ditulis di model.
- Basis data kosong dibangun dari `definition.sql` milik migrasi **terbaru**, bukan dari rantai `migration.sql`. `serverpod create-migration` menulis ulang `definition.sql` itu.
- Saat server menyala, Serverpod membandingkan index dan foreign key di basis data dengan model, lalu mencatat peringatan untuk yang tidak dikenalnya. CHECK tidak ikut dibandingkan.

## Keputusan

- **Setiap tabel memakai `id UUID`** (`UuidValue`, `defaultPersist=random`). `id_pengguna`, `id_rombel`, dan seterusnya di PRD menjadi kolom `id`. Kolom lain memakai nama snake_case PRD lewat `column=`, sehingga SQL tangan dan PRD tetap terbaca sama.
- **`status_bab_siswa`** memakai `id` plus unique index `(id_siswa, id_bab)` sebagai ganti PK gabungan.
- **Kode level tidak memakai FK.** `level_pembelajaran` tetap ada dengan `id` UUID dan kolom `id_level` unik berisi `'LEVEL_1'`–`'LEVEL_3'`, diisi tiga baris tetap. Kolom yang merujuk level (`siswa.id_level_aktif`, `materi_bab.id_level`, `sesi_asesmen_ulang.id_level_diuji`, tiga kolom level di `riwayat_asesmen`) menyimpan kode yang sama dengan `Level.kode` di `packages/domain`, dijaga dengan CHECK `IN ('LEVEL_1','LEVEL_2','LEVEL_3')`. Karena isi `level_pembelajaran` juga dikunci CHECK, hasilnya setara dengan FK, tanpa peringatan Serverpod dan tanpa menerjemahkan UUID level di setiap klien.
- **Panjang `VARCHAR(n)` tidak dijaga basis data.** Panjang teks divalidasi di `packages/domain` dan endpoint. Skor tersimpan sebagai `double precision` yang sudah dibulatkan 2 desimal oleh domain sebelum disimpan.
- **SQL tangan punya satu sumber: `jeniuzkids_server/migrations/sql_tangan.sql`.** `dart run tool/sql_tangan.dart` menyisipkannya ke `definition.sql` migrasi terbaru (dan, dengan `--migration`, ke `migration.sql` migrasi yang memperkenalkannya). `test/unit/sql_tangan_test.dart` gagal bila `definition.sql` terbaru tidak memuat blok itu. Perubahan SQL tangan berikutnya ditulis sebagai delta di `migration.sql` migrasi baru, lalu `sql_tangan.sql` diperbarui.
- **`chk_jenis` diperketat:** asesmen awal wajib mengisi `id_level_hasil`. `chk_override_bercatatan` memakai `IS NOT DISTINCT FROM`, sehingga `NULL` tidak lolos diam-diam.

## Consequences

- `uq_token_aktif` adalah satu-satunya objek yang tidak dikenal Serverpod. Setiap server menyala, Serverpod mencatat `Missing Index "uq_token_aktif"`. Index itu ada di basis data, tetapi tidak ada di model. Peringatan ini memang diharapkan.
- `riwayat_latihan` dan `jejak_perubahan` tetap hanya INSERT karena aturan kode aplikasi (ADR-0002, ADR-0011), bukan karena trigger. Trigger penolak akan ikut menghalangi `ON DELETE CASCADE` dan reset Mode Demo.
- Waktu tersimpan sebagai UTC tanpa zona (`timestamp without time zone`), sesuai konvensi Serverpod.

## Considered Options

- **FK ke `level_pembelajaran.id` (UUID):** ditolak. Setiap klien harus memetakan UUID ke `Level`, dan kode `LEVEL_1` di PRD dan API hilang.
- **FK tangan ke `level_pembelajaran(id_level)`:** ditolak. Enam FK yang tidak dikenal Serverpod menghasilkan peringatan di setiap start.
- **Enum Serverpod untuk kode-kode status:** ditolak. Enum `byName` menyimpan nama Dart (`level1`), bukan kode PRD (`LEVEL_1`) yang juga dipakai `packages/domain` dan drift.
