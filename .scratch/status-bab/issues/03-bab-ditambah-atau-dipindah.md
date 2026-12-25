# 03 — Progres langsung benar saat bab ditambah atau dipindah

Status: ready-for-agent
Blocked by: 01, 02
Spec: ../spec.md
Pemilik: belum ditentukan
Rujukan: PRD §5.4, §5.5, §5.13, §8; ADR-0002, ADR-0003; keputusan 1, 8, 9, 11, 20

## Yang dibangun

### `hitungUlangLevel`

Fungsi ketiga di modul `status_bab.dart`: menghitung ulang status belajar dan progres semua siswa di satu atau beberapa level, dalam transaksi pemanggil. Yang dihitung ulang hanya siswa berstatus keanggotaan `AKTIF` yang belum `LULUS_FASE`.

`simpanBab` memanggilnya di transaksi yang sama:

- bab baru: level bab itu;
- bab pindah: level asal **dan** level tujuan;
- selain itu: tidak perlu, karena jumlah bab tidak berubah dan ambang lulus tidak bisa diganti lewat jalan ini.

`ubahStatusKeanggotaan` juga menghitung ulang siswa yang dikembalikan ke `AKTIF`. Selama Lulus atau Pindah ia dilewati, jadi progresnya bisa basi bila babnya bertambah saat itu.

Statusnya bisa turun atau naik:

- 9 dari 10 (90%) menjadi 9 dari 11 (81,82%): Siap Asesmen Ulang → Berlatih;
- 8 dari 10 (80%) menjadi 8 dari 9 (88,89%): Berlatih → Siap Asesmen Ulang.

### Bab terakhir di sebuah level

`simpanBab` menolak memindahkan bab terakhir keluar dari level yang masih berisi siswa yang dihitung ulang (`ERR_MASUKAN_TIDAK_SAH`), dengan pesan yang menjelaskan sebabnya. Tanpa bab, `progresLevel` melempar `ArgumentError` dan siswa di level itu tidak punya bahan latihan.

### Tidak ada lagi baris status kosong

- `asesmen_awal.dart` dan naik level di `pengesahan_ulang.dart` tidak lagi membuat baris `StatusBab.awal` untuk setiap bab.
- `_sudahDikerjakan` di `kelola_bab.dart` menjadi benar hanya bila ada `riwayat_latihan` atau status yang bukan `StatusBab.awal`. Baris kosong yang telanjur ada dianggap belum dikerjakan, jadi tidak perlu dihapus lewat migrasi.

### Lulus Fase

Progres siswa `LULUS_FASE` tetap 0. Hari ini satu latihan Level 3 yang terlambat sinkron menghitung ulang progresnya, misalnya menjadi 90%. Latihan itu tetap masuk `riwayat_latihan` dan status babnya tetap diperbarui, tetapi progres dan status belajar siswa tidak berubah. Aturan ini berada di modul, sehingga berlaku untuk `ubahStatusBab` dan `hitungUlangLevel`.

### Dokumen

- PRD §5.4: bab yang ditambah atau dipindah ikut mengubah Progres Level; Lulus Fase tetap 0; tidak ada baris berarti belum dikerjakan.
- PRD §5.5: status belajar juga dihitung ulang saat jumlah bab di level aktif berubah.
- PRD §5.13: bab yang belum dikerjakan boleh dipindah walaupun levelnya berisi siswa, kecuali bab terakhir di level itu.
- PRD §8 `sahkanAsesmenAwal`: hapus penulisan `status_bab_siswa` semua bab level itu.

## Kriteria penerimaan

Setiap uji perilaku ditulis dulu dan gagal pada kode lama.

- [ ] Bab ditambah ke level berisi siswa 9/10: progres langsung 81,82% dan status `BERLATIH`, tanpa menunggu sinkron.
- [ ] Bab yang belum dikerjakan dipindah keluar dari level berisi siswa 8/10: progres 88,89% dan status `SIAP_ASESMEN_ULANG`. Siswa di level tujuan ikut dihitung ulang.
- [ ] Bab di level berisi siswa yang belum pernah dikerjakan siapa pun bisa dipindah. Bab yang pernah dikerjakan atau diases tetap ditolak.
- [ ] Bab terakhir di level yang berisi siswa ditolak saat dipindah, dan tidak ada yang berubah. Di level tanpa siswa, pemindahannya diterima.
- [ ] Siswa yang sedang Remedial Bab tetap `REMEDIAL_BAB` saat bab ditambah.
- [ ] Siswa `LULUS_FASE`: progres tetap 0 sesudah latihan lama tersinkron dan sesudah bab ditambah ke Level 3. Riwayat latihannya tersimpan.
- [ ] Siswa `LULUS` atau `PINDAH` tidak berubah saat bab ditambah. Bila ia dikembalikan ke `AKTIF`, progres dan statusnya langsung memakai jumlah bab terbaru.
- [ ] Menyimpan bab yang gagal validasi tidak mengubah progres siapa pun.
- [ ] `simpanBab` dan `kirimLatihanBatch` yang berjalan serentak untuk level yang sama sama-sama selesai, dan progres akhirnya benar.
- [ ] Uji yang mengharapkan baris kosong diubah: `asesmen_awal_test.dart` (10 baris) dan `at07_naik_level_test.dart` (3 baris Level 2). Yang diuji menjadi "tidak ada baris, dan rapor tetap menampilkan semua bab".
- [ ] `./periksa` lulus.

## Perhatian: urutan kunci

`simpanBab` sekarang mengunci baris bab lebih dulu (`_kunciBab`, `forUpdate`). `kirim_latihan` mengunci siswa, lalu menyisipkan riwayat yang merujuk bab itu. Bila `simpanBab` mengunci bab lalu menunggu siswa, sementara sinkronisasi memegang siswa dan menunggu bab, keduanya bisa saling menunggu (*deadlock*). Kunci siswa lebih dulu, urut id, baru bab, lalu pastikan level babnya belum berubah sejak dibaca.

## Comments
