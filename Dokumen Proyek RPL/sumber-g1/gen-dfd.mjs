// Membangkitkan berkas sumber DFD (.puml) dari isi/dfd.mjs.
import { writeFileSync } from 'node:fs';
import { entitasLuar, proses, store, aliranLuar, aliranDalam, aliranAntarProses, subProsesP5, aliranDalamP5 } from './isi/dfd.mjs';

// Diagram tinggal di folder `diagram/g1` di root repo.
const DIAGRAM = '../../diagram/g1';

const kepala = (judul) => `@startuml
' ${judul} — dibangkitkan oleh gen-dfd.mjs dari isi/dfd.mjs (notasi Gane–Sarson)
skinparam defaultFontName "Times New Roman"
skinparam defaultFontSize 13
skinparam shadowing false
skinparam ArrowColor #333333
skinparam ArrowFontSize 11
skinparam rectangle {
  BorderColor #333333
}
skinparam rectangle<<proses>> {
  RoundCorner 28
  BackgroundColor #FFFFFF
}
skinparam rectangle<<entitas>> {
  BackgroundColor #EDEDED
  FontStyle bold
}
skinparam rectangle<<store>> {
  BackgroundColor #F7F7F7
  RoundCorner 0
}
hide stereotype
`;
const id = (s) => s.replace(/[^A-Za-z0-9]/g, '_');
const ent = (e) => `rectangle "${e.nama}" <<entitas>> as ${e.id}`;
const proc = (p) => `rectangle "${p.id}\\n${p.nama}" <<proses>> as ${id(p.id)}`;
const sto = (s) => `rectangle "${s.id} | ${s.nama}" <<store>> as ${s.id}`;

// Gabungkan beberapa aliran dengan pasangan simpul & arah sama menjadi satu panah berlabel ganda.
function panah(daftar) {
  const kel = new Map();
  for (const a of daftar) {
    const k = `${a.dari}->${a.ke}`;
    if (!kel.has(k)) kel.set(k, []);
    kel.get(k).push(a.nama);
  }
  return [...kel].map(([k, nama]) => {
    const [d, t] = k.split('->');
    return `${id(d)} --> ${id(t)} : ${nama.join('\\n')}`;
  }).join('\n');
}

// Konteks
{
  const sistem = 'rectangle "0\\nSistem JeniuzKids" <<proses>> as SISTEM';
  const daftar = aliranLuar.map((a) => ({ dari: a.dari, ke: a.ke, nama: a.nama }));
  writeFileSync(`${DIAGRAM}/4-4-dfd-konteks.puml`, `${kepala('DFD Konteks')}left to right direction
${entitasLuar.filter(e=>['GURU','KEPSEK'].includes(e.id)).map(ent).join('\n')}
${sistem}
${entitasLuar.filter(e=>!['GURU','KEPSEK'].includes(e.id)).map(ent).join('\n')}
${panah(daftar)}
@enduml
`);
}

// Panah proses↔store tanpa label (memindahkan rekaman utuh); baca+tulis digabung jadi dua arah.
function panahStore(daftar) {
  const kel = new Map();
  for (const a of daftar) {
    const k = `${a.proses}|${a.store}`;
    kel.set(k, (kel.get(k) || new Set()).add(a.arah));
  }
  return [...kel].map(([k, arah]) => {
    const [p, s] = k.split('|');
    if (arah.size === 2) return `${id(p)} <--> ${s}`;
    return arah.has('baca') ? `${s} --> ${id(p)}` : `${id(p)} --> ${s}`;
  }).join('\n');
}

// Level 1
{
  const luar = aliranLuar.map((a) => ({
    dari: a.dari === 'SISTEM' ? a.proses : a.dari,
    ke: a.ke === 'SISTEM' ? a.proses : a.ke,
    nama: a.id,
  }));
  const antar = aliranAntarProses.map((a) => ({ dari: a.dari, ke: a.ke, nama: a.nama }));
  writeFileSync(`${DIAGRAM}/4-5-dfd-level1.puml`, `${kepala('DFD Level 1')}skinparam nodesep 25
skinparam ranksep 45
${entitasLuar.map(ent).join('\n')}
${proses.map(proc).join('\n')}
${store.map(sto).join('\n')}
${panah([...luar, ...antar])}
${panahStore(aliranDalam)}
legend bottom
A01–A21 = aliran ke/dari entitas luar (Tabel F.1). Panah ke/dari D1–D10 = baca/tulis rekaman utuh (Tabel F.2).
endlegend
@enduml
`);
}

// Level 2 P-5
{
  const luar = aliranLuar.filter((a) => a.proses === 'P-5').map((a) => ({
    dari: a.dari === 'SISTEM' ? a.sub : a.dari,
    ke: a.ke === 'SISTEM' ? a.sub : a.ke,
    nama: `${a.id} ${a.nama}`,
  }));
  const dipakai = new Set(aliranDalamP5.map((a) => a.store));
  writeFileSync(`${DIAGRAM}/4-6-dfd-level2-p5.puml`, `${kepala('DFD Level 2 P-5')}skinparam nodesep 30
skinparam ranksep 50
${entitasLuar.filter(e=>['GURU','SISWA'].includes(e.id)).map(ent).join('\n')}
${subProsesP5.map(proc).join('\n')}
${store.filter(s=>dipakai.has(s.id)).map(sto).join('\n')}
${panah(luar)}
${panahStore(aliranDalamP5)}
@enduml
`);
}
console.log('DFD dibangkitkan');
