# 18 — Domain: otorisasi item sinkronisasi dan Siswa Binaan

Status: ready-for-agent
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.8 butir 1, §5.9; ADR-0003; AT-5 (item tak berhak), AT-13

## Yang dibangun
- Predikat Siswa Binaan: persetujuan `DISETUJUI` **dan** izin berbagi TBM aktif.
- Keputusan per item sinkronisasi. Input: peran pengirim, apakah pengirim wali siswa itu, status persetujuan dan izin TBM, waktu izin TBM dicabut, `waktu_kerja_asli`, serta status keanggotaan siswa. Output: diterima, atau ditolak dengan `ERR_TIDAK_BERHAK`.
  - Wali hanya boleh mengirim percobaan anaknya.
  - TBM boleh mengirim percobaan Siswa Binaan, atau percobaan yang dikerjakan sebelum izin dicabut.
  - Siswa yang tidak `AKTIF` ditolak.
- Keputusan `profil_dicabut`: siswa yang profilnya ada di HP tetapi pengirim tidak lagi berhak atasnya.

## Kriteria penerimaan
- [x] Izin TBM dicabut pukul 10.00: percobaan 09.30 diterima, 10.30 ditolak, dan siswa masuk `profil_dicabut`.
- [x] Wali mengirim percobaan anak lain → ditolak per item.
- [x] Persetujuan `MENUNGGU` → bukan binaan, tetapi wali tetap boleh mengirim.

## Comments

- Keputusan implementer: `isProfilDicabut` bernilai benar bila pengirim tidak berhak mengirim percobaan **baru** untuk siswa itu. Karena itu siswa yang tidak `AKTIF` (`LULUS`/`PINDAH`) juga masuk `profil_dicabut`, termasuk di HP walinya sendiri, sebab siswa itu tidak bisa berlatih lagi (PRD §5.11). Percobaan TBM yang dikerjakan sebelum izin dicabut tetap ditolak bila siswa sudah tidak `AKTIF`.
- Peran selain Wali dan Relawan TBM ditolak per item dengan `ERR_TIDAK_BERHAK`. Endpoint boleh menolaknya lebih awal dengan `ERR_UNAUTHORIZED_ROLE`.
- "Sebelum" berarti ketat: percobaan dengan `waktu_kerja_asli` tepat sama dengan waktu pencabutan ditolak. Bila `waktu_izin_tbm_dicabut` kosong dan siswa bukan binaan, TBM ditolak.
