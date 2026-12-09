# Demo UAS di jaringan lokal tanpa internet, HP menjangkau server lewat HTTP polos

Status: diterima (2026-12-09). Menggantikan butir "Demo G2" di [ADR-0008](0008-flutter-serverpod-semua-dart.md). Keputusan K-1 roadmap.

Aplikasi dinilai saat **UAS**, bukan G2. Demo dijalankan langsung di perangkat kelompok, dan dosen memilih kasus uji G3 untuk dicoba saat itu juga. Hosting publik tidak diwajibkan brief, dan ruang ujian belum tentu punya internet. ADR-0008 masih mengandaikan "demo G2" dengan satu instance HTTPS publik.

## Keputusan

- **Tidak ada hosting publik di v1.** Pilihan ini dicoret dari scope, bukan ditunda.
- Laptop kelompok menjalankan `docker compose`: PostgreSQL 16, Serverpod, dan JeniuzKids Sekolah. Port dibuka di `0.0.0.0`, sehingga JeniuzKids Sekolah bisa dibuka dari peramban laptop maupun peramban perangkat lain di jaringan yang sama.
- **Topologi:** satu HP anggota menjadi hotspot dengan data seluler mati. Laptop dan semua HP demo tersambung ke hotspot itu.
- **HTTP polos.** APK mengizinkan cleartext lewat `network_security_config` (`base-config cleartextTrafficPermitted="true"`). Hanya ada satu APK, tanpa flavor.
- **Alamat server:** nilai bawaannya berasal dari `--dart-define=ALAMAT_SERVER=...` (untuk pengembangan, mis. `http://10.0.2.2:8080` di emulator). Layar login selalu punya tautan **"Ganti alamat server"**. Alamat yang diisi disimpan lokal di HP. Tautan ini bukan fitur Mode Demo, karena produk nyata pun perlu cara mengganti server. Saat gladi dan UAS, IP laptop dibaca lalu diisi lewat tautan itu.

## Considered Options

- **Satu instance HTTPS publik (ADR-0008):** ditolak. Butuh internet di ruang ujian, biaya, dan waktu penyiapan yang tidak dinilai.
- **Sertifikat lokal (mkcert):** CA harus dipasang di setiap HP, dan aplikasi untuk API 24+ tidak memercayai CA pengguna tanpa perubahan `network_security_config`. Peluang gagal saat gladi terlalu besar.
- **Cleartext hanya untuk alamat LAN:** tidak bisa dibuat. `network_security_config` hanya menerima nama domain atau IP persis, tanpa rentang CIDR, padahal IP di hotspot berasal dari DHCP. Membatasinya lewat flavor Gradle berarti dua APK.
- **IP statis laptop atau penemuan mDNS:** Android 11+ mengacak subnet hotspot, dan mDNS rapuh di hotspot HP. Mengisi alamat secara manual lebih bisa diandalkan.

## Konsekuensi

- Lalu lintas di jaringan lokal **tidak terenkripsi**, termasuk kata sandi saat login. Risiko ini diterima untuk prototipe di jaringan tertutup tanpa internet. **Sebelum dipakai di luar demo, cleartext wajib dihapus dan server dipasang di balik HTTPS.**
- README punya bagian "Menjalankan demo UAS tanpa internet" (tiket 46).
- Mode Demo (`DEMO_MODE=true`) tidak berubah.
