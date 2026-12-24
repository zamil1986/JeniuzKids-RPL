# 28 — Kerangka JeniuzKids Sekolah (`apps/web`) dan login

Status: done (47f569c)
Blocked by: 23, 03
Fase: F5 JeniuzKids Sekolah · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §9 Layar 0 (versi web), §4; ADR-0008

## Yang dibangun
- Flutter web di workspace dengan Riverpod dan `jeniuzkids_client`, memakai tema register Pendamping dari `packages/tampilan`.
- Layar login: username/no. HP dan kata sandi, dengan pesan galat ramah untuk 403, 422, dan 429.
- Setelah login, navigasi menuju Dasbor Guru (Layar 3) atau Dasbor Kepala Sekolah (Layar 5). Untuk sementara kedua layar masih kosong.
- Akun peran lain ditolak dengan pesan "Akun ini dipakai di aplikasi JeniuzKids di HP".
- Logout tersedia, dan tata letak responsif untuk lebar HP.

## Kriteria penerimaan
- [x] Uji widget: login guru → Layar 3; login wali → pesan penolakan.
- [x] Tidak ada warna atau ukuran yang ditulis langsung di widget.
- [x] `./periksa` hijau.

## Comments

- Paket `apps/web` bernama `jeniuzkids_web`. Alamat server dari `--dart-define=ALAMAT_SERVER` (bawaan `http://localhost:8080/`).
- Token JWT hanya disimpan di memori tab (`ClientAuthSessionManager` dengan penyimpanan memori). Memuat ulang halaman berarti login lagi; penyimpanan di `localStorage` ditunda sampai dibutuhkan.
- Navigasi tanpa router: `AplikasiSekolah` memilih layar menurut `sesiProvider` (tanpa sesi → login, Guru Kelas → Layar 3, Kepala Sekolah → Layar 5). Akun peran lain langsung dikeluarkan lagi di klien.
- Pesan galat login dipetakan per kategori `GalatJeniuzKids` (403, 422, 429); galat lain dianggap gangguan jaringan.
- Token baru di `packages/tampilan`: `LebarIsi.formulir` (420) dan `LebarIsi.dasbor` (1200). Logout berupa tombol teks "Keluar" karena `IkonJeniuzKids` belum punya ikon keluar.
- `apps/web/test/nilai_visual_test.dart` menolak `Color(`, `Colors.`, `TextStyle(`, `fontSize`, dan angka selain 0/1 di kode widget.
- Sesi kini disimpan di `localStorage` peramban atas permintaan pengguna, agar memuat ulang halaman tidak mengeluarkan akun. Lewat `shared_preferences` (`SharedPreferencesAsync`) di balik antarmuka `PenyimpananSesi`; uji memakai `PenyimpananSesiMemori`. Disimpan: token JWT (kunci `jeniuzkids.token`, termasuk hasil refresh) dan profil (kunci `jeniuzkids.sesi`: peran, nama). Saat dibuka, token diperiksa ke server (`validateAuthentication`); bila ditolak, keduanya dihapus dan kembali ke login. Bila server tak terjangkau, sesi tersimpan tetap dipakai. Keluar menghapus keduanya. Trade-off: isi `localStorage` bisa dibaca skrip apa pun di origin yang sama (risiko XSS), jadi jangan pasang skrip pihak ketiga di JeniuzKids Sekolah.
