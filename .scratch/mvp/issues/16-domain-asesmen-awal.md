# 16 — Domain: skor asesmen awal, rekomendasi level, dan override bercatatan

Status: ready-for-agent
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.2; REQ-F02; AT-2

## Yang dibangun
- `skor_awal = 0,4 × rata-rata 3 indikator Observasi Lisan + 0,6 × skor diagnostik`, lalu dibulatkan.
- Rekomendasi level: < 55 → Level 1; 55–79,99 → Level 2; ≥ 80 → Level 3.
- Validasi pengesahan: level yang dipilih berbeda dari rekomendasi tanpa catatan pedagogis → galat 422. Catatan juga melewati validator istilah klinis dari tiket 19, jadi fungsi ini memanggilnya.

## Kriteria penerimaan
- [x] 70/60/65 dan diagnostik 50 → 56,00 → Level 2.
- [x] Batas: 54,99 → Level 1; 55,00 → Level 2; 79,995 → Level 3 (setelah pembulatan).
- [x] Memilih Level 1 tanpa catatan → 422; dengan catatan → sah.

## Comments

- Override tanpa catatan memakai kode galat baru `ERR_CATATAN_PEDAGOGIS_WAJIB` (422), karena PRD hanya menyebut "→ 422" tanpa kode. Pesan bawaannya ditambahkan di `jeniuzkids_server/lib/src/galat.dart`.
- Catatan yang hanya berisi spasi dihitung kosong. Catatan yang diisi selalu diperiksa istilah klinisnya, juga saat level sama dengan rekomendasi.
- API di `packages/domain/lib/src/asesmen_awal.dart`: `hitungSkorAwal`, `rekomendasiLevel`, `periksaPengesahanAsesmenAwal`. `rekomendasiLevel` membulatkan skor 2 desimal half-up sebelum membandingkan ambang.
