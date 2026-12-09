# 24 — Seed SD Negeri Jlarem 1 yang bisa dipulihkan

Status: ready-for-agent
Blocked by: 23, 25, 15, 20
Fase: F2 Server inti · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §10; roadmap F2 (≥ 20 baris entitas utama)

## Yang dibangun
- Perintah seed idempoten yang mengosongkan data lalu mengisi ulang:
  - 5 akun demo dengan sandi PRD §10;
  - rombel Kelas I-A (27 siswa aktif) dan Kelas III-A (26 siswa aktif, ditambah 1 siswa `LULUS` dengan satu `jejak_perubahan` `LULUS` oleh Ibu Siti Aminah);
  - persetujuan wali;
  - akun Perangkat Kelas III-A;
  - konten dari tiket 25 (Level 1) dan 27 (Level 2/3, bila sudah ada).
- State siswa demo dibangun **lewat fungsi domain**, bukan diisi angka langsung:
  - Andi: belum asesmen awal;
  - Budi: Level 1, 8/10 tuntas;
  - Siti: Level 2, izin TBM mati;
  - Citra: Remedial Bab 4, gagal beruntun 3, Perlu Pendampingan Khusus.
- PIN di-hash memakai fungsi dari tiket 20.
- Semua nama dan data fiktif, dan konten AI tetap bertanda `draf: true`.
- Seed dipanggil dari satu fungsi yang nanti dipakai juga oleh `demo.resetDataDemo` (tiket 45).

## Kriteria penerimaan
- [x] Kelima akun demo bisa login.
- [x] Dijalankan dua kali berturut-turut, hasilnya sama.
- [x] Budi: progres 80,00 dan `BERLATIH`. Citra: `REMEDIAL_BAB` dengan pendampingan aktif. Siti bukan Siswa Binaan.
