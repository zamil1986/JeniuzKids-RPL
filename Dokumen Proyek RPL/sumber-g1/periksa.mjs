// Uji aturan §5 Dokumen-Proyek-RPL terhadap data isi G1 v2. Jalankan: node periksa.mjs
import assert from 'node:assert/strict';
import { readFileSync, existsSync } from 'node:fs';
import { kebutuhan, revisi, metrik } from './isi/kebutuhan.mjs';
import { useCase, aktorUseCase, entitas, pspec } from './isi/model.mjs';
import { entitasLuar, proses, store, aliranLuar, aliranDalam, aliranDalamP5 } from './isi/dfd.mjs';
import { alasanArsitektur, peran, isiAkses, keamanan, endpoint } from './isi/desain.mjs';

// Diagram tinggal di folder `diagram/g1` di root repo.
const DIAGRAM = '../../diagram/g1';
const uji = [];
const t = (nama, fn) => uji.push([nama, fn]);
const sumber = readFileSync('sumber.md', 'utf8');

// ---- Bab 3
t('22 kebutuhan, ID format §3', () => {
  assert.equal(kebutuhan.length, 22);
  for (const r of kebutuhan) assert.match(r.id, /^REQ-[FND]\d{2}$/);
  assert.equal(new Set(kebutuhan.map((r) => r.id)).size, 22);
});
t('MoSCoW: Must ≤ 60% dan ringkasan 13/6/3', () => {
  const n = (p) => kebutuhan.filter((r) => r.prioritas === p).length;
  assert.deepEqual([n('Must'), n('Should'), n('Could')], [13, 6, 3]);
  assert.ok(n('Must') / kebutuhan.length <= 0.6);
});
t('tiap REQ punya asal KD/SH dan ≥ 2 kriteria, templat lengkap', () => {
  for (const r of kebutuhan) {
    assert.ok(r.asal.length >= 1, r.id);
    for (const a of r.asal) assert.match(a, /^(KD|SH)-\d{2}$/, r.id);
    assert.ok(r.kriteria.length >= 2, r.id);
    for (const k of ['nama', 'aktor', 'prioritas', 'alasan', 'prasyarat', 'masukan', 'proses', 'keluaran']) assert.ok(r[k], `${r.id}.${k}`);
  }
});
t('fungsional 6–10, NFR ≥ 4 di ≥ 3 kategori, ≥ 1 NFR 3T', () => {
  const f = kebutuhan.filter((r) => r.kategori === 'F');
  const nfr = kebutuhan.filter((r) => r.kategori === 'N');
  assert.ok(f.length >= 6 && f.length <= 10);
  assert.ok(nfr.length >= 4);
  assert.ok(new Set(nfr.map((r) => r.kategoriNfr.split(' (')[0])).size >= 3);
  assert.ok(nfr.some((r) => /3T/.test(r.kategoriNfr)));
});
t('REQ-D ≥ 2, tiap rujukan ada di sumber.md dan bukan TIDAK DITEMUKAN', () => {
  const d = kebutuhan.filter((r) => r.kategori === 'D');
  assert.ok(d.length >= 2);
  for (const r of d) {
    assert.ok(r.rujukan?.length, r.id);
    for (const s of r.rujukan) {
      const baris = sumber.split('\n').find((l) => l.startsWith(`| ${s} |`));
      assert.ok(baris, `${r.id} → ${s}`);
      assert.ok(!/TIDAK DITEMUKAN/.test(baris), `${r.id} → ${s} tidak terbukti`);
    }
  }
});
t('≥ 3 revisi beralasan; 3–5 metrik dengan REQ penghasil', () => {
  assert.ok(revisi.length >= 3);
  for (const r of revisi) assert.ok(r.sebelum && r.masalah && r.sesudah);
  assert.ok(metrik.length >= 3 && metrik.length <= 5);
  const ids = new Set(kebutuhan.map((r) => r.id));
  for (const m of metrik) { assert.ok(m.req.length >= 1); for (const x of m.req) assert.ok(ids.has(x), x); assert.ok(m.baseline); }
});

// ---- Bab 4
t('use case 6–10; tiap REQ-F ada di UC; aktor UC = entitas luar DFD', () => {
  assert.ok(useCase.length >= 6 && useCase.length <= 10);
  const diUc = new Set(useCase.flatMap((u) => u.req));
  for (const r of kebutuhan.filter((r) => r.kategori === 'F')) assert.ok(diUc.has(r.id), r.id);
  assert.deepEqual([...aktorUseCase].sort(), entitasLuar.map((e) => e.nama).sort());
});
t('balancing konteks ↔ level 1: tiap aliran luar ditangani proses yang ada', () => {
  const ids = new Set(proses.map((p) => p.id));
  for (const a of aliranLuar) assert.ok(ids.has(a.proses), a.id);
  for (const p of proses) assert.ok(aliranLuar.some((a) => a.proses === p.id), `${p.id} tanpa aliran luar`);
});
t('balancing level 1 ↔ level 2 P-5 (aliran luar & store)', () => {
  for (const a of aliranLuar.filter((a) => a.proses === 'P-5')) assert.match(a.sub ?? '', /^P-5\.\d$/, a.id);
  const kunci = (x) => `${x.store}|${x.arah}|${x.nama}`;
  const l1 = new Set(aliranDalam.filter((a) => a.proses === 'P-5').map(kunci));
  const l2 = new Set(aliranDalamP5.map(kunci));
  assert.deepEqual([...l1].sort(), [...l2].sort());
});
t('ERD 5–12 entitas; store ↔ entitas konsisten; tiap store dipakai', () => {
  assert.ok(entitas.length >= 5 && entitas.length <= 12);
  const e = new Set(entitas.map((x) => x.id));
  for (const s of store) { for (const x of s.entitas) assert.ok(e.has(x), x); assert.ok(aliranDalam.some((a) => a.store === s.id), s.id); }
  for (const x of entitas) assert.ok(store.some((s) => s.entitas.includes(x.id)), x.id);
});
t('PSPEC ≥ 3 dengan enam bagian, proses ada di DFD', () => {
  assert.ok(pspec.length >= 3);
  const ids = new Set([...proses.map((p) => p.id), 'P-5.1', 'P-5.2', 'P-5.3']);
  for (const p of pspec) {
    assert.ok(ids.has(p.proses), p.proses);
    for (const k of ['nama', 'input', 'output']) assert.ok(p[k]);
    for (const k of ['logika', 'aturan', 'galat']) assert.ok(p[k].length >= 2, `${p.proses}.${k}`);
  }
});

// ---- Bab 5
t('3–5 alasan arsitektur, tiap alasan menyebut REQ-N', () => {
  assert.ok(alasanArsitektur.length >= 3 && alasanArsitektur.length <= 5);
  for (const [, , req] of alasanArsitektur) assert.ok(req.some((r) => r.startsWith('REQ-N')));
});
t('matriks: baris = 5 peran, isi dari kosakata lihat/ubah/tidak boleh', () => {
  assert.equal(isiAkses.length, peran.length);
  for (const baris of isiAkses) for (const sel of baris) assert.match(sel, /^(Lihat|Ubah|Tidak boleh)/);
});
t('4 keputusan keamanan Bab 07; 3 endpoint dengan ≥ 2 galat', () => {
  assert.deepEqual(keamanan.map((k) => k.judul), ['Autentikasi & otorisasi', 'Kebijakan sandi & pembatasan laju', 'Perlindungan kelas serangan umum', 'Penyimpanan rahasia']);
  assert.equal(endpoint.length, 3);
  for (const e of endpoint) assert.ok(e.galat.length >= 2);
});
t('berkas sumber & PNG diagram ada (≥ 3 wireframe, tanpa login)', () => {
  const g = ['4-1-use-case', '4-2-flowmap-asis', '4-3-flowmap-tobe', '4-4-dfd-konteks', '4-5-dfd-level1', '4-6-dfd-level2-p5', '4-7-erd', '5-1-arsitektur', '5-2-wf-latihan-anak', '5-3-wf-dasbor-wali-tbm', '5-4-wf-dasbor-guru', '5-5-wf-panel-asesmen'];
  for (const n of g) { assert.ok(existsSync(`${DIAGRAM}/${n}.puml`), n); assert.ok(existsSync(`${DIAGRAM}/png/${n}.png`), n); }
  for (const n of g.filter((x) => x.includes('-wf-'))) assert.ok(!/login/i.test(readFileSync(`${DIAGRAM}/${n}.puml`, 'utf8')), n);
});

// ---- Teks terlarang (sisa v1)
t('tidak ada sisa istilah/angka v1 yang salah', () => {
  const semua = JSON.stringify([kebutuhan, revisi.filter((r) => !/v1/.test(r.sebelum)), metrik, useCase, entitas, pspec, keamanan, endpoint]);
  for (const pola of [/REQ-[FND]-\d/, /status_sinkron/, /PENDING_LOCAL/, /pin_akses_4digit/, /disahkan_oleh_id_guru/, /\[cite/, /72,00/]) assert.ok(!pola.test(semua), String(pola));
});

let gagal = 0;
for (const [nama, fn] of uji) {
  try { fn(); console.log('LULUS ', nama); } catch (e) { gagal++; console.log('GAGAL ', nama, '\n   ', e.message.split('\n')[0]); }
}
console.log(`\n${uji.length - gagal}/${uji.length} lulus`);
process.exit(gagal ? 1 : 0);
