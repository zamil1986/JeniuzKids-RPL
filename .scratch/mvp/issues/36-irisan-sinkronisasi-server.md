# 36 — Irisan: `sinkronisasi.kirimLatihanBatch` di server

Status: ready-for-agent
Blocked by: 24, 15, 18
Fase: F3 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.8, §8.1; ADR-0003; REQ-F05, F06; AT-5, AT-6, AT-12, AT-13; MD-02, MD-04

## Yang dibangun
Untuk setiap item dalam batch, dijalankan dalam **satu transaksi**:
1. otorisasi dengan domain (tiket 18);
2. idempoten: `id_percobaan_lokal` yang sudah ada tidak disisipkan ulang, tetapi tetap di-ack;
3. INSERT `riwayat_latihan` beserta `id_perangkat`;
4. terapkan ke `status_bab_siswa` dan hitung ulang status belajar dan progres, semuanya dengan domain.

Respons berisi `ack_ids`, `ditolak[]`, `ringkasan_siswa[]`, dan `profil_dicabut[]` sesuai §8.1.

## Kriteria penerimaan
- [x] AT-5: UUID yang sama dikirim ulang → tidak ada duplikat; HP wali 80 + HP TBM 90 → Skor Bab 90 dan 2 baris riwayat; item yang tidak berhak ditolak per item tanpa menggagalkan batch.
- [x] AT-6: 8/10 → `BERLATIH`; Bab 9 tersinkron → `SIAP_ASESMEN_ULANG` (90,00) dalam respons yang sama.
- [x] AT-12 dan AT-13 lulus.

## Comments

- (gelombang-2) Keputusan koordinator K1: `ringkasan_siswa` memakai `StatusBabProfil` dan memuat level aktif. Status bab dikirim untuk semua level, bukan hanya level aktif.
- (gelombang-2) Keputusan koordinator: satu transaksi per item dengan baris siswa dikunci. Siswa/bab tak dikenal, skor di luar rentang, bab di atas level aktif, atau siswa belum asesmen awal ditolak per item. Bab level lama disimpan, tetapi status belajar dihitung hanya dari bab level aktif. UUID milik siswa lain tidak di-ack.
- Keputusan implementasi (dicatat di PRD §5.8 dan §8.1): kode per penolakan; kiriman ulang dari pendamping yang sama di-ack sebelum otorisasi; siswa di `profil_dicabut` tidak punya ringkasan.
- Bukti: `test/acceptance/at05_*`, `at06_*`, `at12_*`, `at13_*`, dan `test/integration/sinkronisasi_test.dart` (penolakan, respons hilang, batch serentak). Uji serentak sudah dicoba gagal tanpa kunci baris siswa (skor 90 tertimpa 60) dan tanpa `ignoreConflicts`.
