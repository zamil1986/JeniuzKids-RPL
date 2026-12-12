# 42 — Irisan: pengesahan asesmen ulang (Layar 4 bagian ulang)

Status: ready-for-agent
Blocked by: 40, 17, 31
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.6 butir 4–6, §5.7, §8.2; REQ-F08, D04, D07; AT-7, AT-8, AT-10, AT-11

## Yang dibangun
**Server**
- `asesmen.sahkanAsesmenUlang(idSesi, observasi?, catatan?)`:
  - prasyarat: sesi `DIKIRIM` dan siswa `SIAP_ASESMEN_ULANG`; selain itu `ERR_PREREQUISITE_NOT_MET`;
  - evaluasi dengan domain (tiket 17);
  - dalam satu transaksi: tulis `riwayat_asesmen`, perbarui `status_bab_siswa` dan `siswa`, lalu ubah sesi menjadi `DISAHKAN`;
  - kalau naik level, siapkan status bab untuk level baru;
  - respons sesuai §8.2.

**Web (Layar 4, asesmen ulang)**
- Tombol Buat Token dari Layar 3 membuka layar ini.
- Token tampil besar beserta hitung mundur 60 menit, dan status sesi Menunggu → Dikerjakan → Dikirim diperbarui lewat polling.
- Observasi lisan (khusus Level 1), rincian skor per bab, dan Nilai Total.
- Catatan pedagogis dengan validator klinis langsung.
- Tombol pengesahan yang sesuai hasil.

## Kriteria penerimaan
- [x] AT-7: 85,00 → Level 1 ke Level 2, progres 0, gagal beruntun 0; lulus di Level 3 → `LULUS_FASE`.
- [x] AT-8: Bab 1 = 90 dan Bab 2 = 55 → 72,50, hanya Bab 2 remedial, progres turun.
- [x] AT-10: catatan "Disleksia" → 422; gagal ke-3 berturut → Perlu Pendampingan Khusus.
- [x] AT-11: Bab 10 belum pernah dilatih dengan skor 85 → tuntas (sumber `ASESMEN`).
- [x] Level 1 tanpa observasi → `ERR_OBSERVASI_WAJIB`.

## Comments
- (gelombang-2) Keputusan koordinator: siswa harus `AKTIF` (domain `periksaSiswaAktif`, 422). K7: tombol di Dasbor Guru membaca `sesiAsesmenTerakhir`; sesi `DIKERJAKAN`/`DIKIRIM` → "Tinjau Asesmen Ulang" (tanpa token), selain itu siswa Siap Asesmen Ulang → "Buat Token". Token yang hilang setelah muat ulang tidak ditampilkan lagi; guru membuat token baru.
- Domain: transisi `sahkanSesiAsesmen` (`DIKIRIM` → `DISAHKAN`, selain itu 422) dan konstanta `jedaPeriksaSesi` (5 dtk, polling Layar 4; bukan aturan bisnis, ditaruh di domain karena `nilai_visual_test` melarang angka di `lib/`).
- Server: `lib/src/asesmen/pengesahan_ulang.dart`, satu transaksi dengan baris siswa lalu sesi dikunci `FOR UPDATE`. Skor per bab dihitung dengan `skorSesiPerBab` yang juga dipakai `tinjauanSesi`; `_soalAsesmenUlang` di `sesi_asesmen.dart` menjadi publik. Gagal: `status_bab_siswa` hasil domain (upsert, tahan baris yang belum ada); naik level: status awal semua bab level baru; lulus: status bab level lama tidak diubah.
- Keputusan baru: `riwayat_asesmen.id_level_hasil` NULL bila `LULUS_FASE` (komentar DDL PRD §7); `skor_observasi_lisan` hanya disimpan untuk Level 1; observasi yang dikirim untuk Level 2/3 diabaikan. Level siswa yang berbeda dari `id_level_diuji` sesi, atau bab level itu tanpa soal asesmen ulang → 422. Istilah klinis diperiksa sebelum transaksi. PRD §8.2 diperbarui (sudah `DISAHKAN`, tidak `AKTIF`).
- Web: `lib/src/asesmen/layanan_asesmen_ulang.dart`, `lib/src/layar/asesmen/asesmen_ulang.dart`, satu baris di `slot_dasbor_guru.dart`. Hitung mundur per menit (dibulatkan ke atas); polling berhenti saat sesi tidak lagi Menunggu/Dikerjakan; Nilai Total dan perkiraan keputusan memakai `hitungNilaiTotal`, ambang 80 dari domain; server tetap memutuskan.
- Uji: domain `sesi_asesmen_test.dart`; server `test/acceptance/at07_naik_level_test.dart`, `at08_remedial_bab_test.dart`, `at10_klinis_pendampingan_test.dart`, `at11_tuntas_via_asesmen_test.dart`, `test/integration/pengesahan_ulang_test.dart` (ERR_OBSERVASI_WAJIB, contoh 76,83, §13 no. 7, prasyarat, 403, alur lengkap seed token → Perangkat Kelas → sahkan); fixture tanpa seed `bantuan_asesmen_ulang.dart`. Web `asesmen_ulang_test.dart` (token dan hitung mundur, polling, rincian, observasi Level 1, istilah klinis, muat ulang, kedaluwarsa, 360x640).
