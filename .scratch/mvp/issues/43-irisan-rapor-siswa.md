# 43 — Irisan: rapor siswa (tabel) untuk wali, guru, dan TBM

Status: ready-for-agent
Blocked by: 38, 36
Fase: F3+F4 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §8 `pelaporan.raporSiswa`, §9 Layar 2 (tab rapor); REQ-F10 (versi minimal), N02; AT-9

## Yang dibangun
**Server**
- `pelaporan.raporSiswa(idSiswa)` berisi level, status belajar, progres, daftar bab dengan Skor Bab dan status, dan riwayat asesmen dengan Nilai Total dan catatan.
- Akses:
  - guru: rombelnya;
  - wali: anaknya;
  - TBM: atribut minimal Siswa Binaan;
  - Perangkat Kelas: 403.
- Tanpa peringkat dan tanpa istilah medis.

**HP**
- Tab rapor khusus wali di Layar 2, berbentuk tabel sederhana.

## Kriteria penerimaan
- [ ] AT-9: wali meminta rapor anak lain → 403; Perangkat Kelas → 403.
- [ ] Rapor tidak memuat peringkat maupun perbandingan dengan siswa lain.

## Comments

- (dari tiket 40) Tambahkan uji Perangkat Kelas → 403 untuk endpoint di tiket ini (bagian AT-9); tiket 40 hanya mengujinya lewat `tinjauanSesi` dan `buatToken`.
