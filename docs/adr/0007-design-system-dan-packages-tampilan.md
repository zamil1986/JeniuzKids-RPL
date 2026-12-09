# Design system CeRiMut di `packages/tampilan`, dengan merah hanya untuk galat

> **Status: digantikan sebagian oleh [ADR-0008](0008-flutter-serverpod-semua-dart.md) (2026-11-18).** Produk kini bernama JeniuzKids, dan `packages/tampilan` akan menjadi paket Dart (ThemeData + ThemeExtension, ikon Phosphor), bukan CSS/Tailwind. Huruf ikon Phosphor kini dibundel sendiri tanpa paket `phosphor_flutter` ([ADR-0010](0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md)). Semua aturan visual di bawah ini tetap berlaku.
>
> **Nilai warna digantikan oleh [ADR-0009](0009-palet-dan-logo-maskot.md) (2026-11-19).** Palet hangat (krem, terakota) diganti palet sejuk turunan logo. Aturan semantik (merah hanya galat, amber untuk Wajib Ulang, status = warna + ikon + label, level tanpa warna) tidak berubah. Sebutan "bata/terakota" di bawah adalah riwayat.

Layar CeRiMut melayani dua jenis pengguna: anak SD 6–12 tahun yang sebagian belum lancar membaca, dan orang dewasa (wali, relawan TBM, guru, kepala sekolah) yang memakai HP Android murah, sering di luar ruangan. Kami memakai **satu design system dengan dua register**. Register **Anak** memakai target 64px dan teks ≥ 18px. Register **Pendamping** memakai target 48px dan teks 16px. Keduanya berbagi token warna, ikon, radius, dan arti status, sehingga Bab Tuntas di layar anak dan di dasbor wali tampak sebagai benda yang sama. Token, huruf Nunito, pilihan ikon Phosphor, dan avatar disimpan di paket baru `packages/tampilan`, sejajar dengan `packages/domain`, agar `apps/mobile` tidak pernah menulis nilai warna atau ukuran sendiri.

Beberapa keputusan sengaja tidak lazim:

- **Merah hanya untuk galat sistem dan tindakan berbahaya** (token salah, istilah klinis ditolak, gagal kirim, Anonimkan). Status siswa tidak pernah merah. Ini selaras dengan larangan istilah klinis: Remedial Bab dan Perlu Pendampingan Khusus adalah ajakan untuk didampingi, bukan vonis.
- **Wajib Ulang/Remedial Bab memakai amber, bukan oranye seperti di PRD awal.** Tombol aksi utama memakai warna bata (terakota), dan oranye terlalu mirip dengannya serta dengan merah galat. Amber dengan teks gelap tetap lolos kontras dan terbaca sebagai "perlu diulang".
- **Perlu Pendampingan Khusus memakai ungu lembut** dengan ikon tangan, berbeda dari amber Remedial Bab.
- **Level dan kompetensi tidak diberi warna.** Warna per level akan bentrok dengan warna status dan memberi kesan kasta antaranak. Kompetensi dibedakan dengan ikon + label.
- **Status selalu warna + ikon + label**, di kedua register.
- **Offline berwarna abu hangat**, bukan peringatan, karena offline adalah keadaan normal.
- **Tanpa emoji di UI.** Emoji tampil berbeda-beda di Android 8, jadi ikon diambil dari Phosphor dan dibundel offline.
- **Avatar profil adalah ilustrasi hewan desa, tidak pernah foto**, agar tidak ada data biometrik di HP Bersama. Avatar ditandai `draf: true` sampai disetujui tim.
- **Aplikasi v1 hanya memakai tema Terang.** Tema Gelap ada di artifact design system untuk dokumentasi saja.

## Considered Options

- **Satu skala ukuran untuk semua layar**: ditolak karena dasbor guru dengan 28 siswa menjadi terlalu panjang.
- **Dua design system terpisah (anak dan dewasa)**: ditolak karena warna dan arti status berisiko tidak konsisten.
- **Token langsung di `apps/mobile/src`**: ditolak karena token bisa disiapkan dan ditinjau sebelum aplikasi ada, dan paket terpisah mencegah nilai visual tersebar di kode aplikasi.
- **Merah untuk semua status "buruk"**: ditolak karena terkesan menghakimi anak dan bertentangan dengan semangat REQ-D07.
