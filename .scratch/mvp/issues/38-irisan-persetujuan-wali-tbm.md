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
- [x] AT-9 (bagian TBM): izin TBM mati → TBM menerima 0 siswa itu (Siti).
- [x] Wali lain mengubah persetujuan → 403.
- [x] Respons TBM tidak memuat nama lengkap, tanggal lahir, maupun data wali.

## Comments

- Uji: domain `packages/domain/test/persetujuan_test.dart`; server `test/acceptance/at09_persetujuan_tbm_test.dart` (tiga kriteria di atas) dan `test/integration/persetujuan_test.dart` (waktu tercatat, AT-13 lewat endpoint, 422, peran); HP `apps/mobile/test/persetujuan_wali_test.dart`.
- (gelombang-2) Keputusan koordinator: `waktu_izin_tbm_dicabut` diisi setiap kali siswa berhenti menjadi Siswa Binaan, lewat domain `ubahPersetujuanWali`. Termasuk saat persetujuan `DICABUT` dengan izin masih menyala. Mengizinkan ulang tidak menghapus waktu lama; pencabutan berikutnya menggantinya.
- Aturan tambahan di domain (tidak ditulis PRD, sekarang dicatat di PRD §8 dan CONTEXT.md): wali tidak bisa kembali ke `MENUNGGU`, dan izin TBM tanpa `DISETUJUI` ditolak `ERR_MASUKAN_TIDAK_SAH` (422). Status yang berubah mencatat `waktu_persetujuan` dan metode `CONSENT_DIGITAL_WALI`; mengubah izin saja tidak. Siswa tanpa baris persetujuan dianggap `MENUNGGU` dan barisnya dibuat.
- `simpanPersetujuanWali` mengunci baris siswa (`FOR UPDATE`), sehingga tidak bersilang dengan sinkronisasi siswa yang sama. Wali boleh mengubah persetujuan anaknya apa pun status keanggotaannya (`pastikanWaliSiswa`).
- `siswaBinaanTbm` hanya mengembalikan siswa `AKTIF`. "Bab belum tuntas" berbentuk `BabBelumTuntas{idBab, kategoriKompetensi, nomorUrutBab, judulBab, wajibUlangRemedial}` untuk bab level aktif; bab tanpa baris `status_bab_siswa` dihitung belum tuntas.
- HP: pemilih anak/Siswa Binaan membaca profil di HP (`materiPaket.profilAnakPerangkat`, bisa offline), bukan `siswaBinaanTbm`; endpoint itu tersedia untuk layar TBM yang butuh data langsung dari server. Mengubah persetujuan butuh sambungan: HP baru berubah setelah server menerima, dan galat jaringan ditampilkan tanpa mengubah apa pun.
- Uji `dasbor_pendamping_test.dart` (tiket 33) kini memakai layar uji 800x2400, karena kartu paket terdorong ke bawah oleh pemilih dan panel.
