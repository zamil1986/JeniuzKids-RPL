# 04 — Skrip `periksa` di root (seam uji F0)

Status: ready-for-agent
Blocked by: 02, 03
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
Satu skrip bash/POSIX bernama `periksa` di root yang bisa dijalankan di macOS maupun Ubuntu. Urutannya:
1. `dart pub get` di root.
2. `dart analyze --fatal-infos` untuk seluruh workspace.
3. Untuk setiap anggota workspace yang punya folder `test/`: `flutter test` bila paket bergantung pada Flutter, `dart test` bila tidak. Paket tanpa `test/` dilewati dengan pesan.

Skrip berhenti di galat pertama, keluar dengan kode bukan nol, dan menyebut nama paket yang gagal. Daftar anggota dibaca dari `workspace:` di pubspec root, bukan ditulis tangan di skrip.

## Kriteria penerimaan
- [ ] `./periksa` keluar 0 di repo bersih.
- [ ] Uji manual sekali (tidak di-commit): sisipkan pelanggaran lint, lalu `periksa` merah. Buat satu test `tampilan` gagal, lalu `periksa` merah dan menyebut `tampilan`.
- [ ] `packages/domain` tanpa `test/` tidak membuat `periksa` merah.
