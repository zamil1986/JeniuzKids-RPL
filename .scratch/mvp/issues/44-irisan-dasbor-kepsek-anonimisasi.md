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
- [x] AT-15: siswa `AKTIF` → 422; siswa `LULUS` → identitas menjadi pseudonim, PIN dan persetujuan terhapus, riwayat skor tetap terhitung di agregat.
- [x] Anonimisasi mencatat satu jejak `ANONIMISASI`; sesudahnya `ubahStatusKeanggotaan` untuk siswa itu → 422.
- [x] Guru memanggil `anonimkanSiswa` → 403.
- [x] Dasbor tidak memuat peringkat siswa.

## Comments

- (gelombang-2, tiket/44) Bukti: `jeniuzkids_server/test/acceptance/at15_anonimisasi_test.dart` (AT-15, 403 guru, jejak dan 422 sesudahnya, dasbor tanpa peringkat), `packages/domain/test/anonimisasi_test.dart`, `packages/domain/test/dasbor_sekolah_test.dart`, `apps/web/test/dasbor_kepala_sekolah_test.dart`.
- Keputusan pengguna (K8): MD-02/MD-04 hanya data yang ada di server (jumlah percobaan diterima, jumlah HP, sinkron terakhir; jumlah siswa Siap Asesmen Ulang) plus keterangan jaminannya. Saat anonimisasi, `catatan_pedagogis_guru` siswa itu diisi string kosong (bukan NULL, karena `chk_override_bercatatan`); skor tetap. Berkas `path_bukti_form` dihapus dari storage `private` sesudah transaksi berhasil; gagal hapus hanya dicatat di log.
- (gelombang-2) Keputusan koordinator: urutan galat menurut diagram 6-6 (bukan kepsek 403, sudah dianonimkan 422 `ERR_SISWA_DIANONIMKAN`, masih AKTIF 422 `ERR_PREREQUISITE_NOT_MET`, nama tidak cocok 422). Pencocokan nama mengabaikan huruf besar dan spasi berlebih (`cocokKonfirmasiNama`, domain).
- Keputusan implementer: pseudonim nama `Siswa-XXXX` dari 16 bit acak (boleh kembar, nama tidak unik); NISN pengganti `ANON-` + 15 heks pertama id siswa agar tetap unik dan muat di VARCHAR(20). `id_wali` ikut dikosongkan (PRD §7 baris siswa). Endpoint mengembalikan pseudonim (diagram 6-6).
- Lingkup sesuai spec.md: MD-01, MD-03, MD-05, kenaikan level bulanan, dan grafik tidak dibangun. Persentase persetujuan = siswa aktif `DISETUJUI` / siswa aktif. Panel Lulus/Pindah juga menampilkan siswa yang sudah dianonimkan (tanpa tombol).
- PRD §5.11 dan §8 serta CONTEXT (Anonimisasi) diperbarui.
