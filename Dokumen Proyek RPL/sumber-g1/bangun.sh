#!/bin/sh
# Membangun G1 v2 dari nol: uji isi → render diagram → .docx → PDF → nomor halaman daftar isi → .docx + PDF final.
set -e
cd "$(dirname "$0")"
LO_PROFIL="${LO_PROFIL:-$TMPDIR/cerimut-lo}"
# Diagram tinggal di folder `diagram/g1` di root repo.
DIAGRAM=../../diagram/g1
# Tanpa LibreOffice: jalankan `node build.mjs`, unggah .docx ke Google Docs, ekspor PDF dari sana,
# lalu `swift alat/teks-halaman.swift <pdf> > halaman-teks.json && node hitung-halaman.mjs` untuk nomor daftar isi.
command -v soffice >/dev/null || { echo "LibreOffice (soffice) tidak terpasang — lihat komentar di bangun.sh"; exit 1; }
konversi() { soffice -env:UserInstallation="file://$LO_PROFIL" --headless --convert-to pdf --outdir .. ../RPL20251_UG1_Cerimut_G1_v2.docx >/dev/null 2>&1; }

node periksa.mjs
node gen-dfd.mjs
plantuml -tpng -Sdpi=150 -o png "$DIAGRAM"/*.puml
rm -f halaman.json
node build.mjs && konversi
swift alat/teks-halaman.swift ../RPL20251_UG1_Cerimut_G1_v2.pdf > halaman-teks.json
node hitung-halaman.mjs >/dev/null
swift alat/lebar-teks.swift daftar-isi.json > lebar-toc.json
node build.mjs && konversi
swift alat/teks-halaman.swift ../RPL20251_UG1_Cerimut_G1_v2.pdf > halaman-teks.json
node hitung-halaman.mjs
