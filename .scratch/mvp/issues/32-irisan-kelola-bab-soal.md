# 32 — Irisan: Kelola Bab & Soal dengan validasi paket

Status: ready-for-agent
Blocked by: 24, 28, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.13, §8 `materiPaket.simpanBab/simpanSoal`; REQ-F03; AT-3

## Yang dibangun
**Server**
- `materiPaket.simpanBab` dan `simpanSoal`, khusus guru.
- Unggah audio dan ilustrasi lewat unggahan berkas Serverpod ke penyimpanan lokal di balik antarmuka storage.
- Server menghitung `ukuran_paket_kb` dan menolak paket yang tidak lolos validasi domain.

**Web**
- Daftar bab per level dan kompetensi.
- Form bab dan form soal (opsi A/B/C, kunci, jenis, audio).
- Pesan galat validasi yang ramah.

## Kriteria penerimaan
- [x] AT-3 (bagian validasi): bab Literasi dengan < 40% `PEMAHAMAN_ISI` ditolak; soal Level 1 tanpa audio ditolak; paket > 1.536 KB ditolak.
- [x] Wali memanggil → 403.

## Comments

- (gelombang-2) Keputusan koordinator (K3): `simpanBab(bab, soal)` atomik dengan semua soal; `simpanSoal` mengubah satu soal yang ada lalu memvalidasi ulang seluruh bab; berkas diunggah lebih dulu satu per satu; hapus bab tidak dibangun. (K4): kode galat pra-kerja dipakai, tanpa kode baru.
- (gelombang-2) Berkas diunggah sebagai `ByteData` lewat RPC ke `session.storage`, bukan `createUploadDescription`, karena URL-nya memakai `localhost`. Kunci storage = hash isi berkas.
- (gelombang-2) Tambahan yang dibutuhkan layar: `daftarBab`, `detailBab`, dan `berkasSoal` (dicatat di PRD §8). Istilah klinis juga ditolak di teks bab dan soal (§5.12: semua teks bebas guru).
- (gelombang-2) Keputusan baru: bab yang sudah dikerjakan siswa tidak bisa pindah level (PRD §5.13). Ambang lulus bab tidak bisa diubah di formulir; bab baru memakai 80.
- (gelombang-2) Belum ditangani: menambah bab ke sebuah level tidak langsung menghitung ulang progres siswa di level itu; angkanya baru berubah pada sinkronisasi berikutnya. PRD tidak mengaturnya.
- Uji: domain `materi_test.dart`; server `at03_validasi_materi_test.dart`, `kelola_bab_test.dart`; web `kelola_bab_test.dart` (layanan palsu). Memilih berkas dan memutar suara belum dicoba di peramban sungguhan.
