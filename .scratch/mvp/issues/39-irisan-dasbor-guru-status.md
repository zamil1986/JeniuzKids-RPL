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
- [ ] Setelah Budi tersinkron, lencananya berubah menjadi Siap Asesmen Ulang saat dasbor dimuat ulang.
- [ ] Citra tampil dengan lencana Remedial Bab 4 dan Perlu Pendampingan Khusus.
- [ ] Uji widget memastikan lencana tidak memakai `WarnaJeniuzKids.galat`.
