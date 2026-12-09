# 44 — Irisan: Dasbor Kepala Sekolah dan Anonimisasi (Layar 5)

Status: ready-for-agent
Blocked by: 28, 24, 11
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §2 (MD), §5.11, §8 `pelaporan.dasborSekolah`, `rombelPdp.anonimkanSiswa`, §9 Layar 5; REQ-D06, F10 (minimal); AT-15

## Yang dibangun
**Server**
- `dasborSekolah()`, khusus kepala sekolah, dalam bentuk tabel:
  - kepatuhan kuota per rombel;
  - persentase persetujuan wali;
  - sebaran level per rombel;
  - MD-02 (percobaan hilang: diturunkan dari ack) dan MD-04 (status dihitung dalam transaksi sinkron).
- `anonimkanSiswa(idSiswa, konfirmasiNama)`, khusus kepala sekolah:
  - siswa `AKTIF` → 422;
  - konfirmasi nama yang tidak cocok → 422;
  - nama diganti pseudonim `Siswa-XXXX`, NISN diganti pseudonim, tanggal lahir/PIN/wali dikosongkan, persetujuan dihapus;
  - riwayat skor tetap ada;
  - satu baris `jejak_perubahan` `ANONIMISASI` berisi kepala sekolah dan waktunya, dalam transaksi yang sama (ADR-0011).

**Web (Layar 5)**
- Tabel agregat dan panel Metrik Dampak.
- Panel siswa Lulus/Pindah dengan tombol Anonimkan (merah). Tombol ini meminta konfirmasi dengan mengetik nama siswa.
- Setiap siswa di panel itu menampilkan satu baris dari jejak terakhir, mis. "Ditandai Pindah oleh Ibu Siti Aminah, 3 Des 2026".

## Kriteria penerimaan
- [ ] AT-15: siswa `AKTIF` → 422; siswa `LULUS` → identitas menjadi pseudonim, PIN dan persetujuan terhapus, riwayat skor tetap terhitung di agregat.
- [ ] Anonimisasi mencatat satu jejak `ANONIMISASI`; sesudahnya `ubahStatusKeanggotaan` untuk siswa itu → 422.
- [ ] Guru memanggil `anonimkanSiswa` → 403.
- [ ] Dasbor tidak memuat peringkat siswa.
