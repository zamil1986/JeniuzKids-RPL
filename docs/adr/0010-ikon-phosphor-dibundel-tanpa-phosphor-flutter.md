# Ikon Phosphor dibundel sendiri, tanpa paket `phosphor_flutter`

Status: diterima (2026-12-09). Menggantikan pilihan paket `phosphor_flutter` di [ADR-0008](0008-flutter-serverpod-semua-dart.md). Pilihan ikon Phosphor dari [ADR-0007](0007-design-system-dan-packages-tampilan.md) tetap berlaku.

Sejak Flutter 3.44, `IconData` menjadi kelas `final`, sehingga `phosphor_flutter` 2.1.0 (rilis terbaru) gagal dikompilasi karena `PhosphorIconData extends IconData`. Mesin tim dan CI dikunci ke Flutter 3.47.x. Di upstream, isu #64 dan #66 masih terbuka dan belum ada rilis perbaikan. Fork git dari pihak ketiga tidak kami pakai karena tidak terverifikasi dan bisa hilang.

Karena itu `packages/tampilan` membundel sendiri huruf ikon **Phosphor-Bold.ttf** dan **Phosphor-Fill.ttf** di `assets/ikon/`. Keduanya disalin dari `phosphor_flutter` 2.1.0 di pub.dev dengan lisensi MIT (`assets/ikon/LICENSE.txt`). `IkonJeniuzKids` mendeklarasikan `const IconData` dengan kode glyph dari paket yang sama, `fontFamily` `PhosphorBold`/`PhosphorFill`, dan `fontPackage: 'jeniuzkids_tampilan'`. Hanya dua gaya ini yang dibundel karena hanya keduanya yang dipakai. `test/ikon_test.dart` memastikan setiap ikon menunjuk huruf yang ada.

Konsekuensinya, menambah ikon berarti mencari kode glyph-nya di sumber Phosphor (`lib/src/phosphor_icons_bold.dart` atau `phosphor_icons_fill.dart` di phosphor_flutter 2.1.0, atau di situs Phosphor) lalu menambahkannya ke `IkonJeniuzKids` dan `IkonJeniuzKids.semua`. Jika upstream merilis versi yang kompatibel, kembali ke paket boleh dipertimbangkan lewat ADR baru.
