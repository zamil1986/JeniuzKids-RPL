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
- [ ] AT-5: UUID yang sama dikirim ulang → tidak ada duplikat; HP wali 80 + HP TBM 90 → Skor Bab 90 dan 2 baris riwayat; item yang tidak berhak ditolak per item tanpa menggagalkan batch.
- [ ] AT-6: 8/10 → `BERLATIH`; Bab 9 tersinkron → `SIAP_ASESMEN_ULANG` (90,00) dalam respons yang sama.
- [ ] AT-12 dan AT-13 lulus.
