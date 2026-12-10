# 19 — Domain: validasi istilah klinis, materi, kuota, dan kata sandi

Status: done (c1a5f48)
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: ADR-0011; PRD §5.1, §5.11, §5.12, §5.13, §5.14; REQ-F01, F03, D05, D07, N02; AT-1, AT-3, AT-10

## Yang dibangun
- Istilah klinis: substring tanpa membedakan huruf besar/kecil dari daftar blokir §5.12 → `ERR_CLINICAL_TERM_FORBIDDEN`. Hasilnya juga menyebut istilah yang ditemukan, agar UI bisa memblokir tombol pengesahan secara langsung.
- Materi:
  - bab Literasi minimal 40% soal latihannya `PEMAHAMAN_ISI`;
  - soal Level 1 wajib punya audio ≤ 50 KB;
  - gambar ≤ 30 KB;
  - ukuran paket bab (JSON + gambar + audio) ≤ 1.536 KB. Fungsi menerima ukuran byte setiap bagian, bukan berkasnya;
  - setiap bab punya 10 soal latihan dan 2–3 soal asesmen ulang.
- Kuota rombel: siswa `AKTIF` ke-29 → 422; siswa yang tidak aktif tidak dihitung.
- Perubahan status keanggotaan (ADR-0011):
  - kembali ke `AKTIF` memakai aturan kuota yang sama;
  - siswa yang sudah dianonimkan → 422;
  - peran pelaku: `ANONIMISASI` hanya Kepala Sekolah, jenis lain hanya Guru Kelas.
- Kata sandi minimal 8 karakter.

## Kriteria penerimaan
- [x] "Anak ini mungkin DISLEKSIA" → ditolak.
- [x] Bab Literasi dengan 3/10 `PEMAHAMAN_ISI` ditolak, 4/10 lolos.
- [x] 1.537 KB ditolak, 1.536 KB lolos.
- [x] 28 aktif + 1 lulus → pendaftaran ke-29 aktif ditolak, sedangkan 27 aktif + 5 lulus → lolos.
- [x] 28 aktif → mengembalikan siswa `PINDAH` ke `AKTIF` ditolak; 27 aktif → lolos.
- [x] Mengubah status keanggotaan siswa yang sudah dianonimkan → ditolak.

## Comments

- Kode galat baru (semua 422): `ERR_PEMAHAMAN_ISI_KURANG`, `ERR_JUMLAH_SOAL_TIDAK_SAH`, `ERR_AUDIO_WAJIB`, `ERR_BERKAS_TERLALU_BESAR`, `ERR_PAKET_TERLALU_BESAR`, `ERR_KUOTA_ROMBEL_PENUH`, `ERR_SISWA_DIANONIMKAN`, `ERR_KATA_SANDI_TERLALU_PENDEK`. Pesan ramahnya ada di `jeniuzkids_server/lib/src/galat.dart`.
- 1 KB = 1.024 byte. Tipe baru: `JenisKompetensiSoal`, `JenisPerubahan`.
- `periksaUbahStatusKeanggotaan` juga menolak anonimisasi siswa `AKTIF` (`ERR_PREREQUISITE_NOT_MET`, AT-15).
