# 01 — Satu modul untuk membaca dan menyimpan status bab

Status: ready-for-agent
Blocked by: — (mulai sesudah 3 Januari 2027, lihat ../spec.md)
Spec: ../spec.md
Pemilik: belum ditentukan
Rujukan: PRD §5.4, §5.5, §8.1; ADR-0002, ADR-0003, ADR-0008; keputusan 3, 11, 13, 14

## Yang dibangun

`jeniuzkids_server/lib/src/status_bab.dart` menjadi satu-satunya tempat yang menyentuh tabel `status_bab_siswa` dan yang menghitung ulang `status_belajar` serta `persentase_progres`. Perilakunya tetap sama, kecuali satu beda kecil di JSON untuk HP (lihat Perhatian).

*Interface* yang dilihat pemanggil (nama tetap, tipe boleh disesuaikan):

- **`babLevelAktif(session, siswa, {transaction})`**: menerima satu atau banyak siswa. Untuk setiap siswa, mengembalikan **setiap** bab di level aktifnya beserta `StatusBab`-nya, urut nomor bab lalu kompetensi, seperti di rapor. Bab tanpa baris mendapat `StatusBab.awal`. Siswa yang belum punya level mendapat daftar kosong. Jumlah kueri tidak bertambah menurut jumlah siswa.
- **`ubahStatusBab(session, t, idSiswa, {perubahan, sekarang})`**: mengunci baris siswa, membaca status lama, menerapkan fungsi murni dari pemanggil untuk setiap bab, menyimpan, menghitung ulang status belajar dan progres, lalu mengembalikan siswa terbaru. Pemanggil tidak wajib mengunci lebih dulu; mengunci dua kali dalam satu transaksi tidak apa-apa. Bab dari level yang sudah dilewati tetap diterima, karena latihannya bisa terlambat sinkron.

Fungsi ketiga, `hitungUlangLevel`, dibuat di tiket 03 karena belum ada pemakainya.

`simpanStatusBab`, `hitungUlangSiswa`, dan `keDomain` menjadi privat. `keProfil` tetap publik karena menentukan bentuk JSON untuk HP.

### Pembaca yang pindah ke `babLevelAktif`

| Berkas | Dipakai untuk |
| :-- | :-- |
| `sinkronisasi/kirim_latihan.dart` `_ringkasan` | status bab di ringkasan sinkron, dengan kunci baca yang sudah ada |
| `materi/paket_offline.dart` `profilAnakPerangkat` | status bab per profil dan `ukuranPaketKb` |
| `pelaporan/rapor.dart` | daftar bab rapor; TBM hanya bab belum tuntas, tanpa skor |
| `rombel/persetujuan.dart` `siswaBinaanTbm` | bab belum tuntas |
| `rombel/rombel.dart` `_nomorBabRemedial` | nomor Remedial Bab |
| `asesmen/pengesahan_ulang.dart` | status bab level yang diuji, dalam transaksi |

### Penyimpan yang pindah ke `ubahStatusBab`

- `kirim_latihan.dart` `_terapkan`. Kunci siswa di awal tetap ada, karena otorisasi dan pemeriksaan kiriman ulang membutuhkannya.
- `asesmen_awal.dart`.
- `pengesahan_ulang.dart`. Pengesahan tetap menulis level aktif, gagal beruntun, penanda pendampingan, dan perpindahan status saat lulus.
- `seed/seed_jlarem.dart` `_simpanStatus`.

`kelola_bab.dart` `_sudahDikerjakan` juga membaca tabel ini. Pindahkan pertanyaannya ke modul tanpa mengubah jawabannya; aturannya baru berubah di tiket 03.

### Dokumen

`CONTEXT.md` mendapat dua istilah dan satu penjelasan:

- **Status Bab**: keadaan satu siswa di satu bab, yaitu Skor Bab, skor di asesmen ulang terakhir yang gagal, tuntas atau belum, dan sedang Remedial Bab atau tidak. Tanpa status berarti belum pernah dikerjakan.
- **Status Belajar**: posisi siswa dalam siklus belajar, yaitu Belum Asesmen Awal, Berlatih, Siap Asesmen Ulang, Remedial Bab, atau Lulus Fase. Berbeda dari Status Keanggotaan.
- **Remedial Bab**: jelaskan arti keduanya. Sebagai Status Belajar, artinya siswa punya minimal satu bab dengan penanda itu.

Perbaiki juga komentar `statusBab` di `models/ringkasan_siswa.spy.yaml`. Komentarnya menulis "dari semua level", padahal PRD §8.1 dan kodenya hanya mengirim bab level aktif.

## Kriteria penerimaan

- [ ] Di luar `status_bab.dart` dan kode hasil *generate*, tidak ada `StatusBabSiswa.db` di `jeniuzkids_server/lib/src`.
- [ ] Hanya `status_bab.dart` yang memanggil `hitungUlangStatusBelajar` untuk disimpan. Pengecualiannya seed, yang butuh status Citra sebelum asesmennya.
- [ ] Uji baru di *interface* modul, dengan PostgreSQL: siswa tanpa level, bab tanpa baris, baris dari level lama tidak ikut, beberapa siswa di level berbeda, latihan level lama tersimpan tanpa mengubah progres level aktif, dan dua perubahan serentak untuk siswa yang sama tidak saling menimpa.
- [ ] Tiga uji pembacaan baris (`keDomain`) di `test/unit/status_bab_test.dart` diganti oleh uji di atas. Uji bentuk JSON `keProfil` tetap, karena pasangannya ada di `apps/mobile/test/status_bab_profil_test.dart`.
- [ ] Semua uji endpoint dan acceptance test lulus tanpa diubah.
- [ ] Seed menghasilkan data yang sama (`seed_test.dart`).
- [ ] `./periksa` lulus.

## Perhatian

`babLevelAktif` mengembalikan semua bab, tetapi ringkasan sinkron dan `profilAnakPerangkat` hanya boleh mengirim status selain `StatusBab.awal`. Uji yang ada menguncinya: `at02_at03_paket_offline_test.dart` mengharapkan 9 status untuk Budi, yang belum pernah mengerjakan Bab 9.

Ada satu beda kecil di JSON. Hari ini `asesmen_awal` dan naik level membuat baris kosong untuk setiap bab, dan baris itu ikut terkirim. Sesudah tiket ini baris kosong tidak dikirim. Artinya sama, karena PRD §8.1 menyebut bab yang tidak dikirim belum pernah dilatih maupun diases.

## Comments
