# Palet warna setelah ada logo dan maskot JeniuzKids

Status: **diterima** (2026-11-19). Opsi C dipilih. Menggantikan nilai warna di [ADR-0007](0007-design-system-dan-packages-tampilan.md); aturan semantiknya tetap.

Tim sudah membuat logo dan maskot JeniuzKids (rujukan di `packages/tampilan/assets/maskot/`). Palet keduanya tidak sama dengan palet design system saat ini:

| | Logo dan maskot | Token sekarang (ADR-0007) |
|---|---|---|
| Latar | putih | kertas krem `#fbf6ec` |
| Teks | – | tinta cokelat `#2b2118` |
| Merek / aksi | biru `#3CA8D2` + hijau `#7EB454` | bata/terakota `#9c3f1e` |
| Maskot | kapibara cokelat, pipi merah muda, buku biru tua | – |

Kedua warna logo gagal uji kontras. Biru `#3CA8D2` hanya 2,7:1 terhadap putih, dan hijau `#7EB454` hanya 2,5:1. Keduanya di bawah 4,5:1 (teks) dan 3:1 (ikon/tepi). Jadi, apa pun opsi yang dipilih, **warna logo tidak bisa dipakai apa adanya untuk teks, tombol, atau status**.

Pertanyaannya: apakah palet aplikasi berubah mengikuti logo, dan seberapa jauh?

## Opsi

### A. Pertahankan palet hangat; biru-hijau hanya untuk logo dan ilustrasi

Token tidak berubah. Biru dan hijau logo hanya muncul di wordmark, ikon aplikasi, splash, dan ilustrasi maskot.

- (+) Tidak ada pekerjaan ulang. Semua aturan dan uji kontras ADR-0007 tetap sah.
- (+) Maskot cokelat cocok dengan kertas krem dan tinta cokelat. Logo justru menonjol karena berbeda dari latar.
- (−) Merek dan UI terasa seperti dua identitas: logo biru-hijau, tetapi tombol berwarna bata.

### B. Hibrida: aksi utama memakai biru logo yang digelapkan, latar dan tinta hangat tetap

- `warna-aksi` → biru gelap turunan logo, mis. `#1F6B88` (5,97:1 vs putih, 5,54:1 vs kertas). Teks putih di atasnya lolos.
- `warna-bab-tuntas` boleh disesuaikan ke hijau logo yang digelapkan, mis. `#4B6D30` (5,95:1 vs putih), agar "Kids" hijau = tuntas.
- **Bentrok yang harus diselesaikan:** `warna-bab-siap` sekarang biru `#2c5f8a`, terlalu mirip aksi biru baru. Bab Siap perlu warna lain (mis. teal atau abu kebiruan) dan wajib diuji kontras lagi.
- (+) UI terasa satu keluarga dengan logo, dan maskot cokelat tetap cocok dengan latar krem.
- (−) Perlu ubah token, uji ulang kontras semua pasangan, dan ubah artifact Design System.

### C. Ganti palet penuh: latar putih/biru muda, aksi biru, aksen hijau

Seluruh nuansa hangat diganti nuansa sejuk mengikuti logo.

- (+) Identitas paling seragam dengan logo.
- (−) Pekerjaan ulang terbesar: semua token, kontras, dan contoh layar.
- (−) Latar putih terang lebih silau di luar ruangan, padahal ADR-0007 memilih krem untuk HP murah di luar ruangan.
- (−) Maskot cokelat kurang serasi dengan latar biru muda.

## Yang tidak berubah di opsi mana pun

- Merah tetap hanya untuk galat sistem dan Anonimkan.
- Status tetap warna + ikon + label. Level dan kompetensi tetap tanpa warna.
- Warna logo asli (`#3CA8D2`, `#7EB454`) tidak pernah dipakai untuk teks atau status.
- Maskot bukan pengganti ikon status. Maskot hanya ilustrasi pelengkap.

## Keputusan

**Opsi C: palet diganti penuh ke nuansa sejuk turunan logo** (2026-11-19). Tim ingin aplikasi, logo, dan maskot terasa satu identitas.

Untuk menjawab kekurangan Opsi C:

- **Silau di luar ruangan:** latar `kertas` dibuat putih kebiruan `#F4F9FB`, bukan putih murni.
- **Maskot cokelat:** kapibara menjadi aksen hangat di atas latar sejuk, bukan bagian dari palet UI.

| Token | Lama | Baru | Uji |
|---|---|---|---|
| kertas | `#FBF6EC` | `#F4F9FB` | – |
| permukaan | `#FFFFFF` | tetap | – |
| permukaanRedup | `#F3EBDD` | `#E6F1F6` | – |
| garis | `#E2D6C3` | `#CFE0E8` | – |
| garisKuat | `#7F705E` | `#5F7884` | 4,39 vs kertas (≥ 3) |
| tinta | `#2B2118` | `#14303C` | 13,0 vs kertas |
| tintaLembut | `#5C4F42` | `#3F5966` | 7,0 vs kertas |
| aksi | `#9C3F1E` | `#1F6B88` (biru logo digelapkan) | putih di atasnya 5,97 |
| aksiTekan | `#7F3216` | `#17546B` | putih di atasnya 8,34 |
| aksiLembut | `#F6E3D9` | `#DCEDF5` | aksi di atasnya 4,97 |
| babTuntas | `#2F6B3A` | `#3E6B2A` (hijau logo digelapkan) | 5,36 di lembutnya |
| babTuntasLembut | `#E3F0E1` | `#E4F1DA` | – |
| babSiap | `#2C5F8A` | `#2D4F8F` (nila) | 6,57 di lembutnya |
| babSiapLembut | `#E2ECF5` | `#E3E9F6` | – |
| offline / offlineLembut | `#6B6157` / `#EEEAE4` | `#56646B` / `#E7ECEE` | 5,14 |
| demo / demoGaris / padaDemo | `#2B2118` / `#4A3D30` / `#FBF6EC` | `#14303C` / `#2E4A57` / `#F4F9FB` | 13,0 |
| Wajib Ulang, pendampingan, galat | – | tetap | – |

Semua pasangan diuji di `packages/tampilan/test/kontras_test.dart`.

**Risiko yang diterima:** aksi (biru) dan Bab Siap (nila) hanya beda rona. Hal ini dapat diterima karena status selalu tampil dengan ikon + label. Selain itu, tombol aksi berbentuk tombol penuh, sedangkan Bab Siap berbentuk lencana/kartu berlatar lembut.

Lingkaran latar avatar ikut memakai warna lembut baru. Warna ilustrasi hewan dan maskot tidak berubah.
