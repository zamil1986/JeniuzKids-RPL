# 32 — Irisan: Kelola Bab & Soal dengan validasi paket

Status: ready-for-agent
Blocked by: 24, 28, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.13, §8 `materiPaket.simpanBab/simpanSoal`; REQ-F03; AT-3

## Yang dibangun
**Server**
- `materiPaket.simpanBab` dan `simpanSoal`, khusus guru.
- Unggah audio dan ilustrasi lewat unggahan berkas Serverpod ke penyimpanan lokal di balik antarmuka storage.
- Server menghitung `ukuran_paket_kb` dan menolak paket yang tidak lolos validasi domain.

**Web**
- Daftar bab per level dan kompetensi.
- Form bab dan form soal (opsi A/B/C, kunci, jenis, audio).
- Pesan galat validasi yang ramah.

## Kriteria penerimaan
- [ ] AT-3 (bagian validasi): bab Literasi dengan < 40% `PEMAHAMAN_ISI` ditolak; soal Level 1 tanpa audio ditolak; paket > 1.536 KB ditolak.
- [ ] Wali memanggil → 403.
