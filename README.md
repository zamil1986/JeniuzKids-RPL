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

`./periksa` berakhir dengan `periksa: semua hijau.` bila semuanya lolos. Untuk sebagian saja: `./periksa selain-server` (tanpa PostgreSQL) atau `./periksa server 1/4` (seperempat test server). Cara menjalankan server langsung di laptop (tanpa container server) ada di [README server](jeniuzkids_server/README.md).

Untuk mematikan: `docker compose down`. Data PostgreSQL tetap tersimpan di volume `postgres_data`.

### Menjalankan JeniuzKids Sekolah (web)

Pastikan server dari langkah 3 sudah menyala, lalu jalankan dari folder root repo:

```sh
cd apps/web
flutter run -d chrome
```

Flutter membuka Chrome dengan JeniuzKids Sekolah. Aplikasi mencari server di host yang sama dengan halaman, port 8080. Dibuka dari `http://localhost:...`, servernya `http://localhost:8080/`, yaitu server dari `docker compose`. Bila server ada di tempat lain atau port-nya bukan 8080, sebutkan alamatnya saat menjalankan atau membangun:

```sh
flutter run -d chrome --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/
flutter build web --no-web-resources-cdn --dart-define=ALAMAT_SERVER=http://192.168.43.10:8080/   # hasilnya di build/web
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

### Membangun APK

```sh
cd apps/mobile
flutter build apk --release --dart-define=DEMO_MODE=true
```

`--dart-define=DEMO_MODE=true` menampilkan kontrol [Mode Demo](#mode-demo); tanpa itu kontrolnya tidak ada sama sekali. APK dari GitHub Actions sudah dibangun dengan flag ini.

APK-nya ada di `build/app/outputs/flutter-apk/app-release.apk`. Pasang ke HP dengan `adb install build/app/outputs/flutter-apk/app-release.apk`, atau salin berkasnya ke HP lalu buka (izinkan "pasang dari sumber tidak dikenal"). APK rilis ditandatangani dengan kunci debug: cukup untuk dipasang langsung, tidak untuk Play Store. Tanpa Java dan Android SDK, unduh APK yang sama dari artefak `jeniuzkids-apk` di job `apk` GitHub Actions.

Tanpa `--dart-define`, alamat bawaan APK adalah `http://10.0.2.2:8080/` (emulator). Di HP sungguhan, alamatnya diisi lewat "Ganti alamat server", jadi satu APK bisa dipakai di jaringan mana pun. `--dart-define=ALAMAT_SERVER=http://<IP laptop>:8080` hanya mengganti alamat bawaan.

Membangun APK butuh **Java (JDK 17 atau lebih baru)** dan **Android SDK** (paling mudah lewat Android Studio). Cek dengan `flutter doctor`: baris "Android toolchain" harus bercentang hijau.

## Menjalankan demo UAS tanpa internet

Demo UAS berjalan di jaringan lokal tanpa internet ([ADR-0012](docs/adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)). Satu HP anggota menjadi hotspot, laptop menjalankan server dan JeniuzKids Sekolah lewat `docker compose`, dan semua HP demo menjangkau laptop lewat HTTP biasa.

**Siapkan selagi masih ada internet** (sekali saja, sebelum gladi):

```sh
# Di laptop demo, dari folder root repo.
dart pub get
cp .env.example .env                          # bila belum ada, lalu ubah DEMO_MODE=false menjadi DEMO_MODE=true
(cd apps/web && flutter build web --release --no-web-resources-cdn --dart-define=DEMO_MODE=true)
docker compose --profile web pull --ignore-buildable   # image PostgreSQL dan nginx
docker compose --profile web build                     # image server
```

`--no-web-resources-cdn` wajib: tanpa itu JeniuzKids Sekolah mengambil mesin gambarnya dari internet dan halaman kosong saat offline. Jangan isi `ALAMAT_SERVER` saat membangun web; halaman akan mencari server di IP yang dipakai untuk membukanya, sehingga tetap jalan walau IP laptop berganti.

Pasang APK (lihat [Membangun APK](#membangun-apk)) di setiap HP demo. Saat demo, `docker compose` dijalankan tanpa `--build`, karena membangun image server butuh internet.

**Saat demo:**

1. Di HP hotspot, **matikan data seluler**, lalu nyalakan hotspot.
2. Sambungkan laptop dan semua HP demo ke hotspot itu. HP hotspot sendiri juga bisa dipakai untuk demo.
3. Di laptop, dari folder root repo, nyalakan semuanya:

   ```sh
   docker compose --profile web up -d --wait
   ```

   Perintah ini menyalakan PostgreSQL, server (port 8080), dan JeniuzKids Sekolah (port 8000). Semua port terbuka untuk seluruh jaringan. Bila berkata `apps/web/build/web` tidak ada, ulangi langkah `flutter build web` di atas.
4. Bila data demo perlu dikembalikan ke awal, ketuk **Reset Data Demo** di panel Mode Demo (JeniuzKids atau JeniuzKids Sekolah). Cara lain dari laptop (keduanya **mengosongkan seluruh data**):

   ```sh
   . ./jeniuzkids_server/env-lokal.sh
   (cd jeniuzkids_server && dart run bin/seed.dart)
   ```

5. Baca IP laptop di jaringan hotspot. macOS: `ipconfig getifaddr en0`. Linux: `hostname -I`. Windows: `ipconfig` (lihat "IPv4 Address" di adaptor Wi-Fi). IP ini bisa berubah setiap kali tersambung, jadi baca ulang setiap demo.
6. Di setiap HP, buka JeniuzKids, ketuk **"Ganti alamat server"** di layar login, isi `<IP laptop>:8080` (mis. `192.168.43.10:8080`), lalu Simpan.
7. Login dengan akun demo (lihat [Akun demo](#akun-demo)): Wali, Relawan TBM, atau Perangkat Kelas di JeniuzKids.
8. Buka JeniuzKids Sekolah di peramban laptop (`http://localhost:8000`) atau di peramban HP (`http://<IP laptop>:8000`), lalu login sebagai Guru Kelas atau Kepala Sekolah.

**Uji asap** sebelum dosen mencoba: login wali di HP, kerjakan satu latihan, tunggu banner sinkron selesai, lalu buka Dasbor Guru di peramban HP dan pastikan hasilnya muncul.

Bila HP tidak bisa tersambung, buka `http://<IP laptop>:8080/readyz` di peramban HP. Halaman putih kosong berarti server terjangkau. Bila peramban berkata situs tidak dapat dijangkau, periksa apakah HP dan laptop ada di hotspot yang sama dan firewall laptop mengizinkan port 8080 dan 8000 (macOS: Pengaturan Sistem > Jaringan > Firewall; izinkan Docker). Bila JeniuzKids Sekolah terbuka tetapi login berkata periksa jaringan, port 8080 yang terhalang.

Untuk mematikan: `docker compose --profile web down`.

Sambungan ini memakai HTTP biasa tanpa enkripsi, termasuk saat mengirim sandi. Ini sengaja, hanya untuk demo di jaringan tertutup. Sebelum dipakai di luar demo, izin cleartext di APK wajib dihapus dan server dipasang di balik HTTPS.

## Mode Demo

Bila server dinyalakan dengan `DEMO_MODE=true` di `.env` dan aplikasinya dibangun dengan `--dart-define=DEMO_MODE=true`, setiap aplikasi menampilkan panel **Mode Demo** untuk penguji:

- **JeniuzKids** (layar login dan Dasbor Pendamping; di Perangkat Kelas lewat tombol "Mode Demo" di bilah atas): tombol "Masuk sebagai Wali / Relawan TBM / Perangkat Kelas", toggle **Offline (simulasi mode pesawat)** yang memutus semua panggilan ke server, dan **Reset Data Demo**.
- **JeniuzKids Sekolah** (layar login dan kedua dasbor): tombol "Masuk sebagai Guru Kelas / Kepala Sekolah" dan **Reset Data Demo**.

Tombol "Masuk sebagai" selalu login sungguhan ke akun demo, jadi aturan peran di server tetap diuji. Reset memulihkan data contoh SD Negeri Jlarem 1 di server, dan semua id serta token lama ikut berganti: HP yang menekan Reset dikosongkan (termasuk latihan yang belum terkirim) dan kembali ke login, sedangkan HP dan laptop lain perlu keluar lalu masuk lagi. Saat masuk lagi, HP lain mengenali bahwa data server sudah dipulihkan dan mengosongkan data lamanya (profil, latihan yang belum terkirim, dan paket), lalu paket perlu diunduh ulang. Ini juga berlaku sesudah `bin/seed.dart`. Tanpa `DEMO_MODE=true` di server, Reset ditolak walau tombolnya tampil.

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
- Dokumen gate (PDF): [G1](docs/RPL20251_UG1_Cerimut_G1_v2.pdf), [G2](docs/RPL20251_UG1_Cerimut_G2_v1.pdf). P05 tidak ada di repo publik karena memuat transkrip wawancara.
