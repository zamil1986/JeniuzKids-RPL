// Meringkas keluaran `--reporter json` di folder argv[2] menjadi hasil-uji.json: suite → nama uji → hasil.
import { readdirSync, readFileSync, writeFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const sini = dirname(fileURLToPath(import.meta.url));
const git = (...a) => execFileSync('git', ['-C', sini, ...a], { encoding: 'utf8' }).trim();
const suite = {};
const selesai = [];
for (const f of readdirSync(process.argv[2]).filter((x) => x.endsWith('.json')).sort()) {
  const s = f.replace('.json', '').replace(/-\d+$/, '');
  suite[s] ??= {};
  const nama = {};
  let tuntas = false;
  for (const baris of readFileSync(join(process.argv[2], f), 'utf8').split('\n')) {
    if (!baris.startsWith('{')) continue;
    const e = JSON.parse(baris);
    if (e.type === 'testStart') nama[e.test.id] = e.test.name;
    if (e.type === 'done') tuntas = true;
    if (e.type !== 'testDone' || e.hidden) continue;
    const hasil = e.skipped ? 'dilewati' : e.result === 'success' ? 'lulus' : 'gagal';
    const n = nama[e.testID];
    // Nama yang sama di dua berkas: simpan hasil terburuk.
    (suite[s][n] ??= []).push(hasil);
  }
  if (!tuntas) throw new Error(`${f}: run tidak selesai`);
  selesai.push(f);
}
for (const s of ['domain', 'server', 'mobile', 'web', 'tampilan']) if (!suite[s]) throw new Error(`Suite ${s} tidak ada`);
const jumlah = {};
for (const [s, uji] of Object.entries(suite)) {
  const semua = Object.values(uji).flat();
  jumlah[s] = { total: semua.length, lulus: semua.filter((h) => h === 'lulus').length };
  for (const n of Object.keys(uji)) uji[n] = uji[n].find((h) => h !== 'lulus') ?? 'lulus';
}
const kotor = git('status', '--porcelain', '--', ':/packages', ':/apps', ':/jeniuzkids_server', ':/jeniuzkids_client').split('\n').filter(Boolean).map((x) => x.slice(3));
const hasil = { commit: git('rev-parse', '--short', 'HEAD'), belumDiCommit: kotor, tanggal: new Date().toLocaleDateString('sv-SE'), jumlah, suite };
writeFileSync(join(sini, 'hasil-uji.json'), `${JSON.stringify(hasil, null, 1)}\n`);
console.log(hasil.commit, hasil.tanggal, kotor.length ? `+ belum di-commit: ${kotor.join(', ')}` : '', jumlah);
