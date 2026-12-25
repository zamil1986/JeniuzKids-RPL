#!/bin/sh
# Membangun G3: periksa aturan → .docx → PDF → nomor daftar isi → .docx + PDF final.
# Pertama kali: npm ci. Status uji otomatis diperbarui lewat rekam-uji.sh, bukan di sini.
set -e
cd "$(dirname "$0")"
LO_PROFIL="${LO_PROFIL:-${TMPDIR:-/tmp}/cerimut-lo}"
DOC=../RPL20251_UG1_Cerimut_G3_v1
command -v soffice >/dev/null || { echo "LibreOffice (soffice) tidak terpasang"; exit 1; }
konversi() { soffice -env:UserInstallation="file://$LO_PROFIL" --headless --convert-to pdf --outdir .. $DOC.docx >/dev/null 2>&1; }

node periksa.mjs "$@"
rm -f halaman.json lebar-toc.json
node build.mjs && konversi
swift alat/teks-halaman.swift $DOC.pdf > halaman-teks.json
node hitung-halaman.mjs >/dev/null
swift alat/lebar-teks.swift daftar-isi.json > lebar-toc.json
node build.mjs && konversi
swift alat/teks-halaman.swift $DOC.pdf > halaman-teks.json
node hitung-halaman.mjs
