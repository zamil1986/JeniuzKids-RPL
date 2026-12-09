# 03 — Nunito TTF agar `flutter test` di `packages/tampilan` hijau

Status: ready-for-agent
Blocked by: 02
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura

## Yang dibangun
- Ganti berkas `.woff2` dengan Nunito variable TTF (`Nunito-VariableFont_wght.ttf`) dari repositori resmi Google Fonts, lisensi SIL OFL 1.1. Pubspec `tampilan` sudah menunjuk nama berkas ini.
- `OFL.txt` dipertahankan.
- Baris tentang huruf di README `tampilan` diperbarui dengan sumber dan versi/commit yang baru.

## Kriteria penerimaan
- [x] `flutter test` di `packages/tampilan` lulus, termasuk `kontras_test` dan `tema_test`.
- [x] Tidak ada lagi berkas `.woff2` di `assets/huruf/`.
- [x] Sumber huruf dan lisensinya tercatat di README paket.

## Comments

- 2026-12-09: Setelah TTF dipasang, `flutter test` masih gagal karena `phosphor_flutter` 2.1.0 tidak kompatibel dengan Flutter 3.44+ (`IconData` final). Atas keputusan pemilik, huruf ikon Phosphor dibundel sendiri (602782f, [ADR-0010](../../../docs/adr/0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md)). Uji `AvatarProfil` juga diperbaiki: inisial dikeluarkan dari semantik agar labelnya tetap "Avatar <hewan>".
