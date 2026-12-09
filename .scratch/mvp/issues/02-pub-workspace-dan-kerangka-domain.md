# 02 — Pub workspace root dan kerangka `packages/domain`

Status: done (10c0bd4)
Blocked by: 01
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
- Pub workspace di root yang anggotanya hanya `packages/tampilan` dan `packages/domain`. Server dan kedua app ditambahkan oleh F2, F4, dan F5.
- Batas SDK mengikuti `tampilan` (Dart ^3.9). Setiap anggota memakai `resolution: workspace`. Lockfile per paket dihapus, sehingga hanya ada satu lockfile di root.
- Kerangka `packages/domain` dengan nama paket `jeniuzkids_domain`:
  - satu barrel publik `jeniuzkids_domain.dart`, tanpa aturan bisnis;
  - dependensi hanya Dart murni, dengan `test` sebagai dev dependency;
  - lint `lints` recommended;
  - README singkat yang merujuk ke larangan di CLAUDE.md (tanpa Serverpod, DB, jaringan, atau `DateTime.now()`).

## Kriteria penerimaan
- [x] `dart pub get` di root berhasil sekali jalan untuk kedua paket.
- [x] `packages/tampilan/pubspec.lock` sudah tidak ada, dan `pubspec.lock` root ada.
- [x] `dart analyze packages/domain` bersih.
- [x] `packages/domain` tidak bergantung pada Flutter maupun Serverpod.

## Comments

**2026-12-09 (agen):** `lints` terkunci di ^5.1.1, bukan versi mayor terbaru. Penyebabnya, `flutter_lints ^5` di `tampilan` mengunci `lints ^5` dalam resolusi workspace bersama, jadi keduanya harus dinaikkan bersama. Catatan untuk tiket 04: `dart analyze --fatal-infos` di seluruh workspace sudah merah karena kode lama, yaitu `unnecessary_import` `dart:ui` di `packages/tampilan/lib/src/teks.dart:1`. `flutter test` di `tampilan` masih gagal karena TTF belum ada (tiket 03).
