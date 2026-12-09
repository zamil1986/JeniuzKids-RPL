# 38 — Irisan: Persetujuan Wali, Izin Berbagi TBM, dan Siswa Binaan

Status: ready-for-agent
Blocked by: 29, 24, 18
Fase: F3+F4 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §5.9, §8 `rombelPdp.simpanPersetujuanWali/siswaBinaanTbm`, §9 Layar 2; REQ-F09, D06, N02; AT-9 (TBM), AT-13

## Yang dibangun
**Server**
- `simpanPersetujuanWali(idSiswa, status, izinBerbagiTbm)`, khusus wali anak itu. Endpoint ini mencatat `waktu_persetujuan` dan `waktu_izin_tbm_dicabut`.
- `siswaBinaanTbm()` hanya mengembalikan atribut minimal §5.9.
- Pencabutan langsung berlaku pada query berikutnya.

**HP (Layar 2)**
- Pemilih anak (wali) atau pemilih Siswa Binaan (TBM).
- Panel persetujuan khusus wali: checkbox persetujuan dan toggle izin TBM.
- Ajakan memberi persetujuan selama status masih `MENUNGGU`.

## Kriteria penerimaan
- [ ] AT-9 (bagian TBM): izin TBM mati → TBM menerima 0 siswa itu (Siti).
- [ ] Wali lain mengubah persetujuan → 403.
- [ ] Respons TBM tidak memuat nama lengkap, tanggal lahir, maupun data wali.
