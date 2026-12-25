# Spec: Status bab level aktif di server

Status: ready-for-agent
Mulai: sesudah G3 dan aplikasi dikumpulkan (3 Januari 2027)

Jangan mengubah kode sebelum tanggal itu. `kirim_latihan.dart` dan `otorisasi_sinkron.dart` adalah objek inspeksi formal 28/29 Desember 2026 (G3 menyebut 352 baris), dan uji sistem berjalan 30–31 Desember. PRD dan `CONTEXT.md` juga diubah bersama kodenya, bukan sebelumnya.

Semua temuan di spec dan tiket ini berasal dari membaca kode pada commit `d99cd10`, belum dari menjalankannya. Tiket yang memperbaiki perilaku dimulai dengan uji yang gagal.

## Problem Statement

1. **Aturan yang sama ditulis berkali-kali.** Enam berkas di luar `status_bab.dart` membaca `status_bab_siswa` sendiri dan mengulang aturan "hanya bab level aktif" dan "tanpa baris berarti belum dikerjakan". Salah satu salinannya pernah salah (`2c7b74f`). Status belajar dan progres siswa disimpan lewat tiga jalan: `hitungUlangSiswa`, pengesahan asesmen ulang, dan seed.
2. **Progres basi saat bab ditambah.** `simpanBab` menambah bab ke level yang berisi siswa tanpa menghitung ulang. Siswa dengan 9 dari 10 bab tetap Siap Asesmen Ulang, padahal progresnya kini 9 dari 11 (81,82%), sampai ia sinkron lagi.
3. **Asesmen ulang yang belum disahkan ikut berubah.** Sesi hanya menyimpan jawaban. Bab, soal, dan kunci selalu dibaca dari keadaan sekarang:
   - bab yang ditambah sesudah sesi dibuka mendapat skor 0. Rata-rata 85 dari 10 bab turun menjadi 77,27, dan bab yang belum pernah dilihat siswa menjadi Remedial Bab;
   - soal terjawab yang dihapus membuat seluruh kiriman jawaban ditolak (422);
   - kunci yang diganti mengubah skor.

## Solution

Satu modul server memegang pembacaan dan penyimpanan status bab. Sesi asesmen ulang menyimpan apa yang diujikan. Sesudah keduanya ada, bab boleh ditambah atau dipindah kapan saja: progres siswa langsung benar, dan asesmen yang sedang berjalan tidak terganggu.

Aturan hitungnya tetap fungsi murni di `packages/domain`. Modul server hanya mengambil, mengunci, dan menyimpan data.

## Keputusan

Disepakati 25 Desember 2026 lewat empat putaran tanya jawab.

| No. | Keputusan | Tiket |
| :-- | :-- | :-- |
| 1 | Saat bab ditambah, progres dan status belajar siswa di level itu langsung dihitung ulang, walaupun Siap Asesmen Ulang turun menjadi Berlatih. | 03 |
| 2 | Asesmen ulang dinilai hanya dari bab yang ada saat siswa masuk sesi. | 02 |
| 3 | Satu modul memegang pembacaan dan penyimpanan. | 01 |
| 4 | Kode diubah sesudah 3 Januari 2027, di `JeniuzKids-RPL`. | semua |
| 5 | Asesmen yang sudah dibuka tetap bisa disahkan walaupun siswanya kembali Berlatih. Begitu satu sesi disahkan, semua sesi lain milik siswa itu yang belum disahkan ditutup. | 02 |
| 6 | Token yang belum dipakai ditolak dengan pesan yang jelas bila siswanya tidak lagi Siap Asesmen Ulang. | 02 |
| 7 | Saat token ditukar, sesi menyimpan daftar bab, soal, dan kunci jawabannya. | 02 |
| 8 | Baris status kosong tidak lagi dibuat. Tidak ada baris selalu berarti belum pernah dikerjakan, dan bab seperti itu boleh dipindah level. | 03 |
| 9 | Progres siswa Lulus Fase tetap 0 lewat jalan mana pun. Siswa Lulus atau Pindah tidak ikut dihitung ulang saat bab bertambah, tetapi dihitung ulang bila kembali Aktif. | 03 |
| 10 | Keputusan dicatat sebagai tiket dulu. PRD dan `CONTEXT.md` diubah bersama kodenya. | semua |
| 11 | *Interface* modul: `babLevelAktif`, `ubahStatusBab`, `hitungUlangLevel`. | 01, 03 |
| 12 | Bab boleh dipindah saat sedang diuji. Skornya tetap masuk Nilai Total, tetapi tidak membuatnya tuntas atau Remedial Bab. | 02 |
| 13 | "Status Bab" dan "Status Belajar" masuk glosarium. | 01 |
| 14 | Uji lama diganti, bukan ditumpuk. | 01–03 |
| 15 | HP memberi tahu bila ada bab baru yang perlu diunduh. | 04 |
| 16 | Salinan soal dan kunci di sesi dicatat sebagai ADR-0015. | 02 |
| 17 | Urutan kerja: 01, 02, 03, 04. | semua |
| 18 | Token yang benar, tetapi ditolak karena siswanya kembali Berlatih, tidak dihitung sebagai percobaan gagal. | 02 |
| 19 | Sesi yang sudah dibuka sebelum pembaruan dipasang ditutup, lalu guru membuat token baru. Sahkan semua sesi sebelum memasang pembaruan. | 02 |
| 20 | Bab terakhir tidak boleh dipindah keluar dari level yang masih berisi siswa. | 03 |

Pilihan yang ditolak di keputusan 2: menolak penambahan bab selama ada sesi yang belum disahkan. Sesi `DIKERJAKAN` tidak pernah kedaluwarsa dan tidak bisa dibatalkan, jadi satu sesi yang ditinggalkan bisa mengunci Kelola Bab selamanya.

## Seam uji

1. **Fungsi murni `jeniuzkids_domain`:** tabel angka, termasuk *decision table* G3 (TC-001–008).
2. **Ketiga fungsi modul `status_bab.dart`:** dengan PostgreSQL sungguhan. Seam di sekitar Postgres bersifat internal, jadi tidak ada *port* atau tiruan.
3. **Endpoint Serverpod:** acceptance test yang sudah ada tetap menjadi penjaga perilaku.

## Di luar lingkup

- Kandidat lain dari tinjauan arsitektur 25 Desember 2026.
- Membatalkan atau membuat kedaluwarsa sesi `DIKERJAKAN` yang ditinggalkan.
- Memberi tahu HP bila isi soal berubah tanpa ada bab baru.

## Peta tiket

| Urutan | Tiket |
| :-- | :-- |
| 1 | 01 modul status bab |
| 2 | 02 sesi menyimpan soal |
| 3 | 03 aturan bab ditambah atau dipindah |
| 4 | 04 HP memberi tahu ada bab baru |

Tiket 02 harus selesai sebelum 03. Kalau tidak, menambah bab langsung menurunkan status siswa, dan pengesahan yang sedang menunggu ditolak saat itu juga.

## Rujukan

PRD §5.4–§5.8, §5.13, §7, §8; `CONTEXT.md`; ADR-0002, ADR-0003, ADR-0005, ADR-0008.
