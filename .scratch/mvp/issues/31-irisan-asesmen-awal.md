# 31 — Irisan: asesmen awal dan pengesahan level (Layar 4 bagian awal)

Status: ready-for-agent
Blocked by: 30, 16, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.2, §8 `asesmen.sahkanAsesmenAwal`, §9 Layar 4; REQ-F02, D02, D04, D07; AT-2, AT-10 (istilah klinis)

## Yang dibangun
**Server**
- Endpoint untuk mengambil soal diagnostik, khusus guru.
- `asesmen.sahkanAsesmenAwal(idSiswa, observasi, jawaban diagnostik, level dipilih, catatan, waktu_mulai)`:
  - menghitung dengan domain;
  - menulis `riwayat_asesmen` (`PENETAPAN_LEVEL_AWAL`, guru penguji tercatat);
  - menyiapkan `status_bab_siswa` untuk semua bab di level itu;
  - mengubah status menjadi `BERLATIH`.
- Hanya Guru Kelas pengampu yang boleh mengesahkan.

**Web (Layar 4, asesmen awal; nyaman di HP guru)**
- 3 slider observasi lisan dan soal diagnostik.
- Rekomendasi level tampil langsung saat guru mengisi.
- Pilihan level, dengan catatan wajib bila berbeda dari rekomendasi.
- Validator istilah klinis langsung memblokir tombol Sahkan.

## Kriteria penerimaan
- [x] AT-2 (bagian pengesahan): 70/60/65 dan 50 → rekomendasi Level 2; sahkan → `BERLATIH`; memilih Level 1 tanpa catatan → 422.
- [x] Catatan berisi "Disleksia" → 422 `ERR_CLINICAL_TERM_FORBIDDEN`.
- [x] Wali atau kepala sekolah memanggil endpoint → 403.

## Comments

- (gelombang-2) Keputusan koordinator: K2, `asesmen.audioDiagnostik(idSoal)` mengirim rekaman soal diagnostik sebagai `ByteData`, hanya untuk Guru Kelas; soal lain, soal tanpa rekaman, atau berkas hilang -> 403.
- (gelombang-2) Keputusan koordinator: siswa harus `AKTIF` untuk asesmen awal dan `buatToken` (domain `periksaSiswaAktif`, 422 `ERR_PREREQUISITE_NOT_MET`). Status bab disiapkan lewat helper bersama `simpanStatusBab` dari tiket 36, lalu `hitungUlangSiswa`.
- Keputusan baru: `asesmen.soalDiagnostik()` mengirim kunci jawaban ke guru agar skor diagnostik dan rekomendasi tampil langsung; server tetap menilai ulang saat pengesahan. Dicatat di PRD §8.
- Keputusan baru: soal diagnostik yang tidak dijawab dinilai salah; jawaban untuk soal bukan diagnostik atau ganda -> 422. Level tanpa bab -> 422 `ERR_PREREQUISITE_NOT_MET`. `waktu_mulai` dari jam gawai guru dipotong ke waktu server bila lebih maju (MD-01).
- Observasi Lisan di domain (`observasi_lisan.dart`): tiga indikator dengan kode JSON §8.2; indikator kurang -> `ERR_OBSERVASI_WAJIB`, skor di luar 0-100 -> 422. Formulir web memakai pilihan berlangkah 5.
- Uji: domain `observasi_lisan_test.dart`; server `at02_pengesahan_asesmen_awal_test.dart` (AT-2, AT-10), `asesmen_awal_test.dart` (peran 403, bukan pengampu, tidak AKTIF, sudah disahkan, isian tidak sah, status bab); web `asesmen_awal_test.dart` (rekomendasi langsung, catatan wajib, istilah klinis memblokir Sahkan, 360x640). Memutar suara di peramban sungguhan belum dicoba.
