# JeniuzKids di Flutter, JeniuzKids Sekolah di web, semuanya Dart dengan Serverpod

Status: diterima (2026-11-18). Menggantikan bagian stack di [ADR-0001](0001-monorepo-ts-rule-engine-bersama.md) dan bentuk paket di [ADR-0007](0007-design-system-dan-packages-tampilan.md).

> **Digantikan sebagian:** butir "Demo G2" digantikan oleh [ADR-0012](0012-demo-uas-jaringan-lokal-tanpa-internet.md) (2026-12-09): demo berlangsung saat UAS di jaringan lokal tanpa internet, tanpa hosting publik. Pilihan `phosphor_flutter` digantikan oleh [ADR-0010](0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md).

Produk berganti nama dari CeRiMut menjadi **JeniuzKids**. Produk ini punya dua permukaan dengan kebutuhan yang berbeda:

- **JeniuzKids**: aplikasi Android untuk pendamping (wali, relawan TBM), profil anak, dan perangkat kelas. Bagian ini harus bisa berjalan offline berhari-hari.
- **JeniuzKids Sekolah**: website responsif untuk guru kelas (dasbor, kelola bab & soal, asesmen & token) dan kepala sekolah. Bagian ini selalu online.

Tim ingin memakai proyek ini untuk belajar Flutter. Kami memilih **semua bagian dalam Dart**: aplikasi Flutter Android, website Flutter web, dan server Serverpod. Prinsip rule engine murni dari ADR-0001 tetap berlaku: `packages/domain` adalah paket Dart murni (tanpa Serverpod, DB, jaringan, atau jam sistem) yang dipanggil oleh aplikasi, website, dan server. Karena itu aturan bisnis tetap ditulis satu kali.

## Keputusan

- **Pub workspace** berisi `jeniuzkids_server` (Serverpod), `jeniuzkids_client` (klien hasil generate), `apps/mobile` (JeniuzKids), `apps/web` (JeniuzKids Sekolah), `packages/domain`, dan `packages/tampilan`.
- **Satu APK.** Peran setelah login menentukan layar. Akun `PERANGKAT_KELAS` langsung masuk ke numpad token dan tidak bisa keluar ke layar lain.
- **Serverpod + PostgreSQL 16.** Modul `rombelPdp`, `materiPaket`, `sinkronisasi`, `asesmen`, dan `pelaporan` menjadi kelompok endpoint (RPC). Kode galat `ERR_*` PRD tetap dipakai sebagai exception yang bisa diserialisasi. Id memakai `UuidValue` (`defaultModel=random`, sehingga UUID v4 bisa dibuat di HP). CHECK constraint PRD §7 ditambahkan dengan SQL tangan di `migration.sql` (cara ini didukung resmi oleh Serverpod) dan divalidasi juga di `packages/domain`.
- **Auth:** identity provider custom dengan username/no. HP + kata sandi, bcrypt cost 12, token JWT dari token manager Serverpod. Peran dipetakan ke `Scope` per endpoint, sedangkan consent gate dan otorisasi per item sinkronisasi tetap ada di endpoint.
- **Offline di HP:** drift (SQLite) menggantikan Dexie. Tabel lokal `profil_anak`, `paket_level`, dan `antrean_latihan` tidak berubah. PIN diverifikasi offline dengan PBKDF2-SHA256 dari paket kriptografi Dart.
- **Audio soal** berupa file (Opus/MP3) yang dibuat lebih dulu, lalu masuk ke paket bab dan dihitung ke batas 1.536 KB. TTS bawaan HP tidak dipakai, karena suara bahasa Indonesia sering tidak terpasang di HP Android murah.
- **State management:** Riverpod di kedua app.
- **`packages/tampilan`** menjadi paket Dart: ThemeData + ThemeExtension untuk register Anak/Pendamping, ikon Phosphor dengan nama domain yang sama (semula paket `phosphor_flutter`; kini hurufnya dibundel sendiri, lihat [ADR-0010](0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md)), serta aset Nunito dan 12 avatar yang dipakai ulang. Semua aturan visual ADR-0007 (merah hanya untuk galat, status = warna + ikon + label, target 64/48) tetap berlaku. `tokens.css`, `tailwind.css`, dan `ikon.ts` dihapus saat paket Dart dibuat.
- **Nama teknis** memakai `jeniuzkids` (paket, DB lokal `jeniuzkids_offline_db`, proyek Serverpod).
- ~~**Demo G2:** APK dipasang di HP Android kelompok, dan JeniuzKids Sekolah dibuka lewat tautan HTTPS.~~ Digantikan oleh [ADR-0012](0012-demo-uas-jaringan-lokal-tanpa-internet.md): demo UAS memakai `docker compose` di laptop dan jaringan lokal tanpa internet.

## Considered Options

- **TypeScript tetap (Fastify + React web) dengan port Dart kecil untuk aturan offline**: ditolak. Aturan bisnis jadi ada di dua bahasa, dan tim harus belajar dua ekosistem.
- **shelf / dart_frog sebagai server Dart**: lebih dekat dengan PRD REST, tetapi tim harus menulis sendiri lapisan DB, migrasi, auth, dan klien. Serverpod menyediakan semuanya, dengan biaya belajar konsepnya.
- **IdP Email bawaan Serverpod**: ditolak karena wali di desa belum tentu punya email, sedangkan PRD Layar 0 memakai username/no. HP.
- **PWA React (ADR-0001)**: ditinggalkan karena tim memilih Flutter. Akibatnya demo tidak lagi cukup lewat peramban dan butuh APK.

## Konsekuensi

- API PRD §8 menjadi daftar endpoint Serverpod, bukan URL REST.
- G1 v2 tetap menyebut CeRiMut dan PWA. Perbedaannya dicatat di PRD §12.
- Beban belajar tim besar (Flutter, Riverpod, drift, dan Serverpod sekaligus), jadi `packages/domain` dan sinkronisasi perlu dipegang anggota yang paling siap.
