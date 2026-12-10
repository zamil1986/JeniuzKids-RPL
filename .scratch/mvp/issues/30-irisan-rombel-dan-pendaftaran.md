# 30 — Irisan: rombel, pendaftaran siswa, kuota, dan status keanggotaan

Status: ready-for-agent
Blocked by: 24, 28, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §5.1, §5.11 (bagian guru), §8 `rombelPdp.*`, §9 Layar 3; REQ-F01, D01, D05; AT-1

## Yang dibangun
**Server**
- `rombelPdp.buatRombel`, `daftarkanSiswa`, `ubahStatusKeanggotaan`, dan `buatPerangkatKelas`, khusus guru pengampu rombelnya.
- Pendaftaran tanpa email atau no. HP siswa. Siswa baru `BELUM_ASESMEN_AWAL`, tanpa level, persetujuan `MENUNGGU`, dengan PIN Profil di-hash.
- Pendaftaran juga membuat atau menautkan akun wali.
- Kuota dicek dengan fungsi domain dan CHECK DB.
- `ubahStatusKeanggotaan` mendukung `AKTIF` ↔ `LULUS`/`PINDAH` selama belum dianonimkan, dengan kuota dicek saat kembali ke `AKTIF`. Setiap perubahan meng-INSERT satu baris `jejak_perubahan` dalam transaksi yang sama (ADR-0011).

**Web (Layar 3 dasar)**
- Header "26 / 28 siswa aktif".
- Daftar siswa dengan tab filter Semua | Belum Asesmen Awal | Level 1 | Level 2 | Level 3.
- Form Daftarkan Siswa.
- Ubah status menjadi Lulus/Pindah, dan kembalikan ke Aktif.
- Tombol Perangkat Kelas untuk membuat akun.

## Kriteria penerimaan
- [x] AT-1 lulus: tanpa email → `BELUM_ASESMEN_AWAL`; siswa aktif ke-29 → 422; siswa `LULUS` tidak dihitung kuota.
- [x] Kembali ke `AKTIF` saat rombel berisi 28 siswa aktif → 422.
- [x] Setiap perubahan status keanggotaan menambah tepat satu baris `jejak_perubahan` berisi guru dan waktu; bila perubahan gagal, tidak ada baris yang ditambah.
- [x] Guru rombel lain → 403.
- [x] Siswa Kelas III bisa berada di Level 1 (REQ-D01, dibuktikan dengan data seed).

## Comments

- (dari tiket 40) Tambahkan uji Perangkat Kelas → 403 untuk endpoint di tiket ini (bagian AT-9); tiket 40 hanya mengujinya lewat `tinjauanSesi` dan `buatToken`.
- (gelombang-2) Uji Perangkat Kelas → 403 ada di `rombel_pdp_test.dart` untuk semua method guru, bersama wali, TBM, dan kepala sekolah.
- (gelombang-2) Keputusan pengguna (K5): satu guru boleh mengampu beberapa rombel; CONTEXT.md diperbaiki dan web punya pemilih rombel. Guru mengetik sandi awal akun wali dan Perangkat Kelas; username milik wali ditautkan, milik peran lain → 422. `daftarRombel` dan `daftarSiswa` ditambahkan ke PRD §8.
- (gelombang-2) Keputusan koordinator (K4, K7, K10): memakai kode galat pra-kerja; `daftarSiswa` memuat sesi asesmen terakhir tanpa token; `unggahFormFisik` tidak dibangun.
- (gelombang-2) Tambahan kecil: formulir Buat Rombel di web, karena guru tanpa rombel tidak bisa memulai dan tidak ada tiket lain yang memuatnya. Siswa lulus/pindah tampil di bagian tersendiri di bawah siswa aktif.
- Uji: domain `pendaftaran_test.dart`; server `at01_pendaftaran_kuota_test.dart`, `rombel_pdp_test.dart` (termasuk dua pendaftaran serentak di kursi terakhir); web `dasbor_guru_test.dart`. Belum dicoba di peramban sungguhan terhadap server yang berjalan.
