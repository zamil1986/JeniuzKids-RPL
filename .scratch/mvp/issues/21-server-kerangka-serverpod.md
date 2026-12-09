# 21 — Kerangka Serverpod `jeniuzkids_server` dan `jeniuzkids_client`

Status: ready-for-agent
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
- [ ] `docker compose up -d` menyalakan Postgres dan server, dan endpoint kesehatan menjawab.
- [ ] `./periksa` lokal dan di CI menjalankan minimal satu test server terhadap DB sungguhan.
- [ ] Client hasil generate bisa diimpor oleh paket lain di workspace.
