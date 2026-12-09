# 06 — CI GitHub Actions

Status: ready-for-agent
Blocked by: 04, 05
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
Satu workflow yang berjalan saat `push` ke `main` dan saat `pull_request` ke `main`:
- **Job `periksa`:** checkout, siapkan Flutter stable dengan versi yang dikunci ke 3.47.x (sama dengan mesin tim), lalu jalankan `./periksa`. Tidak ada langkah analyze/test lain di YAML.
- **Job `basis-data`:** salin `.env.example` ke `.env`, jalankan `docker compose up -d`, lalu tunggu `postgres` berstatus `healthy` dengan batas waktu. Job gagal bila batas waktu terlewat.

CI belum membangun APK.

## Kriteria penerimaan
- [ ] Workflow valid (lolos `actionlint` bila tersedia).
- [ ] Nama job stabil (`periksa`, `basis-data`), karena keduanya akan dijadikan status wajib di proteksi branch (tiket 09).
- [ ] Hijau di CI setelah push pertama. Ini diverifikasi di tiket 09.
