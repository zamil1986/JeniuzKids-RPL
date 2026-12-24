# 05 — `docker compose` PostgreSQL 16 dan `.env.example`

Status: done (b55268e)
Blocked by: 01
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
- `docker compose` di root dengan satu layanan `postgres`: image PostgreSQL 16, volume bernama, healthcheck `pg_isready`, serta port dan kredensial dari `.env`.
- `.env.example` berisi nama database, pengguna, kata sandi contoh yang jelas bukan rahasia, port, dan `DEMO_MODE=false`.

## Kriteria penerimaan
- [x] `cp .env.example .env && docker compose up -d` menghasilkan layanan `postgres` berstatus `healthy`.
- [x] `.env` tidak ikut ter-stage git.
- [x] Tidak ada kredensial asli di berkas yang di-commit.

## Comments

**2026-12-09 (agen):** Berkas compose bernama `compose.yaml` (nama baku Docker Compose v2). Port host default **8090**, bukan 5432: di laptop pengembang 5432 sudah dipakai PostgreSQL lokal, dan 8090 adalah port database default template Serverpod, jadi F2 tidak perlu mengubah `config/development.yaml`. Variabel kredensial memakai `${VAR:?pesan}`, sehingga `docker compose` gagal dengan pesan jelas bila `.env` belum dibuat. Terverifikasi lokal: `cp .env.example .env && docker compose up -d` mencapai `healthy` dalam ±6 detik (PostgreSQL 16.16), dan `git add -A --dry-run` tidak memuat `.env`.
