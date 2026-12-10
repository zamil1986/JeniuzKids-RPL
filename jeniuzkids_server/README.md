# jeniuzkids_server

Server JeniuzKids: Serverpod 4 + PostgreSQL 16 (ADR-0008). Aturan bisnis tidak ditulis di sini; server memanggil fungsi murni dari `jeniuzkids_domain`. Klien hasil generate ada di `../jeniuzkids_client`.

## Menjalankan

Semua perintah dari root repo. Konfigurasi basis data selalu berasal dari `.env` root.

```sh
cp .env.example .env

# Postgres dan server di docker (server menerapkan migrasi saat menyala):
docker compose up -d --build --wait
curl http://localhost:8080/readyz        # 200 = server dan basis data sehat

# Atau server langsung di host (Postgres tetap dari docker):
docker compose up -d --wait postgres
. ./jeniuzkids_server/env-lokal.sh
(cd jeniuzkids_server && dart run bin/main.dart --apply-migrations)
```

## Seed demo

`bin/seed.dart` **mengosongkan seluruh data dan akun**, lalu mengisi ulang seed SD Negeri Jlarem 1 (PRD §10) dari `lib/src/seed/seed_jlarem.dart` dan konten di `konten/` (format: `konten/README.md`). Skema harus sudah dimigrasi.

```sh
. ./jeniuzkids_server/env-lokal.sh
(cd jeniuzkids_server && dart run bin/seed.dart)
(cd jeniuzkids_server && dart run tool/periksa_konten.dart)   # validasi konten saja
```

## Test

Test server berjalan terhadap PostgreSQL sungguhan dari `docker compose`. `withServerpod` membuat basis data sementara per grup test, jadi data pengembangan tidak tersentuh.

```sh
docker compose up -d --wait postgres
./periksa
```

## Mengubah model atau endpoint

Pasang CLI sekali (`dart pub global activate serverpod_cli 4.2.0`), lalu dari folder ini:

```sh
serverpod generate          # memperbarui jeniuzkids_client dan test_tools
serverpod create-migration  # setelah model bertabel berubah
dart run tool/sql_tangan.dart  # WAJIB setelah create-migration
```

Model ada di `lib/src/models/*.spy.yaml`. CHECK, constraint lintas kolom, partial unique index `uq_token_aktif`, dan tiga baris `level_pembelajaran` tidak bisa ditulis di model. Semuanya ada di `migrations/sql_tangan.sql` (ADR-0013). Basis data kosong dibangun dari `definition.sql` migrasi terbaru, dan `create-migration` menulis ulang berkas itu tanpa SQL tangan, jadi `tool/sql_tangan.dart` harus menyisipkannya lagi. `test/unit/sql_tangan_test.dart` gagal bila langkah ini terlewat. Bila SQL tangan berubah, tulis deltanya di `migration.sql` migrasi baru, lalu perbarui `sql_tangan.sql`.

Saat server menyala, Serverpod mencatat `WARNING: The database does not match the target database: - Missing Index "uq_token_aktif"`. Index itu ada di basis data. Serverpod hanya tidak mengenalnya karena tidak ada di model. Peringatan ini memang diharapkan.

Galat bisnis dilempar lewat `galatDari(KodeGalat)` atau `isiAtauLempar(hasilDomain)` di `lib/src/galat.dart`, yang menghasilkan `GalatJeniuzKids { kode, kategori, pesan }` (PRD §8).

## Akun dan peran

Login memakai `akun.login` dan token JWT dari modul `serverpod_auth_core` (ADR-0014). Akun dibuat dengan `buatAkun` (`lib/src/akun/akun.dart`); tidak ada endpoint pendaftaran umum. Endpoint yang butuh login menyatakan `requireLogin => true`, lalu memanggil `pastikanPeran(session, {Peran.guruKelas})` atau `identitasPengguna(session, {...})` dari `lib/src/akun/peran.dart`. Kunci JWT diisi dari `.env` (`JWT_HMAC_SHA512_KEY`, `JWT_REFRESH_TOKEN_PEPPER`).

