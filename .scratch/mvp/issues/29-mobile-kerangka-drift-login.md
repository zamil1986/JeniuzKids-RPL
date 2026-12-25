# 29 — Kerangka JeniuzKids (`apps/mobile`), drift, dan login per peran

Status: done (1dcf46b)
Blocked by: 23, 03, 10
Fase: F4 JeniuzKids · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §4, §4.1, §9 Layar 0; ADR-0008; keputusan K-1

## Yang dibangun
- Flutter Android di workspace dengan Riverpod dan `jeniuzkids_client`.
- Database drift `jeniuzkids_offline_db` dengan tabel `profil_anak`, `paket_level`, dan `antrean_latihan` sesuai PRD §4.1.
- Login dewasa dengan alamat server sesuai K-1 (ADR-0012): nilai bawaan dari `--dart-define=ALAMAT_SERVER`, ditambah tautan "Ganti alamat server" di layar login yang selalu tampil (bukan fitur Mode Demo). Alamat yang diisi disimpan lokal.
- `android/app/src/main/res/xml/network_security_config.xml` dengan `base-config cleartextTrafficPermitted="true"`, dirujuk dari manifest.
- Sesi disimpan, sehingga aplikasi tetap terbuka offline setelah pernah login.
- Navigasi menurut peran: Wali/TBM ke Dasbor Pendamping (Layar 2, masih kosong); Perangkat Kelas terkunci di Layar 6 (masih kosong, tanpa jalan keluar selain logout bersandi).
- Tema register Pendamping, kecuali Layar 1 dan Layar 6 yang memakai register Anak.

## Kriteria penerimaan
- [x] Test drift: skema tiga tabel bisa dibuat dan dibaca.
- [x] Uji widget: peran `PERANGKAT_KELAS` tidak bisa membuka layar lain.
- [x] APK debug bisa dibangun.
- [x] Uji widget: alamat yang diisi lewat "Ganti alamat server" dipakai klien dan tetap ada setelah aplikasi dibuka ulang.

## Comments

Keputusan implementer (tiket 29):
- **Penyimpanan sesi dan alamat server** memakai `shared_preferences`, bukan tabel drift, agar `jeniuzkids_offline_db` tetap tiga tabel PRD §4.1. Token JWT disimpan lewat `ClientAuthSessionManager` dari `serverpod_auth_core_client` di penyimpanan yang sama (bukan secure storage; cukup untuk prototipe demo, perlu ditinjau sebelum dipakai di luar demo).
- **Guru Kelas dan Kepala Sekolah** yang login di JeniuzKids ditolak dengan pesan "Akun guru dan kepala sekolah dipakai di JeniuzKids Sekolah". Sesi tidak disimpan.
- **Logout bersandi Perangkat Kelas** memeriksa kata sandi lewat `akun.login` ke server (tanpa hash lokal), lalu mencabut token. Tanpa sambungan ke server, Perangkat Kelas tidak bisa logout; perangkat ini memang butuh server untuk asesmen ulang.
- **Navigasi menurut peran** ditentukan oleh state sesi (`home` MaterialApp berganti), bukan tumpukan rute, sehingga tidak ada rute ke layar peran lain. Layar 6 juga memakai `PopScope(canPop: false)`.
- **Alamat server** dinormalkan: isian tanpa skema diberi `http://`, dan diakhiri `/`. Isian dengan spasi atau tanpa host ditolak. Tanpa `--dart-define=ALAMAT_SERVER`, bawaannya `http://10.0.2.2:8080/` (emulator).
- **Kolom `paket_level`** (PRD hanya menyebut isinya): `id_level`, `isi` (JSON bab/soal/ilustrasi), `folder_berkas` (folder audio lokal), `ukuran_byte`, `diunduh_pada`. `status_bab` di `profil_anak` disimpan sebagai JSON array.
- Kode hasil drift (`basis_data.g.dart`) di-commit agar `./periksa` tidak butuh `build_runner`. Setelah mengubah tabel: `cd apps/mobile && dart run build_runner build`.
- Bottom sheet "Ganti Profil Anak" (Layar 0) belum dibangun di tiket ini.
- **APK debug belum terverifikasi**: mesin implementer tidak punya Java maupun Android SDK (hanya platform-tools), sehingga `flutter build apk --debug` gagal di Gradle ("Unable to locate a Java Runtime"). Perlu dibangun di mesin dengan Android SDK, atau ditambahkan sebagai langkah CI.

(gelombang-1) Kode digabung di 899ddcd. Tiket tetap terbuka sampai APK debug dibangun di mesin yang punya Android SDK/Java.
- (gelombang-1) Job CI `apk` di `.github/workflows/ci.yaml` membangun APK debug dan mengunggahnya sebagai artefak `jeniuzkids-debug-apk`. Kotak "APK debug bisa dibangun" dicentang setelah job itu hijau di GitHub.

(perbaikan review gelombang-1) **Keputusan pengguna: logout Perangkat Kelas bisa offline.** Menggantikan butir "Logout bersandi Perangkat Kelas" di atas. Saat Perangkat Kelas berhasil login, HP menyimpan hash PBKDF2-HMAC-SHA256 kata sandinya (salt acak 16 byte, 100.000 iterasi, dihitung di isolate lain; `apps/mobile/lib/data/sandi_lokal.dart`) di `shared_preferences`. Kata sandi mentah tidak pernah disimpan. Logout Layar 6 memeriksa kata sandi terhadap hash itu, tanpa server. 5 kali salah → terkunci 30 detik (`PembatasPercobaan.pinProfil`, riwayat gagal disimpan di HP). Logout yang berhasil mencabut token di server bila terjangkau, lalu menghapus hash, riwayat gagal, token, dan sesi. Sesi lama tanpa hash tersimpan masih diperiksa ke server seperti dulu.
- (gelombang-1) Job CI `apk` hijau di PR #2 (run 48459441916, 8m59s); APK debug terunggah sebagai artefak `jeniuzkids-debug-apk`.
