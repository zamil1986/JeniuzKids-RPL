# JeniuzKids

JeniuzKids membantu anak SD di desa berlatih membaca dan berhitung sesuai **level** kemampuannya, bukan sesuai tingkat kelas atau rombel tempat ia duduk. Anak berlatih per bab, guru memantau progres seluruh rombel, dan wali serta relawan TBM bisa ikut mendampingi di rumah atau di taman baca.

Produk ini dulu bernama CeRiMut. Kini CeRiMut hanya nama kelompok dan nama di dokumen G1.

## Dua permukaan

| Permukaan | Untuk siapa | Keterangan |
| :--- | :--- | :--- |
| **JeniuzKids** (aplikasi Android) | Anak, Wali, Relawan TBM, Perangkat Kelas | Ganti Profil Anak, Latihan Anak, Dasbor Wali/TBM, dan Perangkat Kelas dalam satu APK. Tetap bisa dipakai tanpa internet; hasil latihan dikirim ke server saat tersambung. |
| **JeniuzKids Sekolah** (web) | Guru Kelas, Kepala Sekolah | Mengelola rombel dan siswa, memantau progres dan skor, mengesahkan asesmen ulang, dan melihat laporan sekolah. Selalu online. |

Peran ada lima: Guru Kelas, Wali, Relawan TBM, Kepala Sekolah, dan Perangkat Kelas. Arti istilah seperti rombel, level, bab, dan skor ada di [`CONTEXT.md`](CONTEXT.md).

## Stack

Semua bagian ditulis dalam Dart dalam satu pub workspace ([ADR-0008](docs/adr/0008-flutter-serverpod-semua-dart.md)):

| Folder | Isi |
| :--- | :--- |
| `jeniuzkids_server/` | Server Serverpod 4 dengan PostgreSQL 16 ([README server](jeniuzkids_server/README.md)) |
| `jeniuzkids_client/` | Klien hasil generate Serverpod |
| `packages/domain/` | Aturan bisnis sebagai fungsi murni Dart, dipakai server dan kedua aplikasi |
| `packages/tampilan/` | Warna, ukuran, ikon, dan maskot bersama |
| `apps/mobile/` | JeniuzKids (Flutter Android, Riverpod, drift untuk mode offline) |
| `apps/web/` | JeniuzKids Sekolah (Flutter web, Riverpod) |

## Prasyarat

- **Flutter 3.47.x** (sudah termasuk Dart).
- **Docker** dengan Docker Compose, untuk PostgreSQL dan server.
- Hanya untuk mengolah dokumen: **Node** dan **PlantUML** (sumber diagram ada di `diagram/`).

## Menjalankan dari nol

Semua perintah dijalankan dari folder root repo.

```sh
# 1. Ambil dependensi seluruh workspace.
dart pub get

# 2. Buat konfigurasi lokal. Nilainya contoh untuk laptop sendiri, bukan rahasia.
cp .env.example .env

# 3. Nyalakan PostgreSQL dan server. Server menerapkan migrasi saat menyala.
docker compose up -d --build --wait
curl http://localhost:8080/readyz     # jawaban 200 = server dan basis data sehat

# 4. Isi data demo SD Negeri Jlarem 1.
#    Perhatian: perintah ini MENGOSONGKAN seluruh data lalu mengisinya ulang.
. ./jeniuzkids_server/env-lokal.sh
(cd jeniuzkids_server && dart run bin/seed.dart)

# 5. Jalankan analisis dan seluruh test (butuh PostgreSQL dari langkah 3).
./periksa
```

`./periksa` berakhir dengan `periksa: semua hijau.` bila semuanya lolos. Cara menjalankan server langsung di laptop (tanpa container server) ada di [README server](jeniuzkids_server/README.md).

Untuk mematikan: `docker compose down`. Data PostgreSQL tetap tersimpan di volume `postgres_data`.

### Menjalankan JeniuzKids dan JeniuzKids Sekolah

Bagian ini diisi setelah `apps/mobile` dan `apps/web` masuk ke repo, termasuk cara menyambungkan HP Android ke laptop lewat hotspot tanpa internet ([ADR-0012](docs/adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)).

## Akun demo

Data demo SD Negeri Jlarem 1 dibuat oleh langkah 4 di atas. Semua nama dan data adalah fiktif. Konten bab, soal, dan audionya masih **draf buatan AI** (`draf: true`).

| Akun | Peran | Username | Sandi |
| :--- | :--- | :--- | :--- |
| Ibu Siti Aminah, S.Pd. | Guru Kelas | `guru_jlarem1` | `Guru123!` |
| Pak Slamet Raharjo | Wali (Budi dan Siti) | `wali_slamet` | `Wali123!` |
| Kak Dimas Pratama | Relawan TBM | `relawan_tbm` | `Tbm1234!` |
| Bapak H. Bambang Sutrisno, M.Pd. | Kepala Sekolah | `kepsek_jlarem1` | `Kepsek123!` |
| Tablet Kelas III-A | Perangkat Kelas | `perangkat_3a` | `Kelas3A!` |

Siswa demo yang bisa dicoba lewat Ganti Profil Anak:

| Siswa | Rombel | PIN | Keadaan |
| :--- | :--- | :--- | :--- |
| Andi | Kelas I-A | `1111` | Belum asesmen awal |
| Budi | Kelas I-A | `1234` | Level 1, 8 dari 10 bab tuntas |
| Siti | Kelas III-A | `5678` | Level 2, izin TBM mati |
| Citra | Kelas III-A | `9999` | Level 1, remedial Bab 4 dan Bab 10, perlu pendampingan khusus |

Rincian lengkapnya ada di [PRD §10](docs/prd.md#10-seed-demo-sd-negeri-jlarem-1).

## Video demo

Tautan video demo (≤ 3 menit) ditambahkan di sini setelah direkam.

## Dokumen

- [`docs/prd.md`](docs/prd.md): aturan bisnis, skema data, kontrak API, dan acceptance test. Ini sumber kebenaran produk.
- [`CONTEXT.md`](CONTEXT.md): glosarium istilah.
- [`docs/adr/`](docs/adr/): catatan keputusan arsitektur.
- [`docs/roadmap.md`](docs/roadmap.md): fase pengerjaan dan tenggat.
- [`diagram/`](diagram/): sumber PlantUML diagram G1 dan G2.
- Dokumen gate (PDF): [G1](docs/RPL20251_UG1_Cerimut_G1_v2.pdf), [G2](docs/RPL20251_UG1_Cerimut_G2_v1.pdf), [P05](docs/RPL20251_UG1_Cerimut_P05_v1.pdf).
