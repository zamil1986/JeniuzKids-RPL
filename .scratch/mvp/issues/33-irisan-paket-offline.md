# 33 — Irisan: profil perangkat dan unduh Paket Offline ke HP

Status: done (ba857ac)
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
- [x] AT-2: unduh paket saat `BELUM_ASESMEN_AWAL` → 422.
- [x] AT-3: wali meminta paket di atas level aktif → 403.
- [x] TBM tidak menerima profil Siti.
- [x] Setelah diunduh, paket dan audio bisa dibaca dalam mode Offline.

## Comments

- Bukti: `jeniuzkids_server/test/acceptance/at02_at03_paket_offline_test.dart` (tiga kriteria pertama); `apps/mobile/test/simpanan_paket_test.dart` dan `dasbor_pendamping_test.dart` (kriteria keempat, dengan server palsu). Unduhan dari server sungguhan ke HP Android belum dicoba.
- (gelombang-2) Keputusan koordinator K1: `ProfilAnakPerangkat.statusBab` memakai `StatusBabProfil`, hanya untuk bab di level aktif.
- (gelombang-2) Keputusan koordinator K2: berkas dikirim satu per satu lewat `materiPaket.audioSoal` dan `materiPaket.ilustrasiSoal` (`ByteData`).
- (gelombang-2) Keputusan koordinator K6: status antrean `DITOLAK` dan kolom `kode_tolak` sudah ada di drift versi 2. Pemakaiannya di tiket 37.
- Profil di HP terpisah per akun (`id_pendamping`), agar Relawan TBM tidak melihat profil milik wali di HP yang sama. `Sesi` kini memuat `idPengguna`; sesi lama tanpa field itu diminta masuk sekali lagi.
- Profil yang tidak lagi dikembalikan server dihapus. Bila masih punya Antrean Tertunda, profil disembunyikan (`dicabut_pada`) dan percobaannya menunggu dikirim oleh tiket 37.
- (gelombang-2) Perbaikan saat penggabungan (fa06acc): `audioSoal`/`ilustrasiSoal` menjawab 403, bukan 500, bila berkasnya hilang dari storage.
- (gelombang-2) Keputusan koordinator: `ukuran_paket_kb` tetap menghitung soal asesmen ulang (sama dengan validasi §5.13 di tiket 32 dan seed), jadi angka di HP adalah batas atas ukuran unduhan, bukan ukuran persisnya.
