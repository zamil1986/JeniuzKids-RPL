# 33 — Irisan: profil perangkat dan unduh Paket Offline ke HP

Status: ready-for-agent
Blocked by: 29, 24, 26
Fase: F3+F4 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §4.1, §5.2 (blokir), §5.3 (403), §8 `materiPaket.profilAnakPerangkat/paketOffline`, §9 Layar 2 (kartu paket); REQ-F04, D02, D03, N01; AT-2 (unduh), AT-3 (403)

## Yang dibangun
**Server**
- `profilAnakPerangkat()`: profil yang berhak untuk wali (anaknya) atau TBM (Siswa Binaan saja), lengkap dengan `pin_hash`, `pin_salt`, status bab, dan status belajar.
- `paketOffline(idLevel, idSiswa)`: bab, soal latihan tanpa kunci asesmen ulang, dan berkas audio/ilustrasi.
  - Siswa `BELUM_ASESMEN_AWAL` → 422.
  - Level di atas level aktif → 403.
  - Siswa yang tidak berhak → 403.

**HP**
- Simpan profil dan paket ke drift serta berkas lokal. Satu paket dipakai bersama oleh semua profil di level yang sama.
- Kartu paket di Layar 2 menampilkan ukuran dan status unduh.

## Kriteria penerimaan
- [ ] AT-2: unduh paket saat `BELUM_ASESMEN_AWAL` → 422.
- [ ] AT-3: wali meminta paket di atas level aktif → 403.
- [ ] TBM tidak menerima profil Siti.
- [ ] Setelah diunduh, paket dan audio bisa dibaca dalam mode Offline.
