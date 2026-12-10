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
- Untuk JeniuzKids Sekolah: **Chrome** (atau peramban lain, lihat di bawah).
- Untuk JeniuzKids: **Java (JDK 17+)** dan **Android SDK**, ditambah emulator Android atau HP Android.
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

### Menjalankan JeniuzKids Sekolah (web)

Pastikan server dari langkah 3 sudah menyala, lalu jalankan dari folder root repo:

```sh
cd apps/web
flutter run -d chrome
```

Flutter membuka Chrome dengan JeniuzKids Sekolah. Aplikasi mencari server di `http://localhost:8080/`, yaitu server dari `docker compose`. Bila server ada di laptop lain, sebutkan alamatnya saat menjalankan atau membangun:

```sh
flutter run -d chrome --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/
flutter build web --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/   # hasilnya di build/web
```

Tidak punya Chrome? Pakai `flutter run -d web-server --web-port 5050`, lalu buka `http://localhost:5050` di peramban apa saja.

Login dengan akun Guru Kelas atau Kepala Sekolah (lihat [Akun demo](#akun-demo)). Akun Wali, Relawan TBM, dan Perangkat Kelas ditolak di sini karena dipakai di JeniuzKids. Sesi disimpan di peramban, jadi memuat ulang halaman tidak perlu login lagi. Tekan "Keluar" bila laptop dipakai bergantian.

### Menjalankan JeniuzKids (Android)

Butuh emulator Android atau HP Android dengan mode developer dan USB debugging menyala. Cek perangkat dengan `flutter devices`.

**Di emulator**, cukup:

```sh
cd apps/mobile
flutter run
```

Tanpa `--dart-define`, aplikasi mencari server di `http://10.0.2.2:8080/`. Dari dalam emulator, `10.0.2.2` adalah laptop tempat emulator berjalan, jadi server dari `docker compose` langsung terjangkau.

**Di HP sungguhan**, HP tidak bisa memakai `10.0.2.2` maupun `localhost`. HP dan laptop harus ada di jaringan yang sama, lalu isi alamat laptop:

```sh
flutter run -d <id-perangkat> --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080
```

Ganti `192.168.43.10` dengan IP laptop. Di macOS: `ipconfig getifaddr en0`. Di Linux: `hostname -I`. Di Windows: `ipconfig` (lihat "IPv4 Address").

**Ganti alamat server.** Layar login JeniuzKids selalu menampilkan alamat server yang sedang dipakai, dengan tautan **"Ganti alamat server"** di bawahnya. Ketuk tautan itu, isi alamat laptop (mis. `192.168.43.10:8080`; `http://` boleh tidak ditulis), lalu Simpan. Alamat ini disimpan di HP dan dipakai seterusnya, juga setelah aplikasi ditutup, sehingga APK yang sama bisa dipakai di jaringan mana pun tanpa dibangun ulang.

Login dengan akun Wali, Relawan TBM, atau Perangkat Kelas. Akun Guru Kelas dan Kepala Sekolah ditolak dengan pesan untuk memakai JeniuzKids Sekolah. Setelah pernah login, aplikasi tetap terbuka walau tanpa sambungan. Perangkat Kelas hanya bisa keluar dengan mengetik ulang sandinya, dan itu butuh sambungan ke server.

### Tanpa internet: hotspot HP

Demo dijalankan di jaringan lokal tanpa internet ([ADR-0012](docs/adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)):

1. Satu HP anggota menyalakan hotspot, dengan data seluler **dimatikan**.
2. Laptop dan semua HP demo tersambung ke hotspot itu.
3. Di laptop, nyalakan server (`docker compose up -d --wait`). Port server terbuka untuk seluruh jaringan, jadi HP lain bisa menjangkaunya.
4. Baca IP laptop (lihat perintah di atas). IP ini bisa berubah setiap kali tersambung ke hotspot.
5. Di setiap HP, buka JeniuzKids, ketuk "Ganti alamat server", lalu isi `http://<IP laptop>:8080`.
6. JeniuzKids Sekolah dibuka dari peramban laptop. Bila ingin membukanya dari perangkat lain, bangun web dengan `ALAMAT_SERVER` berisi IP laptop.

Bila HP tidak bisa tersambung, buka `http://<IP laptop>:8080/readyz` di peramban HP. Halaman putih kosong berarti server terjangkau. Bila peramban berkata situs tidak dapat dijangkau, periksa apakah HP dan laptop ada di hotspot yang sama dan firewall laptop mengizinkan port 8080.

Sambungan ini memakai HTTP biasa tanpa enkripsi, termasuk saat mengirim sandi. Ini sengaja, hanya untuk demo di jaringan tertutup. Sebelum dipakai di luar demo, server wajib dipasang di balik HTTPS.

### Membangun APK

```sh
cd apps/mobile
flutter build apk --debug --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080
```

APK-nya ada di `build/app/outputs/flutter-apk/app-debug.apk`. Pasang ke HP dengan `adb install build/app/outputs/flutter-apk/app-debug.apk`, atau salin berkasnya ke HP lalu buka. `--dart-define` hanya menentukan alamat bawaan; alamatnya tetap bisa diganti lewat "Ganti alamat server".

Membangun APK butuh **Java (JDK 17 atau lebih baru)** dan **Android SDK** (paling mudah lewat Android Studio). Cek dengan `flutter doctor`: baris "Android toolchain" harus bercentang hijau.

## Akun demo

Data demo SD Negeri Jlarem 1 dibuat oleh langkah 4 di atas. Semua nama dan data adalah fiktif. Konten bab, soal, dan audionya masih **draf buatan AI** (`draf: true`).

| Akun | Peran | Username | Sandi | Dipakai di |
| :--- | :--- | :--- | :--- | :--- |
| Ibu Siti Aminah, S.Pd. | Guru Kelas | `guru_jlarem1` | `Guru123!` | JeniuzKids Sekolah |
| Pak Slamet Raharjo | Wali (Budi dan Siti) | `wali_slamet` | `Wali123!` | JeniuzKids |
| Kak Dimas Pratama | Relawan TBM | `relawan_tbm` | `Tbm1234!` | JeniuzKids |
| Bapak H. Bambang Sutrisno, M.Pd. | Kepala Sekolah | `kepsek_jlarem1` | `Kepsek123!` | JeniuzKids Sekolah |
| Tablet Kelas III-A | Perangkat Kelas | `perangkat_3a` | `Kelas3A!` | JeniuzKids |

Siswa demo yang bisa dicoba lewat Ganti Profil Anak di JeniuzKids (layar ini masih dalam pengerjaan):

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
