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
```
