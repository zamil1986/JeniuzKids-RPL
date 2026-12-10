# 17 — Domain: Nilai Total asesmen ulang, keputusan, Remedial Bab, dan pendampingan

Status: ready-for-agent
Blocked by: 15, 16
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.6 butir 5–6, §5.7; REQ-F08, REQ-D07; AT-7, AT-8, AT-10, AT-11

## Yang dibangun
Fungsi murni "evaluasi asesmen ulang". Input:
- level yang diuji;
- skor per bab (dari jawaban dan kunci; sediakan juga fungsi skor per bab dari daftar jawaban);
- Observasi Lisan, yang wajib untuk Level 1 (`ERR_OBSERVASI_WAJIB`);
- status bab siswa saat ini, gagal beruntun, dan waktu pengesahan.

Output:
- Nilai Total: Level 2/3 memakai rata-rata per bab; Level 1 memakai 0,4 × rata-rata observasi + 0,6 × rata-rata bab;
- keputusan: `NAIK_LEVEL`, `LULUS_FASE`, atau `TETAP_PADA_LEVEL_REMEDIAL`;
- status bab baru. Saat gagal: bab < 80 mendapat remedial bertanggal waktu pengesahan, dan bab ≥ 80 menjadi tuntas dengan sumber ASESMEN;
- status belajar dan level baru;
- gagal beruntun: +1 saat gagal, reset 0 saat lulus;
- Perlu Pendampingan Khusus: hidup bila gagal beruntun ≥ 3, mati saat lulus.

## Kriteria penerimaan
- [x] Level 2: 90 & 55 → 72,50, hanya Bab 2 remedial, Bab 1 tuntas, progres turun.
- [x] Level 1: observasi 85/80/85 dengan bab 90 & 55 → 76,83 → gagal.
- [x] 85,00 di Level 1 → Level 2, progres 0, gagal beruntun 0. Lulus di Level 3 → `LULUS_FASE`.
- [x] Gagal ke-3 berturut → pendampingan hidup, dan teksnya "Perlu Pendampingan Khusus Guru & Orang Tua".
- [x] 9/10 (Bab 10 tidak pernah dilatih), gagal, skor Bab 10 = 85 → Bab 10 tuntas dengan sumber ASESMEN.
- [x] Level 1 tanpa observasi → `ERR_OBSERVASI_WAJIB`.

## Comments

- (dari review tiket 15) `asesmenUlangGagal` di `packages/domain` selalu memberi `REMEDIAL_BAB`, sesuai diagram PRD §5.5. Di Level 1, siswa bisa gagal karena Observasi Lisan walaupun semua bab ≥ 80. Akibatnya tidak ada bab remedial, tetapi status tetap `REMEDIAL_BAB` sampai status bab berubah. Putuskan di tiket ini: panggil `hitungUlangStatusBelajar` sesudah remedial diterapkan, atau catat sebagai asumsi di PRD §13.
- (dari tiket 24) Seed butuh status Citra sesudah asesmen ulang gagal, jadi `terapkanSkorAsesmenUlangGagal` (per bab: < 80 remedial, ≥ 80 tuntas sumber ASESMEN) dan `perluPendampinganKhusus` sudah ada di `packages/domain/lib/src/asesmen_ulang.dart`. Pakai keduanya di fungsi evaluasi asesmen ulang tiket ini.
- (keputusan tiket 17) Dipilih opsi pertama: `evaluasiAsesmenUlang` menerapkan `terapkanSkorAsesmenUlangGagal` ke setiap bab, lalu memanggil `hitungUlangStatusBelajar`. Gagal di Level 1 karena Observasi Lisan dengan semua bab ≥ 80 menghasilkan semua bab tuntas (sumber ASESMEN), tanpa bab remedial, sehingga status tetap `SIAP_ASESMEN_ULANG` dan gagal beruntun tetap +1. Alasannya, `REMEDIAL_BAB` tanpa bab remedial adalah jalan buntu karena tidak ada penanda yang bisa dihapus lewat latihan. Dicatat sebagai asumsi PRD §13 no. 7, dan diagram §5.5 diberi catatan. `asesmenUlangGagal` dibiarkan apa adanya dan hanya dipakai sebagai pemeriksa prasyarat. Teks penanda tersedia sebagai `teksPerluPendampinganKhusus` di domain.
