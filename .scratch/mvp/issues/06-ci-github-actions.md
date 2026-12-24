# 06 — CI GitHub Actions

Status: done (294c60a)
Blocked by: 04, 05
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
Satu workflow yang berjalan saat `push` ke `main` dan saat `pull_request` ke `main`:
- **Job `periksa`:** checkout, siapkan Flutter stable dengan versi yang dikunci ke 3.47.x (sama dengan mesin tim), lalu jalankan `./periksa`. Tidak ada langkah analyze/test lain di YAML.
- **Job `basis-data`:** salin `.env.example` ke `.env`, jalankan `docker compose up -d`, lalu tunggu `postgres` berstatus `healthy` dengan batas waktu. Job gagal bila batas waktu terlewat.

CI belum membangun APK.

## Kriteria penerimaan
- [x] Workflow valid (lolos `actionlint` bila tersedia).
- [x] Nama job stabil (`periksa`, `basis-data`), karena keduanya akan dijadikan status wajib di proteksi branch (tiket 09).
- [ ] Hijau di CI setelah push pertama. Ini diverifikasi di tiket 09.

## Comments

**2026-12-09 (agen):** Workflow ada di `.github/workflows/ci.yaml`. `actionlint` 1.7.12 (lewat Docker) lolos tanpa galat. Penantian healthy memakai `docker compose up -d --wait --wait-timeout 120 postgres`: hanya `postgres` yang ditunggu, agar layanan F2/F5 nanti tidak ikut menentukan job ini. Disimulasikan lokal di proyek compose terpisah: healthy dalam ±6 detik, dan dengan `--wait-timeout 1` perintah keluar dengan kode 1 ("application not healthy after 1s"). `./periksa` hijau lokal. `cancel-in-progress` hanya berlaku untuk PR, jadi setiap commit di `main` tetap diperiksa. Kriteria "hijau di CI setelah push pertama" belum dicentang karena diverifikasi di tiket 09.
