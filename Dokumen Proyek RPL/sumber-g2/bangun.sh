#!/bin/sh
# Membangun G2 dari nol: diagram → periksa konsistensi → .docx → PDF → nomor daftar isi → .docx + PDF final.
set -e
cd "$(dirname "$0")"
LO_PROFIL="${LO_PROFIL:-$TMPDIR/cerimut-lo}"
# Diagram tinggal di folder `diagram/g2` di root repo.
DIAGRAM=../../diagram/g2
DOC=../RPL20251_UG1_Cerimut_G2_v1
command -v soffice >/dev/null || { echo "LibreOffice (soffice) tidak terpasang"; exit 1; }
konversi() { soffice -env:UserInstallation="file://$LO_PROFIL" --headless --convert-to pdf --outdir .. $DOC.docx >/dev/null 2>&1; }

node gen-diagram.mjs
node periksa.mjs
plantuml -tpng -o png "$DIAGRAM"/6-*.puml
rm -f halaman.json lebar-toc.json
node build.mjs && konversi
swift alat/teks-halaman.swift $DOC.pdf > halaman-teks.json
node hitung-halaman.mjs >/dev/null
swift alat/lebar-teks.swift daftar-isi.json > lebar-toc.json
node build.mjs && konversi
swift alat/teks-halaman.swift $DOC.pdf > halaman-teks.json
node hitung-halaman.mjs
