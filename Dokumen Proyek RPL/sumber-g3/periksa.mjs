// Memeriksa G3 terhadap ketentuan panduan §7. `node periksa.mjs` dipakai bangun.sh; `--final` juga menolak isian kosong, kecuali isianDitutup di isi/tim.mjs terisi.
import { kebutuhan } from '../sumber-g1/isi/kebutuhan.mjs';
import { kasus, hasilUji, hasilManual, STATUS, ringkas } from './isi/olah.mjs';
import * as tim from './isi/tim.mjs';

const salah = [];
const kosong = [];
const idReq = new Set(kebutuhan.map((r) => r.id));
const lihat = new Set();
for (const k of kasus) {
  if (!/^TC-\d{3}$/.test(k.id)) salah.push(`${k.id}: format ID`);
  if (lihat.has(k.id)) salah.push(`${k.id}: ID ganda`);
  lihat.add(k.id);
  for (const r of k.req) if (!idReq.has(r)) salah.push(`${k.id}: ${r} tidak ada di G1`);
  for (const f of ['level', 'teknik', 'judul', 'prasyarat', 'data', 'harapan']) if (!k[f]) salah.push(`${k.id}: ${f} kosong`);
  if (!k.langkah?.length) salah.push(`${k.id}: langkah kosong`);
  if (!['unit', 'integrasi', 'sistem'].includes(k.level)) salah.push(`${k.id}: level ${k.level}`);
  if (k.uji && !k.cocok.length) salah.push(`${k.id}: uji "${k.uji.nama}" tidak ada di hasil-uji.json`);
  if (k.uji && k.status !== 'lulus') salah.push(`${k.id}: uji otomatisnya ${k.status}`);
}
for (const [id, m] of Object.entries(hasilManual)) {
  if (!lihat.has(id)) salah.push(`${id}: ada di hasil-manual.json tetapi tidak di kasus.mjs`);
  if (!STATUS.includes(m.status)) salah.push(`${id}: status "${m.status}"`);
  if (m.status !== 'belum dijalankan' && (!m.aktual || !m.penguji || !m.tanggal)) salah.push(`${id}: "${m.status}" tanpa hasil aktual, penguji, atau tanggal`);
}
for (const r of ringkas.must) if (!kasus.some((k) => k.req.includes(r) && k.level === 'sistem')) salah.push(`${r}: tidak punya kasus uji sistem`);
for (const r of kebutuhan) if (!kasus.some((k) => k.req.includes(r.id))) salah.push(`${r.id}: tidak punya kasus uji`);
if (ringkas.negatif / kasus.length < 0.2) salah.push(`uji negatif ${ringkas.negatif}/${kasus.length} < 20%`);
for (let b = 1; b <= 8; b++) if (kasus.filter((k) => k.teknik === `decision table (baris ${b})`).length !== 1) salah.push(`decision table baris ${b} tidak punya tepat satu kasus uji`);

const { inspeksi, cacat, lingkungan, penolakanAI, reviewG2, pembagianDisetujui } = tim;
for (const [i, t] of inspeksi.temuan.entries()) {
  if (t.length !== 6 || t.some((x) => !x)) salah.push(`temuan inspeksi ${i + 1}: isian belum lengkap`);
  if (!['kritis', 'mayor', 'minor', 'saran'].includes(t[2])) salah.push(`temuan inspeksi ${i + 1}: kelas "${t[2]}"`);
}
if (inspeksi.temuan.length < 5) kosong.push(`inspeksi formal: ${inspeksi.temuan.length} dari minimal 5 temuan`);
if (!inspeksi.tanggal || !inspeksi.commit) kosong.push('inspeksi formal: tanggal dan commit');
if (!lingkungan.hpA || !lingkungan.hpB) kosong.push('lingkungan uji: tipe HP A dan HP B');
if (cacat.kritisMayorTerbuka === null) kosong.push('metrik 3: jumlah cacat terbuka');
if (hasilUji.belumDiCommit.length) kosong.push(`hasil uji direkam dengan perubahan yang belum di-commit: ${hasilUji.belumDiCommit.join(', ')}`);
if (!tim.ciHijau) kosong.push('metrik 4: CI di main belum hijau penuh');
if (!reviewG2.length) kosong.push('tindak lanjut Review G2');
if (!pembagianDisetujui) kosong.push('persetujuan tim atas pembagian kerja');
for (const [n, p] of Object.entries(penolakanAI)) if (!p) kosong.push(`keluaran AI yang ditolak: ${n}`);

console.log(`Kasus uji ${kasus.length} (${ringkas.lulus} lulus, ${ringkas.gagal} gagal, ${ringkas.belum} belum dijalankan); negatif ${ringkas.negatif} (${Math.round((ringkas.negatif / kasus.length) * 100)}%); REQ Must tercakup ${ringkas.mustPunyaTc}/${ringkas.must.length}`);
const belum = kasus.filter((k) => k.status === 'belum dijalankan').map((k) => k.id);
if (belum.length) console.log(`Belum dijalankan (boleh, asal ditulis jujur): ${belum.join(', ')}`);
if (kosong.length) console.log(`${tim.isianDitutup ? 'Ditulis "belum dilaksanakan"' : 'Masih kosong'} (${kosong.length}):\n  ${kosong.join('\n  ')}`);
if (salah.length) { console.error(`PELANGGARAN (${salah.length}):\n  ${salah.join('\n  ')}`); process.exit(1); }
if (process.argv.includes('--final') && kosong.length && !tim.isianDitutup) { console.error('Belum final: masih ada isian kosong.'); process.exit(1); }
console.log('periksa.mjs: tidak ada pelanggaran');
