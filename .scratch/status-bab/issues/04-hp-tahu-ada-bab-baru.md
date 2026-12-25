# 04 — HP memberi tahu bila ada bab baru yang perlu diunduh

Status: ready-for-agent
Blocked by: 03
Spec: ../spec.md
Pemilik: belum ditentukan
Rujukan: PRD §4, §8 (`profilAnakPerangkat`), §8.1, §9; keputusan 15

## Masalah

HP tidak tahu bahwa level seorang anak bertambah bab. Kartu paket (`apps/mobile/lib/layar/dasbor/kartu_paket.dart`) hanya menulis "Tersimpan di HP" dengan tombol "Unduh ulang".

*Contoh:* level berisi 10 bab, lalu guru menambah 2 bab. Anak menuntaskan semua 10 bab di HP-nya, dan HP memperkirakan progresnya 100%. Di server progresnya 10 dari 12 (83,33%), jadi ia tidak pernah Siap Asesmen Ulang, dan tidak ada yang memberi tahu sebabnya.

## Yang dibangun

- Server memberi tahu HP bab apa saja yang ada di level aktif siswa, lewat `materiPaket.profilAnakPerangkat()` dan ringkasan sinkronisasi.
- HP membandingkannya dengan bab di paket yang tersimpan. Bila ada bab yang belum ada di paket, kartu paket menampilkan pemberitahuan ramah dan tombol unduh yang menonjol. Contoh teks: "Ada bab baru untuk Level 1. Unduh paketnya saat ada internet."
- Tidak ada unduhan otomatis. Pendamping yang memutuskan, karena kuota internetnya terbatas.
- Paket lama tetap bisa dipakai berlatih sampai paket baru lengkap.

Warna, ukuran, dan ikon berasal dari `packages/tampilan`.

## Kriteria penerimaan

- [ ] Bab ditambah di server, lalu HP memperbarui profil: kartu paket menampilkan pemberitahuan.
- [ ] Hal yang sama terjadi bila HP hanya melakukan sinkronisasi latihan.
- [ ] Sesudah paket diunduh ulang, pemberitahuannya hilang.
- [ ] Tanpa internet, pemberitahuan yang sudah tampil tetap ada dan latihan dengan paket lama tetap jalan.
- [ ] Paket yang belum pernah diunduh tidak menampilkan pemberitahuan ini.
- [ ] Dua anak di level yang sama hanya memunculkan satu pemberitahuan.
- [ ] HP dengan basis data lama tetap terbuka sesudah pembaruan (`migrasi_basis_data_test.dart`).
- [ ] Kartu muat di layar 360x640. `./periksa` lulus.

## Detail teknis

- **Cara membandingkan.** Saran: kirim daftar id bab level aktif. Jumlah bab saja tidak cukup, karena satu bab bisa masuk dan satu bab lain keluar pada waktu yang sama.
- **Bab yang dipindah keluar level.** Paket lama masih memuatnya. Saran: pemberitahuan yang sama juga tampil, dengan teks "Paket Level 1 sudah berubah".

Putuskan saat mengerjakan, dan catat pilihannya di Comments.

## Comments
