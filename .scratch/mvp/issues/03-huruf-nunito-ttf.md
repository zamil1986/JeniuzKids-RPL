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
- [ ] `flutter test` di `packages/tampilan` lulus, termasuk `kontras_test` dan `tema_test`.
- [ ] Tidak ada lagi berkas `.woff2` di `assets/huruf/`.
- [ ] Sumber huruf dan lisensinya tercatat di README paket.
