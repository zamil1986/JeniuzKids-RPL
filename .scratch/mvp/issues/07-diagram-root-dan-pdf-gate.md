# 07 — Pindahkan diagram ke `diagram/` root dan PDF gate ke `docs/`

Status: done (48736fe)
Blocked by: 01
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
- Pindahkan `.puml`, `png/`, dan `schema_cerimut.sql` dari `Dokumen Proyek RPL/sumber-g1/diagram/` ke `diagram/g1/`, dan dari `sumber-g2/diagram/` ke `diagram/g2/`.
- Di setiap skrip G1/G2 yang menyentuh diagram (`bangun.sh`, `build.mjs`, `gen-dfd.mjs`, `gen-diagram.mjs`, `periksa.mjs`), lokasi diagram menjadi satu konstanta per skrip yang menunjuk ke folder root. Teks dokumen yang menyebut `diagram/` dibiarkan.
- Salin PDF gate kelompok (G1 v2, G2 v1, P05) ke `docs/`.

## Kriteria penerimaan
- [x] Folder `sumber-g1/diagram/` dan `sumber-g2/diagram/` sudah tidak ada.
- [x] `node periksa.mjs` di `sumber-g1` dan `sumber-g2` lulus dari lokasi baru (butuh Node dan `npm ci`).
- [x] Bila PlantUML tersedia, `bangun.sh` G1 dan G2 berjalan sampai selesai. Bila tidak tersedia, cukup cek bahwa pembangkit diagram (`gen-dfd.mjs`, `gen-diagram.mjs`) menulis ke `diagram/g1` dan `diagram/g2`.
- [x] Ketiga PDF ada di `docs/`, dan tidak ada PDF `*_catatan` di sana.

2026-12-09: Kriteria diverifikasi ulang. Folder `diagram/` lama tidak ada lagi, `periksa.mjs` G1 (16/16) dan G2 (0 temuan) lulus, seluruh konstanta `DIAGRAM` menunjuk `diagram/g1`/`diagram/g2`, dan ketiga PDF ada di `docs/`.
