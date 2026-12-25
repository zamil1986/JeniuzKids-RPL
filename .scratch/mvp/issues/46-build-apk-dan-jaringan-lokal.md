# 46 — APK rilis dan jalur jaringan lokal untuk UAS

Status: ready-for-human (kode 529da19; tinggal uji asap hotspot dan uji README oleh anggota lain)
Blocked by: 10, 37, 41
Fase: F7 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: roadmap F7, RSK-03; keputusan K-1

## Yang dibangun
- Build APK rilis yang menjangkau server di laptop lewat HTTP polos sesuai K-1 (ADR-0012). Hanya ada satu APK; cleartext diizinkan untuk semua alamat karena `network_security_config` tidak mendukung rentang IP.
- `docker compose` membuka port di `0.0.0.0`.
- JeniuzKids Sekolah di-build dan disajikan oleh `docker compose`.
- README ditambah bagian "Menjalankan demo UAS tanpa internet": urutan menyalakan hotspot HP (data seluler mati), sambungkan laptop dan HP demo, jalankan compose, baca IP laptop, isi lewat "Ganti alamat server", lalu akun demo.

## Kriteria penerimaan
- [ ] Uji asap: tanpa internet, laptop dan HP tersambung ke hotspot HP, lalu login wali, sinkron, dan Dasbor Guru di peramban HP menampilkan hasilnya.
- [ ] Langkah-langkah di README sudah dicoba oleh anggota lain.

## Comments

(gelombang-2) Keputusan koordinator K9: JeniuzKids Sekolah menurunkan host server dari `Uri.base` bila `ALAMAT_SERVER` kosong; disajikan sebagai berkas statis oleh `docker compose`; dibangun dengan `--no-web-resources-cdn`.

Yang sudah disiapkan (branch `tiket/46`):
- Web: `alamatServerWeb(dariBuild:, halaman:)` (`apps/web/lib/src/alamat_server.dart`, uji `apps/web/test/alamat_server_test.dart`). Tanpa `ALAMAT_SERVER`, halaman yang dibuka dari `http://<IP laptop>:8000/` memakai server `http://<IP laptop>:8080/`, jadi satu build tetap jalan saat IP laptop berganti.
- `compose.yaml`: layanan `web` (nginx:1.27-alpine) di profil `web`, menyajikan `apps/web/build/web` (bind read-only, `create_host_path: false`) di `${WEB_PORT:-8000}`. Penyimpangan kecil: web dibangun dengan `flutter build web` di laptop, bukan di dalam Docker, karena image Flutter berukuran gigabita dan butuh internet; profil dipakai agar `docker compose up` biasa (dan CI) tetap jalan walau web belum dibangun. Semua port tanpa `host_ip`, jadi terbuka di 0.0.0.0 (diperiksa dengan `docker compose --profile web config`). `WEB_PORT` ditambah ke `.env.example`.
- APK: izin INTERNET dan `base-config cleartextTrafficPermitted="true"` (sudah ada sejak tiket 10/29) kini dijaga `apps/mobile/test/konfigurasi_android_test.dart`. Job CI `apk` kini membangun `--release` (ditandatangani kunci debug) dan mengunggah artefak `jeniuzkids-apk`. Build rilis BELUM pernah dijalankan (laptop ini tanpa Android SDK; branch belum di-push), jadi R8/plugin di build rilis belum terbukti.
- `flutter build web --release --no-web-resources-cdn` berhasil di laptop ini (41 MB): CanvasKit dan font fallback ikut dibundel (`useLocalCanvasKit: true`).
- README: bagian "Membangun APK" (rilis) dan "Menjalankan demo UAS tanpa internet" (persiapan selagi online, hotspot dengan data seluler mati, compose, seed ulang, IP laptop, "Ganti alamat server", akun demo, uji asap, pemecahan masalah firewall).

Yang harus dicoba manusia (kedua kriteria belum dicentang):
- Uji asap di hotspot HP sesuai README: login wali di APK rilis, latihan, sinkron, lalu Dasbor Guru di peramban HP (`http://<IP laptop>:8000`).
- Belum terbukti: CORS dari origin `:8000` ke server `:8080` di peramban sungguhan (Serverpod bawaan `Access-Control-Allow-Origin: *`, tidak diuji), firewall macOS terhadap port Docker, dan `docker compose --profile web up` sungguhan (tidak dijalankan agar kontainer agen lain tidak terganggu).
- Anggota lain mengikuti README dari awal.
