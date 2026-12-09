// Membangkitkan class, component, dan deployment diagram dari isi/oo.mjs agar nama selalu sama dengan kamus model.
// Sequence, activity, dan state machine ditulis tangan lalu diperiksa periksa.mjs. Jalankan: node gen-diagram.mjs
import { writeFileSync } from 'node:fs';
import { kelas, relasi, enumerasi, komponen, node } from './isi/oo.mjs';

// Diagram tinggal di folder `diagram/g2` di root repo.
const DIAGRAM = '../../diagram/g2';

const KEPALA = `skinparam dpi 150
skinparam defaultFontName Helvetica
skinparam defaultFontSize 13
skinparam shadowing false
skinparam classAttributeIconSize 0
skinparam class {
  BackgroundColor #FFFFFF
  BorderColor #333333
  ArrowColor #333333
}
skinparam stereotypeCBackgroundColor #DEEAF6
hide empty members
hide <<rujukan>> members
hide <<rujukan>> circle
`;

const enumDi = { a: ['StatusBelajar', 'StatusKeanggotaan', 'StatusPersetujuan'], b: [], d: ['StatusSesi', 'KeputusanAsesmen'], c: ['KeputusanItem'] };
const judul = { a: '6-2-kelas-akun-siswa', b: '6-1-kelas-materi-latihan', d: '6-3-kelas-asesmen', c: '6-4-kelas-kebijakan' };
const arah = { a: 'top to bottom direction', b: 'left to right direction', d: 'left to right direction', c: 'left to right direction' };

// Di gambar, tipe parameter dihilangkan agar diagram terbaca di A4; signatur lengkap ada di isi/oo.mjs.
const ringkas = (o) => o.replace(/\(([^)]*)\)/, (_, p) => '(' + p.split(/,\s*(?![^<]*>)/).map((x) => x.split(':')[0].trim()).filter(Boolean).join(', ') + ')');
function blokKelas(k) {
  const kata = k.abstrak ? 'abstract class' : 'class';
  const st = k.kebijakan ? ' <<kebijakan>>' : (k.komponen === 'mobile' ? ' <<apps/mobile>>' : '');
  return `${kata} ${k.nama}${st} {\n${k.atribut.map((a) => '  ' + a).join('\n')}${k.atribut.length ? '\n  --\n' : ''}${k.operasi.map((o) => '  ' + ringkas(o).replace('+{static} ', '{static} +')).join('\n')}\n}`;
}

for (const g of ['a', 'b', 'd', 'c']) {
  const milik = kelas.filter((k) => k.gambar === g).map((k) => k.nama);
  const urut = { a: 1, b: 2, d: 3, c: 4 };
  const gbr = (n) => kelas.find((k) => k.nama === n).gambar;
  // Relasi lintas diagram hanya digambar di diagram dengan huruf terbesar, agar diagram (a) tetap ramping.
  const relG = relasi.filter(([d, , , , k]) => (milik.includes(d) || milik.includes(k)) && [gbr(d), gbr(k)].sort((x, y) => urut[x] - urut[y]).at(-1) === g);
  const rujukan = new Set();
  for (const [d, , , , k] of relG) for (const x of [d, k]) if (!milik.includes(x)) rujukan.add(x);
  const baris = [];
  for (const k of kelas.filter((x) => x.gambar === g)) baris.push(blokKelas(k));
  for (const r of rujukan) baris.push(`class ${r} <<rujukan>>`);
  for (const e of enumDi[g]) baris.push(`enum ${e} {\n${enumerasi[e].map((v) => '  ' + v).join('\n')}\n}`);
  for (const k of kelas.filter((x) => x.gambar === g && x.induk)) baris.push(`${k.induk} <|-- ${k.nama}`);
  for (const [d, kd, j, kk, k, l] of relG) baris.push(`${d} "${kd}" ${j} "${kk}" ${k}${l ? ` : ${l}` : ''}`);
  if (g === 'c') {
    // Dependensi kebijakan → kelas yang dibaca/dihasilkan
    const dep = {
      KebijakanProgres: ['StatusBabSiswa'], PenilaiAsesmenAwal: ['ObservasiLisan', 'Level', 'KebijakanProgres'], PenilaiAsesmenUlang: ['Soal', 'ObservasiLisan', 'KeputusanAsesmen', 'KebijakanProgres'],
      PenerbitToken: ['SesiAsesmenUlang'], OtorisasiItemSinkron: ['Akun', 'PercobaanLatihan', 'PersetujuanWali', 'KeputusanItem'], ValidatorMateri: ['Bab', 'Soal'],
    };
    const sudah = new Set(rujukan);
    for (const [k, xs] of Object.entries(dep)) for (const x of xs) {
      if (!milik.includes(x) && !sudah.has(x) && !enumDi.c.includes(x) && !milik.includes(x)) { baris.push(`class ${x} <<rujukan>>`); sudah.add(x); }
      baris.push(`${k} ..> ${x}`);
    }
    baris.push('Siswa ..> KebijakanProgres : hitungUlangStatus');
    if (!sudah.has('Siswa')) baris.unshift('class Siswa <<rujukan>>');
  }
  if (g === 'a') baris.push('Siswa --> StatusBelajar', 'Siswa --> StatusKeanggotaan', 'PersetujuanWali --> StatusPersetujuan');
  if (g === 'd') baris.push('SesiAsesmenUlang --> StatusSesi', 'RiwayatAsesmen --> KeputusanAsesmen');
  writeFileSync(`${DIAGRAM}/${judul[g]}.puml`, `@startuml ${judul[g]}\n${KEPALA}${arah[g]}\n${baris.join('\n')}\n@enduml\n`);
}

// ---------- Component diagram
const nomorKomp = (id) => komponen.find((k) => k.id === id);
const kompBaris = [];
for (const k of komponen) {
  const isi = kelas.filter((c) => c.komponen === k.id).map((c) => c.nama);
  const ket = isi.length ? `\\n<size:9>${isi.length > 8 ? isi.length + ' kelas domain (CLS-01..28 kecuali 15–16)' : isi.join(', ')}</size>` : '';
  kompBaris.push(`component "${k.nama}\\n<size:9>${k.jenis}</size>${ket}" as ${k.id}`);
  for (const a of k.antarmuka) kompBaris.push(`interface ${a}`, `${k.id} -- ${a}`);
}
for (const k of komponen) for (const b of k.butuh) kompBaris.push(`${k.id} ..> ${b} : <<use>>`);
writeFileSync(`${DIAGRAM}/6-16-komponen.puml`, `@startuml 6-16-komponen\nskinparam dpi 150\nskinparam defaultFontName Helvetica\nskinparam shadowing false\nskinparam componentStyle uml2\nskinparam component {\n BackgroundColor #FFFFFF\n BorderColor #333333\n}\nskinparam interface {\n BackgroundColor #DEEAF6\n}\nleft to right direction\n${kompBaris.join('\n')}\nnote bottom of server\n  Kelompok endpoint (IEndpointRpc):\n  akun, rombelPdp, materiPaket,\n  sinkronisasi, asesmen, pelaporan\nend note\n@enduml\n`);

// ---------- Deployment diagram
const pendek = { hp: 'HP Bersama\\n(Android 8+, RAM ≥ 2 GB)', tablet: 'Perangkat Kelas\\n(gawai Android sekolah)', peramban: 'Peramban guru/kepsek\\n(HP atau laptop)', laptop: 'Laptop kelompok\\n«docker compose»' };
const depBaris = [];
for (const n of node) {
  depBaris.push(`node "${pendek[n.id]}" as ${n.id} {`);
  for (const [i, a] of n.artefak.entries()) depBaris.push(`  artifact "${a}" as ${n.id}_a${i}`);
  for (let i = 1; i < n.artefak.length; i++) depBaris.push(`  ${n.id}_a${i - 1} -[hidden]down- ${n.id}_a${i}`);
  depBaris.push('}');
  depBaris.push(`note bottom of ${n.id}\n  ${n.komponen.map((c) => nomorKomp(c).nama).join('\n  ')}\nend note`);
}
depBaris.push(
  'hp -[hidden]right- tablet', 'tablet -[hidden]right- peramban',
  'hp --> laptop : HTTP(S) RPC :8080\\nWi-Fi/hotspot lokal;\\nboleh putus berhari-hari',
  'tablet --> laptop : HTTP(S) RPC :8080\\nwajib online\\nsaat asesmen ulang',
  'peramban --> laptop : HTTP(S) :8082 (bundel web)\\n+ RPC :8080',
  'laptop_a0 ..> laptop_a1 : TCP 5432',
);
writeFileSync(`${DIAGRAM}/6-17-deployment.puml`, `@startuml 6-17-deployment\nskinparam dpi 150\nskinparam defaultFontName Helvetica\nskinparam defaultFontSize 13\nskinparam shadowing false\nskinparam node {\n BackgroundColor #FFFFFF\n BorderColor #333333\n}\nskinparam artifact {\n BackgroundColor #DEEAF6\n}\nskinparam note {\n BackgroundColor #F5F5F5\n BorderColor #999999\n}\ntop to bottom direction\n${depBaris.join('\n')}\n@enduml\n`);
console.log('Diagram struktural dibangkitkan.');
