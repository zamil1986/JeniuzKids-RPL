// Menggabungkan kasus uji dengan hasil yang direkam. Dipakai build.mjs dan periksa.mjs.
import { readFileSync, writeFileSync, existsSync } from 'node:fs';
import { kebutuhan } from '../../sumber-g1/isi/kebutuhan.mjs';
import { kasus as mentah, belumTercakup } from './kasus.mjs';

const baca = (n) => JSON.parse(readFileSync(new URL(`../${n}`, import.meta.url), 'utf8'));
export const hasilUji = baca('hasil-uji.json');

const jalurManual = new URL('../hasil-manual.json', import.meta.url);
const manual = existsSync(jalurManual) ? JSON.parse(readFileSync(jalurManual, 'utf8')) : {};
let berubah = false;
for (const k of mentah.filter((x) => !x.uji)) {
  if (!manual[k.id]) { manual[k.id] = { status: 'belum dijalankan', aktual: '', penguji: '', tanggal: '' }; berubah = true; }
}
if (berubah) writeFileSync(jalurManual, `${JSON.stringify(manual, null, 2)}\n`);
export const hasilManual = manual;

export const STATUS = ['lulus', 'gagal', 'belum dijalankan'];
const PAKET = { domain: ['packages/domain', 'dart'], server: ['jeniuzkids_server', 'dart'], mobile: ['apps/mobile', 'flutter'], web: ['apps/web', 'flutter'], tampilan: ['packages/tampilan', 'flutter'] };
const tgl = (iso) => new Date(`${iso}T00:00:00`).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' });

export const kasus = mentah.map((k) => {
  if (!k.uji) {
    const m = manual[k.id];
    const penguji = m.penguji || `rencana penguji: ${k.teknik.startsWith('uji NFR') ? 'In Sola Scriptura' : 'Naylla Aura Prastica'}`;
    return { ...k, status: m.status, aktual: m.aktual || '—', penguji: m.tanggal ? `${penguji}, ${m.tanggal}` : penguji };
  }
  const cocok = Object.entries(hasilUji.suite[k.uji.suite] ?? {}).filter(([n]) => n.includes(k.uji.nama));
  const status = !cocok.length ? 'belum dijalankan' : cocok.every(([, h]) => h === 'lulus') ? 'lulus' : 'gagal';
  const [folder, alat] = PAKET[k.uji.suite];
  return { ...k, cocok, status,
    langkah: [`Di folder \`${folder}\`, jalankan \`${alat} test --plain-name '${k.uji.nama.trim()}'\`.`],
    aktual: status === 'lulus' ? `Sesuai harapan (${cocok.length} uji lulus).` : status === 'gagal' ? 'Ada uji yang gagal; lihat hasil-uji.json.' : '—',
    penguji: `otomatis, ${tgl(hasilUji.tanggal)}, commit ${hasilUji.commit}${hasilUji.belumDiCommit.length ? ' dengan perubahan lokal' : ''}` };
});

// Status di aplikasi: "jalan" hanya bila semua kasus ujinya lulus dan tidak ada kriteria yang belum tercakup.
export const statusReq = Object.fromEntries(kebutuhan.map((r) => {
  const tc = kasus.filter((k) => k.req.includes(r.id));
  const alasan = [];
  if (tc.some((k) => k.status === 'gagal')) alasan.push('a');
  if (tc.some((k) => k.status === 'belum dijalankan')) alasan.push('b');
  if (belumTercakup[r.id]) alasan.push('c');
  const adaLulus = tc.some((k) => k.status === 'lulus');
  return [r.id, { status: !alasan.length && tc.length ? 'jalan' : adaLulus ? 'sebagian' : 'belum', alasan, tc: tc.map((k) => k.id) }];
}));

// ['TC-001','TC-002','TC-003','TC-009'] → 'TC-001–003, 009'
export function rentang(ids) {
  const n = ids.map((i) => Number(i.slice(3))).sort((a, b) => a - b);
  const p = (x) => String(x).padStart(3, '0');
  const grup = [];
  for (const x of n) { const g = grup.at(-1); if (g && x === g[1] + 1) g[1] = x; else grup.push([x, x]); }
  return `TC-${grup.map(([a, b]) => (a === b ? p(a) : b === a + 1 ? `${p(a)}, ${p(b)}` : `${p(a)}–${p(b)}`)).join(', ')}`;
}

const must = kebutuhan.filter((r) => r.prioritas === 'Must').map((r) => r.id);
const tcMust = kasus.filter((k) => k.req.some((r) => must.includes(r)));
export const ringkas = {
  must, tcMust,
  mustPunyaTc: must.filter((r) => kasus.some((k) => k.req.includes(r))).length,
  tcMustLulus: tcMust.filter((k) => k.status === 'lulus').length,
  negatif: kasus.filter((k) => k.gagal).length,
  otomatis: kasus.filter((k) => k.uji).length,
  lulus: kasus.filter((k) => k.status === 'lulus').length,
  gagal: kasus.filter((k) => k.status === 'gagal').length,
  belum: kasus.filter((k) => k.status === 'belum dijalankan').length,
  totalUji: Object.values(hasilUji.jumlah).reduce((a, j) => a + j.total, 0),
  totalUjiLulus: Object.values(hasilUji.jumlah).reduce((a, j) => a + j.lulus, 0),
};
