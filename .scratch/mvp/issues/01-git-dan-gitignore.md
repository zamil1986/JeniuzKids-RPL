# 01 — Inisialisasi git dan `.gitignore` (termasuk K-6)

Status: done (7da87f3)
Blocked by: —
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil

## Yang dibangun
Repo berada di bawah git pada branch `main`. Ada satu `.gitignore` di root yang mengecualikan:
- artefak Dart/Flutter (`.dart_tool/`, `build/`, `.flutter-plugins*`, `pubspec_overrides.yaml` lokal);
- `node_modules/` dan `.env`;
- `.claude/settings.local.json` dan `.impeccable/hook.cache.json`;
- dari `Dokumen Proyek RPL/`: `*_catatan.*`, `Instructions/`, `*.zip`, dan `*.docx` (default K-6).

Jangan buat commit. Commit pertama dibuat manusia (tiket 09).

## Kriteria penerimaan
- [x] `git status` menunjukkan repo di branch `main`.
- [x] Setelah `git add -A --dry-run`, tidak ada berkas `*_catatan.*`, `Instructions/`, `*.zip`, `.docx`, `.env`, `node_modules`, maupun cache lokal yang ikut.
- [x] Sumber `sumber-g1/` dan `sumber-g2/` (selain `node_modules`) serta PDF G1 v2, G2 v1, dan P05 kelompok tetap ikut.

## Comments

**2026-12-09 (agen):** Repo ternyata sudah di bawah git sebelum tiket ini dikerjakan: commit `b939297 initial repo` sudah ada dan sudah di-push ke `origin/main`. Commit itu ikut memuat berkas K-6 (`*_catatan.*`, `Instructions/`, `*.zip`, `*.docx`), `sumber-g2/node_modules/`, `packages/tampilan/.dart_tool/`, dan `.impeccable/hook.cache.json`. `.gitignore` sudah dibuat, dan 253 berkas itu sudah dikeluarkan dari indeks dengan `git rm --cached`, jadi berkasnya tetap ada di disk. **Berkas itu masih ada di riwayat `b939297`.** Sebelum repo dijadikan publik (tiket 09), riwayatnya perlu ditulis ulang, atau repo dibuat ulang dari commit yang bersih. Keputusan ini ada di tangan koordinator.

**2026-12-24 (agen):** Repo ini salinan dengan riwayat yang sudah dibersihkan (tiket 09). Berkas K-6, `catatan.mjs`, dan PDF P05 sudah tidak ada di riwayat. Hash di komentar sebelumnya menunjuk ke repo arsip.
