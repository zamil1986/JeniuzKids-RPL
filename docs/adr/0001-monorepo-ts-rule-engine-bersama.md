# Monorepo TypeScript dengan rule engine murni yang dipakai klien dan server

> **Status: digantikan sebagian oleh [ADR-0008](0008-flutter-serverpod-semua-dart.md) (2026-11-18).** Stack TypeScript/PWA diganti Dart (Flutter + Serverpod). Prinsip rule engine murni di `packages/domain` yang dipakai klien dan server tetap berlaku.

Aturan progres level, skor bab, remedial, dan nilai total harus dihitung di HP dalam keadaan offline, misalnya untuk bar "80% — kurang 1 bab". Aturan yang sama juga dihitung di server sebagai sumber kebenaran. Karena itu kami memakai satu monorepo TypeScript: `apps/mobile` (PWA React + Vite + Dexie + Workbox), `apps/api` (Fastify + PostgreSQL 16), dan `packages/domain`. `packages/domain` berisi fungsi murni tanpa I/O dan tanpa akses database. Dua pihak memakainya. Kode PSPEC di G1 yang mencampur logika dengan query DB sengaja tidak diikuti.

## Considered Options

- **Backend Go + sqlc**: ditolak karena rule engine harus ditulis dua kali dan dijaga lewat test bersama.
- **React Native Expo + SQLite**: ditolak karena demo ke dosen paling mudah lewat browser, dan PWA tetap bisa dibungkus Capacitor menjadi APK.
