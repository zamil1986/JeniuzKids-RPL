# jeniuzkids_domain

Paket Dart murni untuk aturan bisnis JeniuzKids: progres, status bab, status belajar, nilai total, rekomendasi level, dan validasi istilah klinis. Server (`jeniuzkids_server`), JeniuzKids (`apps/mobile`), dan JeniuzKids Sekolah (`apps/web`) memanggil fungsi yang sama dari sini. Keputusannya tercatat di [ADR-0008](../../docs/adr/0008-flutter-serverpod-semua-dart.md), dan aturannya bersumber dari [PRD](../../docs/prd.md).

Saat ini paket masih kerangka. Aturan dan test tabelnya ditulis di F1.

## Larangan

Sesuai [CLAUDE.md](../../CLAUDE.md), kode di paket ini:

- tidak bergantung pada Flutter, Serverpod, database, atau jaringan;
- tidak memanggil `DateTime.now()`: waktu dioper sebagai argumen;
- hanya berisi fungsi murni, sehingga hasilnya sama di server dan di perangkat yang offline.

Dependensi yang boleh hanya paket Dart murni. `test` dan `lints` cukup sebagai dev dependency.
