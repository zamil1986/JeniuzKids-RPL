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
- [x] AT-9: wali meminta rapor anak lain → 403; Perangkat Kelas → 403.
- [x] Rapor tidak memuat peringkat maupun perbandingan dengan siswa lain.

## Comments

- (dari tiket 40) Tambahkan uji Perangkat Kelas → 403 untuk endpoint di tiket ini (bagian AT-9); tiket 40 hanya mengujinya lewat `tinjauanSesi` dan `buatToken`.
- (gelombang-2) Dibangun: `pelaporan.raporSiswa` di `jeniuzkids_server/lib/src/pelaporan/rapor.dart` dengan DTO `RaporSiswa`/`BabRapor`/`AsesmenRapor`; tab rapor wali `apps/mobile/lib/layar/dasbor/kartu_rapor.dart` (kartu di Layar 2, rapor diambil dari server saat wali mengetuk "Lihat rapor"; offline → pesan). Uji: `test/acceptance/at09_rapor_test.dart` (12 kasus: wali anak lain, Perangkat Kelas, kepsek, TBM non-binaan, guru rombel lain, id tak dikenal → 403; isi rapor; riwayat; TBM terbatas; kunci JSON tanpa peringkat) dan `apps/mobile/test/rapor_wali_test.dart`.
- (gelombang-2) Keputusan implementer: Kepala Sekolah tidak membuka rapor individu (403 `ERR_UNAUTHORIZED_ROLE`): §8 hanya menyebut guru, wali, TBM; baris "R (sekolah)" di §3 dipenuhi `dasborSekolah`.
- (gelombang-2) Keputusan implementer: TBM memakai DTO yang sama dengan `terbatas = true`: hanya bab belum tuntas, tanpa Skor Bab, tanpa riwayat asesmen (pola `SiswaBinaan`, §5.9). Akses TBM lewat `pastikanPendampingSiswa` (binaan dan `AKTIF`); wali dan guru juga untuk siswa Lulus/Pindah.
- (gelombang-2) Keputusan implementer: riwayat terbaru dulu; catatan kosong (mis. sesudah anonimisasi, K8) dikirim sebagai null. Bab hanya dari level aktif. Seed tidak punya `riwayat_asesmen`: HP menampilkan "Belum ada asesmen yang disahkan guru."
- (gelombang-2) Layar web untuk rapor guru tidak dibangun (tiket hanya meminta tab HP wali); endpoint sudah bisa dipanggil guru. `persetujuan_wali_test.dart` disesuaikan: ketukan digulir ke tengah karena Layar 2 kini lebih panjang.
