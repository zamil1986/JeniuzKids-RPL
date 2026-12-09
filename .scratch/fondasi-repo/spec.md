# Spec: F0 Fondasi repo

Status: ready-for-agent

## Problem Statement

Tim CeRiMut (empat anggota) akan membangun JeniuzKids dan JeniuzKids Sekolah dalam sekitar enam minggu sampai UAS. Sekarang repo belum siap untuk kerja bersama:
- Repo belum di bawah git, jadi belum ada riwayat commit per anggota, padahal brief menilainya.
- Belum ada pub workspace, sehingga paket baru (`packages/domain`, server, kedua app) belum punya tempat yang seragam.
- `flutter test` di `packages/tampilan` gagal karena berkas huruf Nunito yang bisa dibaca Flutter (TTF) belum ada.
- Belum ada CI. Akibatnya kasus uji yang ditandai "lulus" di G3 tidak punya bukti otomatis.
- Sumber diagram masih tersimpan di dalam folder dokumen kuliah, padahal brief meminta folder `diagram/` di root repo publik.
- Folder `Dokumen Proyek RPL/` memuat catatan individu per NIM dan instruksi dosen yang tidak boleh ikut dipublikasikan.
- Belum ada README, `.env.example`, maupun cara menjalankan PostgreSQL 16 secara lokal.

## Solution

Repo diubah menjadi pub workspace Dart yang siap dipakai bersama. Ada satu perintah pemeriksaan di root yang dipakai di laptop anggota dan di CI. Perintah itu baru lulus bila analisis statis dan semua test paket hijau. `packages/tampilan` kembali lulus test. Diagram pindah ke `diagram/` di root, dan skrip pembangun dokumen G1/G2 tetap berjalan. Dokumen kuliah yang bersifat pribadi tidak ikut ter-commit. README menjelaskan cara menjalankan proyek dari nol. `docker compose` menyalakan PostgreSQL 16 yang sehat.

## User Stories

1. Sebagai anggota tim, saya ingin repo berada di bawah git dengan `.gitignore` Dart/Flutter, agar setiap perubahan saya tercatat atas nama saya.
2. Sebagai anggota tim, saya ingin satu pub workspace di root, agar `dart pub get` sekali saja menyelesaikan dependensi semua paket.
3. Sebagai anggota tim, saya ingin paket baru cukup ditambahkan sebagai anggota workspace, agar tidak ada konfigurasi berbeda per paket.
4. Sebagai anggota tim, saya ingin satu perintah `periksa` di root, agar sebelum membuka PR saya tahu hasilnya sama dengan CI.
5. Sebagai anggota tim, saya ingin `periksa` menjalankan `dart analyze` untuk seluruh workspace, agar pelanggaran lint ketahuan sebelum review.
6. Sebagai anggota tim, saya ingin `periksa` menjalankan `dart test` untuk paket Dart murni, agar aturan bisnis di `packages/domain` selalu teruji.
7. Sebagai anggota tim, saya ingin `periksa` menjalankan `flutter test` untuk paket dan app Flutter, agar uji kontras dan tema `packages/tampilan` ikut dijaga.
8. Sebagai anggota tim, saya ingin `periksa` otomatis melewati paket yang belum punya folder test, agar kerangka paket baru tidak membuat pemeriksaan merah.
9. Sebagai anggota tim, saya ingin `periksa` berhenti dengan kode keluar bukan nol saat ada langkah yang gagal, dan menyebut paket yang gagal, agar saya tahu harus memperbaiki apa.
10. Sebagai pemegang `packages/tampilan`, saya ingin huruf Nunito tersedia dalam format TTF variabel berlisensi SIL OFL, agar `flutter test` bisa memuat tema.
11. Sebagai pemegang `packages/tampilan`, saya ingin README paket menyebut sumber dan versi berkas huruf yang benar, agar asal lisensinya terlacak.
12. Sebagai pemegang `packages/domain`, saya ingin kerangka paket Dart murni tanpa dependensi Flutter atau Serverpod sudah ada di workspace, agar F1 bisa langsung mulai menulis aturan dan test.
13. Sebagai reviewer, saya ingin CI GitHub Actions berjalan untuk setiap PR ke `main`, agar PR yang merah tidak bisa di-merge.
14. Sebagai reviewer, saya ingin CI hanya memanggil skrip `periksa`, agar CI tidak menyimpang dari pemeriksaan lokal.
15. Sebagai reviewer, saya ingin versi Flutter di CI dikunci sama dengan versi yang dipakai tim, agar hasil analisis tidak berbeda karena beda versi.
16. Sebagai pemegang server (F2), saya ingin `docker compose up` menyalakan PostgreSQL 16 dengan healthcheck, agar server Serverpod nanti punya database lokal yang seragam.
17. Sebagai anggota tim, saya ingin kredensial database dibaca dari `.env`, dengan `.env.example` sebagai contoh tanpa rahasia asli, agar repo publik tidak membocorkan kredensial (RSK-06).
18. Sebagai anggota tim, saya ingin `.env.example` memuat `DEMO_MODE=false`, agar Mode Demo mati secara default sesuai aturan proyek.
19. Sebagai dosen penguji, saya ingin README menjelaskan deskripsi produk, stack, cara menjalankan dari nol, dan akun demo, agar saya bisa menjalankan aplikasi di UAS.
20. Sebagai dosen penguji, saya ingin folder `diagram/` di root berisi sumber PlantUML dan PNG G1 dan G2, sesuai brief.
21. Sebagai penyusun dokumen G1/G2, saya ingin skrip pembangun dokumen (`bangun.sh`, `build.mjs`, `gen-dfd.mjs`, `gen-diagram.mjs`, `periksa.mjs`) membaca dan menulis ke `diagram/` root, agar dokumen tetap bisa dibangun ulang setelah diagram dipindah.
22. Sebagai penyusun dokumen, saya ingin PDF tiap gate kelompok ditaruh di `docs/`, agar dosen menemukannya bersama dokumen proyek lain.
23. Sebagai anggota tim, saya ingin catatan individu per NIM (`*_catatan.*`), PDF instruksi dosen, arsip zip, dan berkas `.docx` diabaikan git, agar data pribadi dan materi dosen tidak masuk repo publik (K-6).
24. Sebagai anggota tim, saya ingin `node_modules` di folder sumber dokumen diabaikan git, agar repo tetap ringan.
25. Sebagai anggota tim, saya ingin berkas lokal alat bantu (cache `.impeccable`, `.claude/settings.local.json`, `.env`) diabaikan git, agar konfigurasi pribadi tidak ter-commit.
26. Sebagai koordinator, saya ingin daftar langkah manual (membuat repo GitHub publik, proteksi branch `main`, commit pertama per anggota) tertulis jelas, agar tidak ada langkah yang terlewat.
27. Sebagai koordinator, saya ingin F0 dinyatakan selesai hanya bila `periksa` hijau di CI pada `main` dan setiap anggota sudah punya commit, sesuai kriteria roadmap.

## Implementation Decisions

- **Pub workspace root.** Berisi `pubspec.yaml` dengan `workspace:` yang hanya mendaftar paket yang sudah ada, yaitu `packages/tampilan` dan kerangka `packages/domain`. `jeniuzkids_server`, `jeniuzkids_client`, `apps/mobile`, dan `apps/web` didaftarkan oleh fase yang membuatnya, dalam perubahan yang sama (F2, F4, F5). Setiap anggota memakai `resolution: workspace`. Lockfile per paket dihapus, dan hanya ada satu lockfile di root. Batas SDK mengikuti `packages/tampilan` (Dart ^3.9, Flutter ≥ 3.35). CI memakai Flutter stable yang sama dengan mesin tim, yaitu 3.47.x.
- **Kerangka `packages/domain`.** Nama paketnya `jeniuzkids_domain`, berisi satu barrel publik dan belum ada aturan bisnis. Dependensinya hanya Dart murni, ditambah `test` sebagai dev dependency. Lint memakai paket `lints` versi recommended. Aturan isinya mengikuti F1 dan CLAUDE.md (tanpa Serverpod, DB, jaringan, atau `DateTime.now()`).
- **Skrip `periksa`** di root adalah satu-satunya seam uji F0. Urutannya:
  1. `dart pub get` di root.
  2. `dart analyze --fatal-infos` untuk seluruh workspace.
  3. Untuk setiap anggota workspace yang punya folder test: `flutter test` bila paket bergantung pada Flutter, `dart test` bila tidak.

  Skrip berhenti di galat pertama dan mencetak nama paket yang gagal. Skrip ditulis sebagai shell POSIX/bash agar jalan di macOS dan di runner Ubuntu.
- **CI GitHub Actions.** Satu workflow untuk `push` ke `main` dan `pull_request` ke `main`, dengan versi Flutter dikunci. Langkah-langkahnya: checkout, siapkan Flutter, jalankan `periksa`. CI belum membangun APK. Ada job kedua (atau langkah terpisah) yang menjalankan `docker compose up -d` dan menunggu status healthy dari Postgres.
- **Huruf.** `.woff2` diganti dengan Nunito variable TTF dari repositori resmi Google Fonts (SIL OFL 1.1). `OFL.txt` dipertahankan. Deklarasi font di pubspec `tampilan` sudah menunjuk nama TTF itu, jadi cukup berkasnya yang ditambahkan. README `tampilan` diperbarui dengan sumber dan versi baru.
- **docker compose** di root. Untuk sekarang hanya ada layanan `postgres` dengan image PostgreSQL 16, volume bernama, healthcheck `pg_isready`, dan port serta kredensial dari `.env`. Serverpod dan JeniuzKids Sekolah ditambahkan oleh F2/F5.
- **`.env.example`** memuat nama database, pengguna, kata sandi contoh, port, dan `DEMO_MODE=false`. `.env` diabaikan git.
- **Diagram.** Sumber `.puml` beserta PNG dipindah ke `diagram/g1/` dan `diagram/g2/` di root. Lokasinya di skrip sumber G1/G2 dijadikan satu konstanta per skrip yang menunjuk ke folder root itu. `bangun.sh` dan `periksa.mjs` G1/G2 harus tetap lulus setelah dipindah. DDL `schema_cerimut.sql` ikut pindah bersama diagram G1.
- **PDF gate** (`RPL20251_UG1_Cerimut_G1_v2.pdf`, `RPL20251_UG1_Cerimut_G2_v1.pdf`, P05) disalin ke `docs/`.
- **`.gitignore`** mencakup:
  - artefak Dart/Flutter (`.dart_tool/`, `build/`, `.flutter-plugins*`, `pubspec_overrides.yaml` lokal), `node_modules/`, dan `.env`;
  - `.claude/settings.local.json` dan `.impeccable/hook.cache.json`;
  - di `Dokumen Proyek RPL/`: `*_catatan.*`, `Instructions/`, `*.zip`, dan `*.docx`.
- **README root** ditulis dalam bahasa Indonesia sebagai kerangka. Isinya: deskripsi JeniuzKids dan JeniuzKids Sekolah, stack (rujuk ADR-0008), prasyarat (Flutter 3.47.x, Docker), cara menjalankan dari nol (`dart pub get`, `docker compose up -d`, `periksa`), tempat untuk akun demo yang diisi F2, dan tautan ke PRD, CONTEXT, ADR, serta roadmap. Istilah mengikuti `CONTEXT.md`.
- Tidak ada istilah domain baru, sehingga `CONTEXT.md` tidak berubah. Tidak ada ADR baru: F0 hanya menjalankan keputusan ADR-0008 dan roadmap. K-1 (jaringan LAN dan HTTPS) tidak termasuk spec ini.

## Testing Decisions

- Tes yang baik di sini menguji perilaku yang terlihat dari luar, yaitu "perintah `periksa` keluar 0 di repo bersih dan keluar bukan 0 bila ada kerusakan". Isi skrip dan konfigurasi internal tidak diuji.
- **Seam tunggal:** skrip `periksa`. Bukti selesai:
  1. `periksa` hijau di mesin lokal dan di CI pada `main`.
  2. Sengaja merusak satu hal (mis. menambah pelanggaran lint, atau membuat test `tampilan` gagal) membuat `periksa` merah dan menyebut paket yang gagal. Uji ini dilakukan manual sekali dan tidak di-commit.
  3. `docker compose up -d` mencapai status healthy dalam batas waktu wajar, dicek di CI.
  4. `bangun.sh`/`periksa.mjs` G1 dan G2 tetap lulus dari lokasi diagram yang baru. Ini dicek lokal karena butuh PlantUML dan Node, dan tidak dijalankan di CI.
  5. `git status` setelah `git add -A` tidak menampilkan berkas `*_catatan.*`, `Instructions/`, `*.zip`, `.docx`, `.env`, maupun `node_modules`.
- **Rujukan tes yang sudah ada:** `packages/tampilan/test/kontras_test.dart` dan `tema_test.dart`, yang ditulis sebagai test tabel memakai `flutter_test`. Kerangka `packages/domain` boleh tanpa test. Test tabel pertamanya ditulis di F1.

## Out of Scope

- Isi aturan bisnis `packages/domain` (F1).
- Proyek Serverpod, model, auth, dan seed (F2), serta layanan Serverpod di docker compose.
- `apps/mobile` dan `apps/web` (F4/F5), termasuk build APK di CI.
- Keputusan K-1 (UAS di LAN tanpa HTTPS), K-2 (jejak perubahan), dan K-5 (alat TTS).
- Langkah yang harus dilakukan manusia di GitHub: membuat repo publik, proteksi branch `main` dengan satu reviewer wajib, dan commit pertama tiap anggota. Ketiganya dicatat di Further Notes sebagai daftar periksa, bukan dikerjakan agen.
- Pemeriksaan isi PDF gate. Yang dicek hanya bahwa yang ter-commit adalah dokumen kelompok, bukan catatan individu.

## Further Notes

- **Langkah manusia (koordinator):**
  1. Sebelum push pertama, periksa sekali lagi bahwa tidak ada data pribadi orang nyata di sumber G1/G2 (RSK-06).
  2. Buat repo GitHub publik dan push `main`.
  3. Aktifkan proteksi `main`: PR wajib, satu reviewer, dan status `periksa` harus hijau.
  4. Pastikan setiap anggota membuat commit pertama sendiri, karena brief menilai riwayat commit per anggota.
- Target waktu: MS-1 (akhir M1). Agar MS-1 tercapai, F1 butir 1–3 bergantung pada kerangka `packages/domain` dan `periksa` dari spec ini.
- Nama skrip `periksa` sengaja berbahasa Indonesia, mengikuti konvensi `periksa.mjs` di sumber G1/G2.
