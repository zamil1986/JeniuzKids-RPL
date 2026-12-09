// Pemeriksa konsistensi lima pasangan diagram G2 (Bab 12): membaca isi/oo.mjs dan berkas .puml.
// Jalankan: node periksa.mjs   → mencetak temuan; keluar dengan kode 1 bila ada pelanggaran.
import { readFileSync, readdirSync } from 'node:fs';
import { kelas, enumerasi, komponen, endpoint, layar, node } from './isi/oo.mjs';
import { langkahAktivitas } from './isi/validasi.mjs';

const temuan = [];
const catat = (pasangan, pesan) => temuan.push(`[${pasangan}] ${pesan}`);
const namaOp = (o) => o.replace(/^[+\-#~]?(\{static\}\s*)?[+]?/, '').split('(')[0].trim();
const kelasByNama = Object.fromEntries(kelas.map((k) => [k.nama, k]));
function opKelas(nama) {
  const k = kelasByNama[nama]; if (!k) return null;
  const ops = k.operasi.map(namaOp);
  return k.induk ? [...ops, ...opKelas(k.induk)] : ops;
}
// Diagram tinggal di folder `diagram/g2` di root repo.
const DIAGRAM = '../../diagram/g2';
const berkas = readdirSync(DIAGRAM).filter((f) => f.endsWith('.puml'));
const baca = (f) => readFileSync(`${DIAGRAM}/${f}`, 'utf8');

// ---------- Class ↔ Sequence
const muncul = new Set();
const seq = berkas.filter((f) => f.includes('-seq-'));
for (const f of seq) {
  const teks = baca(f);
  const tipe = {};
  for (const m of teks.matchAll(/^(participant|boundary|actor) "([^"]+)" as (\w+)/gm)) {
    const [, jenis, label, alias] = m;
    const bersih = label.replace(/\\n/g, ' ').replace(/\s+/g, ' ').trim();
    if (jenis === 'actor') { tipe[alias] = { jenis: 'aktor' }; continue; }
    if (bersih.includes(':')) {
      const kls = bersih.split(':')[1].split('|').map((x) => x.trim());
      for (const k of kls) { if (!kelasByNama[k]) catat('Class↔Sequence', `${f}: lifeline "${bersih}" memakai kelas ${k} yang tidak ada di class diagram`); else muncul.add(k); }
      tipe[alias] = { jenis: 'kelas', kls };
    } else {
      const n = bersih.replace(/\s/g, '');
      if (endpoint[n]) tipe[alias] = { jenis: 'endpoint', nama: n };
      else if (layar[n]) tipe[alias] = { jenis: 'layar' };
      else catat('Class↔Sequence', `${f}: lifeline "${bersih}" bukan kelas, endpoint, atau layar yang dikenal (lifeline "Sistem"?)`);
    }
  }
  for (const m of teks.matchAll(/^\s*(\w+) -> (\w+) : (.+)$/gm)) {
    const [, dari, ke, pesan] = m;
    const t = tipe[ke]; if (!t || dari === ke) continue;
    const op = pesan.split('(')[0].trim();
    if (t.jenis === 'kelas') {
      const ada = t.kls.some((k) => (opKelas(k) ?? []).includes(op));
      if (!ada) catat('Class↔Sequence', `${f}: pesan "${op}" ke ${t.kls.join('|')} tidak ada sebagai operasi di class diagram`);
    } else if (t.jenis === 'endpoint' && !endpoint[t.nama].includes(op)) {
      catat('Class↔Sequence', `${f}: ${t.nama}.${op} tidak ada di daftar endpoint PRD §8`);
    }
  }
}
// Operasi yang tidak dipanggil di sequence mana pun dan bukan pemicu state machine: tanggung jawab tanpa skenario.
const teksPerilaku = [...seq, ...berkas.filter((x) => x.includes('-state-'))].map(baca).join('\n');
for (const k of kelas) for (const o of k.operasi) {
  const op = namaOp(o);
  if (!new RegExp(`\\b${op}\\(`).test(teksPerilaku)) catat('Class↔Sequence', `operasi ${k.nama}.${op}() tidak dipakai di sequence/state mana pun`);
}
for (const k of kelas) if (!muncul.has(k.nama) && !k.abstrak) catat('Class↔Sequence', `kelas ${k.nama} tidak muncul di sequence mana pun`);

// ---------- State ↔ Class
const stateKe = { 'state-status-belajar': ['StatusBelajar', 'Siswa'], 'state-sesi': ['StatusSesi', 'SesiAsesmenUlang'], 'state-persetujuan': ['StatusPersetujuan', 'PersetujuanWali'] };
for (const f of berkas.filter((x) => x.includes('-state-'))) {
  const kunci = Object.keys(stateKe).find((k) => f.includes(k));
  const [en, pemilik] = stateKe[kunci];
  const teks = baca(f);
  const atributAda = kelasByNama[pemilik].atribut.some((a) => a.includes(`: ${en}`));
  if (!atributAda) catat('State↔Class', `${f}: kelas ${pemilik} tidak punya atribut bertipe ${en}`);
  const dipakai = new Set();
  const keluar = new Set();
  for (const m of teks.matchAll(/^(\[\*\]|\w+) --> (\[\*\]|\w+)(?: : (.+))?$/gm)) {
    const [, a, b, label] = m;
    for (const s of [a, b]) if (s !== '[*]') { dipakai.add(s); if (!enumerasi[en].includes(s)) catat('State↔Class', `${f}: state ${s} tidak ada di enum ${en}`); }
    if (a !== '[*]') keluar.add(a);
    if (!label && b !== '[*]') catat('State↔Class', `${f}: transisi ${a} → ${b} tanpa label pemicu`);
    if (label && !label.includes('[')) catat('State↔Class', `${f}: transisi ${a} → ${b} tanpa guard [..]`);
    if (label) {
      const op = label.split('(')[0].trim();
      const semua = kelas.flatMap((k) => k.operasi.map(namaOp));
      if (!semua.includes(op)) catat('State↔Class', `${f}: pemicu "${op}" bukan operasi kelas mana pun`);
    }
  }
  for (const v of enumerasi[en]) if (!dipakai.has(v)) catat('State↔Class', `${f}: nilai enum ${en}.${v} tidak bisa dicapai di state machine`);
  const akhir = [...teks.matchAll(/^(\w+) --> \[\*\]/gm)].map((m) => m[1]);
  for (const s of dipakai) if (!keluar.has(s) && !akhir.includes(s)) catat('State↔Class', `${f}: state buntu ${s}`);
}

// ---------- Sequence ↔ Activity
const akt = baca(berkas.find((f) => f.includes('aktivitas')));
const semuaSeq = Object.fromEntries(seq.map((f) => [f, baca(f)]));
for (const [langkah, idSeq, op] of langkahAktivitas) {
  if (!akt.includes(langkah)) catat('Sequence↔Activity', `langkah "${langkah}" tidak ada di activity diagram`);
  const f = seq.find((x) => x.startsWith(idSeq));
  if (!f || !semuaSeq[f].includes(`${op}(`)) catat('Sequence↔Activity', `langkah "${langkah}" tidak punya pesan ${op}() di ${idSeq}`);
}
const lajur = [...akt.matchAll(/^\|([^|]+)\|$/gm)].map((m) => m[1]);
const lajurSah = ['Pendamping', 'Siswa', 'Server JeniuzKids', 'Guru Kelas'];
for (const l of new Set(lajur)) if (!lajurSah.includes(l)) catat('Sequence↔Activity', `swimlane "${l}" bukan aktor use case`);

// ---------- Class ↔ Component
const idKomp = komponen.map((k) => k.id);
for (const k of kelas) if (!idKomp.includes(k.komponen)) catat('Class↔Component', `kelas ${k.nama} tidak berumah di komponen mana pun`);
for (const [n, k] of Object.entries(layar)) if (!idKomp.includes(k)) catat('Class↔Component', `layar ${n} tidak berumah di komponen`);
for (const k of komponen) for (const b of k.butuh) if (!komponen.some((x) => x.antarmuka.includes(b))) catat('Class↔Component', `antarmuka ${b} dibutuhkan ${k.nama} tetapi tidak disediakan`);

// ---------- Component ↔ Deployment
for (const k of komponen) if (!node.some((n) => n.komponen.includes(k.id))) catat('Component↔Deployment', `komponen ${k.nama} melayang: tidak di-deploy ke node mana pun`);

if (temuan.length) { console.log(temuan.join('\n')); console.log(`\n${temuan.length} temuan.`); process.exit(1); }
console.log('Lima pasangan konsisten: 0 temuan otomatis.');
