# jeniuzkids_tampilan

Paket Dart design system JeniuzKids untuk JeniuzKids (`apps/mobile`) dan JeniuzKids Sekolah (`apps/web`). Keputusannya tercatat di [ADR-0007](../../docs/adr/0007-design-system-dan-packages-tampilan.md) dan [ADR-0008](../../docs/adr/0008-flutter-serverpod-semua-dart.md). Palet sejuk turunan logo berasal dari [ADR-0009](../../docs/adr/0009-palet-dan-logo-maskot.md). Artifact **Design System CeRiMut** masih memakai palet lama.

Paket ini satu-satunya sumber warna, ukuran, huruf, ikon, dan avatar. Jangan menulis `Color(...)`, angka radius/ukuran, atau nama ikon Phosphor langsung di widget aplikasi.

## Isi

| Berkas | Isi |
|---|---|
| `lib/src/warna.dart` | `WarnaJeniuzKids`: warna tema Terang (kertas, permukaan, tinta, aksi, status bab, galat, …). |
| `lib/src/ukuran.dart` | `Ruang`, `TebalGaris`, `RadiusJeniuzKids`, `TargetSentuh` (anak 64, pendamping 48), `LebarIsi` (formulir, dasbor), `UkuranNumpad`. |
| `lib/src/teks.dart` | `TeksAnak` dan `TeksPendamping`: gaya teks Nunito per register. |
| `lib/src/tema.dart` | `temaJeniuzKids(Register)` dan `ThemeExtension` `RegisterTampilan` untuk register Anak/Pendamping. |
| `lib/src/ikon.dart` | `IkonJeniuzKids`: ikon Phosphor dengan nama domain (`tuntas`, `wajibUlang`, `audio`, …). Daftar lengkapnya di `IkonJeniuzKids.semua`. |
| `lib/src/status.dart` | `StatusJeniuzKids`: pasangan warna + ikon + label untuk setiap status. Daftar lengkapnya di `StatusJeniuzKids.semua`. |
| `lib/src/lencana.dart` | `Lencana(gaya, label)`: status siswa atau bab sebagai ikon + label berlatar lembut. |
| `lib/src/kartu_daftar.dart` | `KartuDaftar(children)`: kartu berisi baris-baris yang dipisah garis tipis. |
| `lib/src/numpad.dart` | `Numpad`: isian 4 angka untuk PIN Profil dan Token Sesi Asesmen, tombol ≥ 64 dp. |
| `lib/src/avatar.dart` | Daftar 12 `AvatarHewan` dan widget `AvatarProfil`. |
| `assets/avatar/` | 12 SVG hewan desa. Semuanya draf sampai disetujui tim. |
| `assets/huruf/` | `Nunito-VariableFont_wght.ttf`: Nunito variable (sumbu `wght`) versi 3.602, dari `ofl/nunito/Nunito[wght].ttf` di repositori [google/fonts](https://github.com/google/fonts/tree/604936664fd62c14271209b51f98e7f495dd1a3e/ofl/nunito) commit `6049366`. Lisensi SIL OFL 1.1 (`OFL.txt`). |
| `assets/ikon/` | `Phosphor-Bold.ttf` dan `Phosphor-Fill.ttf` dari `phosphor_flutter` 2.1.0 (pub.dev), lisensi MIT (`LICENSE.txt`). Dibundel sendiri karena paketnya tidak kompatibel dengan Flutter 3.44+ ([ADR-0010](../../docs/adr/0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md)). |
| `assets/maskot/` | Rujukan maskot kapibara dan logo JeniuzKids. Semuanya `draf: true`, belum ada aset final. Baca `assets/maskot/README.md`. |
| `test/` | Uji kontras warna, tema, ikon, lencana, kartu daftar, dan numpad. |

## Pemakaian

```dart
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

MaterialApp(theme: temaJeniuzKids(Register.anak), ...);

Icon(IkonJeniuzKids.tuntas, color: WarnaJeniuzKids.babTuntas);
```

Pakai register Anak untuk Layar 1 dan Layar 6, dan register Pendamping untuk layar lainnya.

## Aturan yang tidak boleh dilanggar

- Status selalu **warna + ikon + label**. Tidak ada status yang hanya berupa warna.
- **Merah (`WarnaJeniuzKids.galat`) hanya untuk galat sistem dan tombol Anonimkan.** Status siswa tidak pernah merah. Wajib Ulang/Remedial Bab memakai amber.
- Paling banyak satu tombol berwarna `aksi` per layar.
- Level dan kompetensi tidak diberi warna.
- Target sentuh di layar anak ≥ `TargetSentuh.anak` (64 dp), di layar pendamping ≥ `TargetSentuh.pendamping` (48 dp).
- Tanpa emoji di UI. Ikon hanya dari `IkonJeniuzKids`.
- Aplikasi v1 memakai tema Terang saja.

## Mengubah token

Ubah nilai di `lib/src/` lalu jalankan `flutter test`. Setiap warna baru wajib lolos uji kontras: teks ≥ 4,5:1 terhadap setiap latar yang disebut catatannya, tepi kontrol dan ikon ≥ 3:1.
