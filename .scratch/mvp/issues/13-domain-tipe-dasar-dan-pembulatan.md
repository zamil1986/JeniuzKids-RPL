# 13 — Domain: tipe dasar dan pembulatan 2 desimal half-up

Status: ready-for-agent
Blocked by: 02, 04
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5 (kalimat pembuka), §7 (nilai enum); AT-16

## Yang dibangun
Tipe dasar yang dipakai semua aturan dan diekspor lewat barrel `jeniuzkids_domain`:
- enum `Level` (1/2/3, dengan urutan dan pemetaan ke Jenjang BSKAP), `Kompetensi`, `StatusBelajar`, `SumberTuntas`, `StatusKeanggotaan`, `StatusPersetujuan`, dan `Peran` (lima peran);
- daftar kode galat `ERR_*` beserta kategorinya (403/422/429) sebagai nilai domain. Server nanti memetakannya ke `GalatJeniuzKids`;
- fungsi pembulatan 2 desimal half-up yang dipakai sebelum setiap ambang dibandingkan.

Nama mengikuti `CONTEXT.md`. Tidak ada `DateTime.now()`, I/O, Flutter, atau Serverpod.

## Kriteria penerimaan
- [ ] Test tabel: 79,995 → 80,00; 79,994 → 79,99; 72,5 → 72,50; 76,8333 → 76,83.
- [ ] `./periksa` hijau, dan test domain ikut dijalankan.
