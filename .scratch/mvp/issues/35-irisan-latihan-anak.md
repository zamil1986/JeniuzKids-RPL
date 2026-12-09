# 35 — Irisan: Latihan Anak offline (Layar 1)

Status: ready-for-agent
Blocked by: 34, 15
Fase: F4 · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura
Rujukan: PRD §5.3, §9 Layar 1; REQ-F04, N01, N03; AT-4

## Yang dibangun
- Sapaan, lencana level dan jenjang, indikator Online/Offline, dan tombol Ganti Teman.
- Bar progres perkiraan dari domain (tiket 15), misalnya "8 dari 10 bab tuntas — 1 bab lagi menuju Siap Asesmen Ulang".
- Peta bab bebas urutan dengan status warna + ikon + label: Tuntas, Wajib Ulang, dan Siap Dikerjakan. Bab belum tuntas dengan nomor terendah disorot dan diberi tombol "Mulai".
- Area soal:
  - tombol "Dengarkan" memutar audio dari paket lokal;
  - teks bacaan;
  - kartu jawaban A/B/C.
- Setelah selesai: tampil bintang dan skor. Percobaan masuk `antrean_latihan` dengan UUID v4, `waktu_kerja_asli` dari jam HP, id pendamping, dan status `TERTUNDA`.
- Pengulangan tanpa batas.
- ≤ 3 ketukan dari pilih profil sampai audio soal berbunyi.

## Kriteria penerimaan
- [ ] AT-4: test domain dan test drift membuktikan bahwa latihan offline menghasilkan UUID v4 dan `waktu_kerja_asli` di antrean tertunda.
- [ ] Progres perkiraan berubah setelah percobaan tuntas, tanpa jaringan.
- [ ] Tidak ada animasi berkedip, dan target sentuh ≥ 64 dp.
