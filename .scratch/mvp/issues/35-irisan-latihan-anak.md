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
- [x] AT-4: test domain dan test drift membuktikan bahwa latihan offline menghasilkan UUID v4 dan `waktu_kerja_asli` di antrean tertunda.
- [x] Progres perkiraan berubah setelah percobaan tuntas, tanpa jaringan.
- [x] Tidak ada animasi berkedip, dan target sentuh ≥ 64 dp.

## Comments
- (gelombang-2) Bukti: domain `packages/domain/test/latihan_test.dart` (`nilaiPercobaanLatihan`, `isUuidV4`, `petaBab`, `jumlahBintang`); drift `apps/mobile/test/simpanan_latihan_test.dart`; widget `apps/mobile/test/latihan_anak_test.dart` (alur offline lewat Layar 0, antrean TERTUNDA, progres naik tanpa jaringan, ulangi, audio, target 64 dp, tanpa animasi berulang).
- (gelombang-2) Domain baru di `src/latihan.dart`: `nilaiPercobaanLatihan` (UUID v4 dan jam UTC dioper pemanggil; soal tak dijawab = salah), `petaBab` (urut nomor, Bab Disarankan, "N bab lagi menuju Siap Asesmen Ulang"), `jumlahBintang`. `statusBabPerkiraan` dipisah dari `progresPerkiraan` (perilaku sama).
- (gelombang-2) Keputusan implementer: bintang 3 bila tuntas, 2 bila skor ≥ 50, selain itu 1 (tanda usaha); dicatat di CONTEXT.md bersama Bab Disarankan. Bila ada bab Wajib Ulang, teks progres menjadi "... — kerjakan dulu bab yang Wajib Ulang".
- (gelombang-2) Peta bab menerapkan antrean TERTUNDA dan DITERIMA (bukan DITOLAK) di atas status bab profil, karena status bab di HP baru diperbarui saat profil disegarkan; penerapan ulang tidak mengubah hasil (high-water mark).
- (gelombang-2) "≤ 3 ketukan" dihitung: pilih kartu profil, "Mulai", "Dengarkan" (ketukan PIN tidak dihitung). Audio tidak diputar otomatis.
- (gelombang-2) Indikator Online/Offline memakai connectivity_plus (`lib/keadaan/jaringan.dart`, `tersambungProvider`); hotspot tanpa internet tetap tampil Online. `GayaStatus` baru `StatusJeniuzKids.online` (warna netral sama dengan Offline).
- (gelombang-2) Keluar di tengah latihan ("Peta Bab") tidak menyimpan percobaan. Latihan saat `LULUS_FASE` tidak dibatasi (PRD tidak mengatur). Ilustrasi soal belum ditampilkan (tidak diminta tiket).
- (gelombang-2) Drift membaca `waktu_kerja_asli` sebagai waktu lokal (momen sama); pembaca antrean perlu `.toUtc()` sebelum dikirim (tiket 37).
