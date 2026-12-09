// Membaca halaman-teks.json (dari PDF), menulis halaman.json untuk daftar isi,
// dan melaporkan jumlah halaman isi (BAB 0 s.d. sebelum Lampiran A). Batas G1: 25.
import { readFileSync, writeFileSync } from 'node:fs';
const hal = JSON.parse(readFileSync('halaman-teks.json', 'utf8')).map((t) => t.replace(/\s+/g, ' ').trim().replace(/^[0-9ivxl]+ /, ''));
const daftarIsi = JSON.parse(readFileSync('daftar-isi.json', 'utf8'));
const awal = hal.findIndex((t, i) => i > 0 && t.startsWith('BAB 0'));
if (awal < 0) throw new Error('Halaman BAB 0 tidak ditemukan');
const hasil = {};
let mulai = awal;
for (const e of daftarIsi) {
  const i = hal.findIndex((t, k) => k >= mulai && t.includes(e.cari));
  if (i >= 0) { hasil[e.cari] = String(i - awal + 1); mulai = i; }
}
writeFileSync('halaman.json', JSON.stringify(hasil, null, 1));
const lampiran = hal.findIndex((t, k) => k > awal && t.startsWith('LAMPIRAN A'));
const isi = lampiran - awal;
console.log(`Total halaman PDF: ${hal.length}; halaman isi (Bab 0–10): ${isi}; batas 25 → ${isi <= 25 ? 'OK' : 'LEBIH ' + (isi - 25)}`);
for (const e of daftarIsi.filter((x) => x.level === 1)) console.log(`  ${hasil[e.cari] ?? '?'}\t${e.teks}`);
