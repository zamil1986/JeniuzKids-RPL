# 21 — Kerangka Serverpod `jeniuzkids_server` dan `jeniuzkids_client`

Status: done (16e5350)
Blocked by: 04, 05
Fase: F2 Server inti · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: ADR-0008; PRD §4

## Yang dibangun
- Buat proyek Serverpod (`jeniuzkids_server` dan `jeniuzkids_client`) dan daftarkan keduanya ke pub workspace.
- Server membaca konfigurasi database dari `.env`.
- Layanan Serverpod ditambahkan ke `docker compose` di samping Postgres.
- Server bergantung pada `jeniuzkids_domain`.
- `./periksa` ikut menjalankan analyze dan test server. Test server butuh Postgres dari compose, dan CI menyalakannya lebih dulu.

## Kriteria penerimaan
- [x] `docker compose up -d` menyalakan Postgres dan server, dan endpoint kesehatan menjawab.
- [x] `./periksa` lokal dan di CI menjalankan minimal satu test server terhadap DB sungguhan.
- [x] Client hasil generate bisa diimpor oleh paket lain di workspace.

## Comments

- Kesehatan server memakai probe bawaan Serverpod `/readyz` (200 bila basis data sehat), bukan endpoint buatan sendiri.
- Test server memakai basis data sementara per grup (`withServerpod`), dibuat di Postgres compose, sehingga tidak perlu basis data test terpisah.
- Catatan lanjutan: `config/production.yaml` masih `publicHost: localhost`; perlu disesuaikan bila server mulai membuat URL untuk HP (ADR-0012). CI belum membangun image `server`.
