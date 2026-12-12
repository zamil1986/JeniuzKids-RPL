# 39 — Irisan: lencana status dan "terakhir sinkron" di Dasbor Guru

Status: ready-for-agent
Blocked by: 30, 36
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §5.6 (catatan sinkron), §9 Layar 3; ADR-0003; REQ-F05; MD-04

## Yang dibangun
- Daftar siswa di Layar 3 menampilkan lencana warna + ikon + label:
  - Uji Asesmen Awal, yang membuka Layar 4;
  - Siap Asesmen Ulang (ikon lonceng) dengan tombol Buat Token (tombolnya tersambung di tiket 42);
  - Remedial Bab, beserta nomor babnya;
  - Perlu Pendampingan Khusus Guru & Orang Tua.
- Kolom "terakhir sinkron" per perangkat pendamping, diambil dari `riwayat_latihan.id_perangkat` dan `waktu_sinkron_server`.
- Status tidak pernah ditampilkan dengan warna merah.

## Kriteria penerimaan
- [x] Setelah Budi tersinkron, lencananya berubah menjadi Siap Asesmen Ulang saat dasbor dimuat ulang.
- [x] Citra tampil dengan lencana Remedial Bab 4 dan Perlu Pendampingan Khusus.
- [x] Uji widget memastikan lencana tidak memakai `WarnaJeniuzKids.galat`.

## Comments

- (gelombang-2) Keputusan koordinator: Citra Remedial Bab 4 DAN 10 (PRD §10, seed), bukan hanya Bab 4 seperti tulisan kriteria; lencananya "Remedial Bab 4 dan 10".
- (gelombang-2) Keputusan koordinator: "terakhir sinkron" per perangkat = MAX `waktu_sinkron_server` per `id_perangkat` dari `riwayat_latihan`, ditambahkan ke DTO `daftarSiswa` milik 30.
- Keputusan implementasi (dicatat di PRD §8): `SiswaRombel` mendapat `nomorBabRemedial: List<int>` (hanya bab level aktif, urut naik) dan `sinkronPerangkat: List<SinkronPerangkat{idPerangkat, terakhirSinkron}>` (terbaru dulu). Tanpa perubahan skema; tanpa migrasi.
- Perangkat ditampilkan dengan `id_perangkat` mentah ("hp-wali-demo"); bila 37 membuat id acak, label perangkat yang ramah perlu dipikirkan di sana.
- Lencana Lulus Fase juga ditampilkan untuk `LULUS_FASE`; siswa Berlatih tanpa penanda tidak diberi lencana.
- Lencana Uji Asesmen Awal sendiri tidak bisa diketuk; Layar 4 dibuka lewat tombol `tombolAsesmenAwal` tiket 31 di baris yang sama. Tombol Buat Token untuk Siap Asesmen Ulang disambung tiket 42.
- Bukti: `jeniuzkids_server/test/integration/dasbor_guru_status_test.dart` (Budi tersinkron lalu dimuat ulang, Citra, terakhir sinkron per perangkat), `apps/web/test/status_siswa_test.dart` (lencana per status, label nomor bab, tanpa warna galat, teks terakhir sinkron).
