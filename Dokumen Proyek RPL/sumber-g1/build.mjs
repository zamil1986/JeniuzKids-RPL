// Membangkitkan RPL20251_UG1_Cerimut_G1_v2.docx. Jalankan: node build.mjs
import { writeFileSync, readFileSync, existsSync } from 'node:fs';
import {
  Document, Packer, Paragraph, TextRun, AlignmentType, ImageRun, Footer, PageNumber, NumberFormat, PageBreak,
  TabStopType, LeaderType, HeadingLevel,
} from 'docx';
import { FONT, judulBab, judulTanpaNomor, subbab, subsubbab, paragraf, daftar, tabel, tabelLabel, gambar, gambarGrid, tabelPolos, runs } from './gaya.mjs';
import { kebutuhan, revisi, metrik } from './isi/kebutuhan.mjs';
import { useCase, entitas, kardinalitas, pspec } from './isi/model.mjs';
import { aliranLuar, store, entitasLuar } from './isi/dfd.mjs';
import { alasanArsitektur, peran, kolomAkses, isiAkses, keamanan, endpoint } from './isi/desain.mjs';

const KELUARAN = '../RPL20251_UG1_Cerimut_G1_v2.docx';
const halaman = existsSync('halaman.json') ? JSON.parse(readFileSync('halaman.json', 'utf8')) : {};
const daftarIsi = [];
// Diagram tinggal di folder `diagram/g1` di root repo.
const DIAGRAM = '../../diagram/g1';
const png = (n) => `${DIAGRAM}/png/${n}.png`;

// Pendaftar entri daftar isi
const bab = (r, j) => { daftarIsi.push({ level: 1, teks: `BAB ${r} ${j.toUpperCase()}`, cari: `BAB ${r}` }); return judulBab(r, j); };
const sub = (t) => { daftarIsi.push({ level: 2, teks: t, cari: t }); return subbab(t); };
const tanpaNomor = (t, pisah = true) => { daftarIsi.push({ level: 1, teks: t.toUpperCase(), cari: t.toUpperCase() }); return judulTanpaNomor(t, pisah); };

const nama = Object.fromEntries(kebutuhan.map((r) => [r.id, r]));

// ============================== SAMPUL ==============================
function sampul() {
  const p = (teks, opsi = {}) => new Paragraph({ alignment: AlignmentType.CENTER, spacing: { before: opsi.before ?? 0, after: opsi.after ?? 0, line: 300 },
    children: [new TextRun({ text: teks, bold: opsi.bold ?? true, font: FONT, size: opsi.size ?? 24 })] });
  const anggota = [
    ['Muhammad Zamil', 'A11.2025.16473'], ['Naylla Aura Prastica', 'A11.2025.16286'],
    ['In Sola Scriptura', 'A11.2025.16563'], ['Nadine Berliana Haty Imany', 'A11.2025.16285'],
  ];
  return [
    p('DOKUMEN PROYEK REKAYASA PERANGKAT LUNAK', { size: 28 }),
    p('G1 — KEBUTUHAN & MODEL TERSTRUKTUR', { size: 28, after: 160 }),
    p('CeRiMut: Aplikasi Asesmen, Pengelompokan Level (TaRL), dan Latihan', { size: 24, bold: false }),
    p('Literasi–Numerasi Anak SD Berbasis Offline-First', { size: 24, bold: false, after: 80 }),
    p('Versi 2.0 · 16 November 2026', { size: 22, bold: false, after: 300 }),
    new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 300 }, children: [new ImageRun({ type: 'png', data: readFileSync('aset/logo-udinus.png'), transformation: { width: 180, height: 188 } })] }),
    p('Kelompok CeRiMut (Kelas UG1):', { after: 80 }),
    tabelPolos(anggota.map(([n, nim], i) => [`**${i + 1}. ${n}**`, `**${nim}**`]), [5200, 2600], 24),
    p('Dosen Pengampu:', { before: 300 }),
    p('Fahri Firdausillah, S.Kom., M.Cs.', { after: 600 }),
    p('PROGRAM STUDI TEKNIK INFORMATIKA'), p('FAKULTAS ILMU KOMPUTER'), p('UNIVERSITAS DIAN NUSWANTORO'), p('SEMARANG'), p('2026'),
  ];
}

// ============================== DAFTAR ISI ==============================
// Titik-titik pengantar dihitung dari lebar teks Times New Roman 11 pt (alat/lebar-teks.swift),
// karena Google Docs tidak mendukung tab leader. Sel kiri 8088 DXA = 404 pt; sisakan 14 pt aman.
const lebarToc = existsSync('lebar-toc.json') ? JSON.parse(readFileSync('lebar-toc.json', 'utf8')) : null;
function titik(e) {
  if (!lebarToc || lebarToc.teks[e.teks] === undefined) return '';
  const pakai = lebarToc.teks[e.teks] + (e.level === 2 ? 2 * lebarToc.em : 0) + lebarToc.spasi;
  const n = Math.floor((404 - 4 - 14 - pakai) / lebarToc.titik);
  return n > 2 ? ' ' + '.'.repeat(n) : '';
}
function halamanDaftarIsi(entri) {
  return [
    new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 240 }, children: [new TextRun({ text: 'DAFTAR ISI', bold: true, font: FONT, size: 28 })] }),
    tabelPolos(entri.map((e) => {
      const kiri = `${e.level === 2 ? '\u2003\u2003' : ''}${e.teks}${titik(e)}`;
      const hal = halaman[e.cari] ?? '';
      return e.level === 1 ? [`**${kiri}**`, `**${hal}**`] : [kiri, hal];
    }), [8088, 700], 22, [AlignmentType.LEFT, AlignmentType.RIGHT]),
  ];
}

// ============================== BAB 0 ==============================
function bab0() {
  return [
    ...bab('0', 'Identitas, Riwayat Versi, dan Pembagian Kerja'),
    sub('0.1 Identitas dan Ruang Lingkup'),
    paragraf('CeRiMut (*Cerdas Ceria Bermutu*) menyambungkan satu siklus *Teaching at the Right Level* (TaRL) untuk Literasi Membaca dan Numerasi Dasar siswa SD di desa semi-rural: Asesmen Awal → Level → latihan bab *offline* di HP Bersama → sinkronisasi → Progres Level ≥ 85% → Asesmen Ulang bertoken → naik level atau Remedial Bab. Penggunanya Guru Kelas, Wali, Relawan TBM, dan Kepala Sekolah; siswa hadir sebagai Profil Anak tanpa akun. Lingkup tidak berubah dari P03/P05. Di luar lingkup: mata pelajaran lain, video *streaming*, *leaderboard*, email/nomor HP siswa, label diagnosis klinis, dan perpindahan rombel antar-tahun ajaran.'),
    sub('0.2 Riwayat Versi'),
    ...tabel('0.1', 'Riwayat versi dokumen', ['Versi', 'Tanggal', 'Gate', 'Ringkasan perubahan dan alasan', 'Dikerjakan oleh'], [
      ['0.1', '3 Okt 2026', 'P03', 'Sub-masalah, SOP ketuntasan 85%/80%, pembagian modul.', 'Seluruh anggota'],
      ['0.2', '17 Okt 2026', 'P05', 'Kajian domain lima aspek (KD-01..KD-27, SH-01..SH-07).', 'Seluruh anggota'],
      ['0.3', '19 Okt 2026', 'P05', 'Penutupan kekosongan P05 (KD-28, KD-29).', 'Seluruh anggota'],
      ['1.0–1.1', '20–21 Okt 2026', 'G1', '22 kebutuhan, model terstruktur, desain konseptual, matriks ketertelusuran.', 'Seluruh anggota'],
      ['2.0', '16 Nov 2026', 'G1 (revisi)', 'Diselaraskan dengan PRD v2 (ERD 11 entitas, Perangkat Kelas, nilai total 72,50, PIN PBKDF2); semua diagram dibuat ulang dengan berkas sumber; rujukan diverifikasi ulang (Lampiran E); MoSCoW dikoreksi 13/6/3. Alasan: v1 tanpa diagram, > 25 halaman, dan memuat kontradiksi (REV-05..08).', 'Muhammad Zamil, dibantu Claude — *menunggu konfirmasi tim*'],
    ], [0.08, 0.13, 0.1, 0.49, 0.2], { ukuran: 18 }),
    sub('0.3 Pembagian Kerja'),
    ...tabel('0.2', 'Pembagian kerja nyata', ['Anggota', 'Peran', 'Kontribusi pada G1'], [
      ['Muhammad Zamil (A11.2025.16473)', 'Ketua; penanggung jawab model terstruktur', 'KD-28; Flow Map, use case, DFD, ERD, kamus data (v1); revisi v2.0 dan berkas sumber diagram.'],
      ['Naylla Aura Prastica (A11.2025.16286)', 'Penanggung jawab kebutuhan', 'REQ-F06..F10, REQ-D04..D07; validasi & REV-01..04; PSPEC (v1).'],
      ['In Sola Scriptura (A11.2025.16563)', 'Penanggung jawab desain konseptual', 'REQ-N01..N05; arsitektur, wireframe, hak akses, keamanan, DDL/API (v1).'],
      ['Nadine Berliana Haty Imany (A11.2025.16285)', 'Pemeriksa konsistensi', 'Sesi kebutuhan Must; REQ-F01..F05, REQ-D01..D03, KD-29; metrik; matriks (v1).'],
    ], [0.32, 0.22, 0.46], { ukuran: 18 }),
    sub('0.4 Koreksi Rujukan dan Penutupan Kekosongan P05'),
    paragraf('Setiap rujukan regulasi dibuka ulang pada salinan resminya; enam rujukan atau klaim P05/G1 v1 yang keliru dikoreksi di Lampiran E (mis. kuota rombel ada di Permendikbudristek 47/2023 Ps. 8 ayat (2) huruf d, bukan Ps. 18). Kekosongan P05 ditutup: KD-28 sebagai keputusan rekayasa (ADR-0002/0003) dan KD-29 sebagai **penyederhanaan proyek** (tiga indikator Observasi Lisan dan audio di setiap soal Level 1).'),
  ];
}

// ============================== BAB 3 ==============================
// Templat §5.1 dalam bentuk ringkas: sepuluh atribut dalam enam baris.
function blokReq(r) {
  const baris = [
    [r.id, `**${r.nama}**`],
    ['Aktor · Prioritas', `${r.aktor}${r.kategoriNfr ? ` · Kategori: ${r.kategoriNfr}` : ''} · **${r.prioritas}** — ${r.alasan}`],
    ['Asal', r.asal.join(', ') + (r.rujukanTeks ? `. Rujukan: ${r.rujukanTeks}` : '')],
    ['Prasyarat · Masukan', `${r.prasyarat} **Masukan:** ${r.masukan}`],
    ['Proses · Keluaran', `${r.proses} **Keluaran:** ${r.keluaran}`],
    ['Kriteria penerimaan', r.kriteria.map((k, i) => `${i + 1}. ${k}`)],
  ];
  return tabelLabel(baris, { kiri: 0.17, ukuran: 17 });
}

function bab3() {
  const hit = (k, p) => kebutuhan.filter((r) => r.kategori === k && (!p || r.prioritas === p)).length;
  const barisMoscow = [['Fungsional', 'REQ-F01..F10'], ['Non-fungsional', 'REQ-N01..N05'], ['Domain', 'REQ-D01..D07']].map(([n, rentang], i) => {
    const k = 'FND'[i];
    return [n, rentang, String(hit(k, 'Must')), String(hit(k, 'Should')), String(hit(k, 'Could')), '0', String(hit(k))];
  });
  const must = kebutuhan.filter((r) => r.prioritas === 'Must').length;
  return [
    ...bab('III', 'Kebutuhan dan Rencana Metrik Dampak'),
    sub('3.1 Ringkasan Klasifikasi dan Prioritas'),
    paragraf(`Kebutuhan dipanen dari tabel implikasi P05 bagian 4.7, lalu diselaraskan dengan PRD v2. Hasilnya 22 kebutuhan: 10 fungsional, 5 non-fungsional, dan 7 kebutuhan domain. Proporsi *Must* adalah ${must} dari 22 = ${(must / 22 * 100).toFixed(2).replace('.', ',')}%, masih di bawah batas 60%. Ringkasan v1 menulis 12 *Must*, padahal penjumlahan per kebutuhan menghasilkan 13; kesalahan hitung ini dicatat sebagai REV-08.`),
    ...tabel('3.1', 'Ringkasan MoSCoW', ['Kategori', 'Rentang ID', 'Must', 'Should', 'Could', "Won't", 'Total'],
      [...barisMoscow, ['**Total**', '', `**${must}**`, `**${kebutuhan.filter((r) => r.prioritas === 'Should').length}**`, `**${kebutuhan.filter((r) => r.prioritas === 'Could').length}**`, '0', '**22**']],
      [0.22, 0.22, 0.1, 0.11, 0.11, 0.1, 0.14], { ukuran: 20 }),
    sub('3.2 Spesifikasi Kebutuhan'),
    paragraf('Templat bahasa natural terstruktur (ID, nama, aktor, asal, prioritas, prasyarat, masukan, proses, keluaran, kriteria penerimaan). Istilah mengikuti glosarium: *Skor Bab* = skor tertinggi dari semua percobaan, *Progres Level* = persentase Bab Tuntas di level aktif.'),
    subsubbab('3.2.1 Kebutuhan Fungsional'),
    ...kebutuhan.filter((r) => r.kategori === 'F').flatMap(blokReq),
    subsubbab('3.2.2 Kebutuhan Non-Fungsional'),
    ...kebutuhan.filter((r) => r.kategori === 'N').flatMap(blokReq),
    subsubbab('3.2.3 Kebutuhan Domain'),
    paragraf('Kebutuhan domain berasal dari regulasi atau aturan bidang pendidikan, bukan dari keinginan pengguna. Bila sebuah angka adalah penyederhanaan proyek dan bukan bunyi regulasi, hal itu ditulis terang-terangan pada baris Asal.'),
    ...kebutuhan.filter((r) => r.kategori === 'D').flatMap(blokReq),
    sub('3.3 Validasi dan Jejak Revisi'),
    paragraf('Validasi memakai daftar periksa Bab 05 dan satu pertanyaan untuk setiap kebutuhan: "bisakah kasus ujinya ditulis?". Kebutuhan yang tidak lolos direvisi.'),
    paragraf(`Hasil tinjauan: (1) 22/22 REQ menunjuk KD/SH asal; (2) uji tutup nama tema lulus karena kebutuhan menyebut Jenjang A/B1–B3/C, kuota rombel 28, Progres Level ≥ 85%, Nilai Total ≥ 80, HP Bersama, dan Relawan TBM; (3) semua REQ bisa dibuatkan kasus uji setelah delapan revisi pada Tabel 3.2; (4) NFR tersebar di keandalan, keamanan, kegunaan, dan kinerja/kompatibilitas, dan pasal REQ-D sudah diverifikasi ulang (Lampiran E); (5) *Must* ${must}/22 ≤ 60%.`),
    ...tabel('3.2', 'Jejak revisi kebutuhan', ['Kode', 'REQ', 'Sebelum', 'Masalah saat diuji', 'Sesudah'],
      revisi.map((r) => [r.id, r.req.join(', '), r.sebelum, r.masalah, r.sesudah]), [0.09, 0.15, 0.25, 0.25, 0.26], { ukuran: 17 }),
    sub('3.4 Rencana Metrik Dampak'),
    paragraf('Kelima metrik dihitung dari *timestamp* yang memang dicatat aplikasi, tanpa tabel *event* terpisah, dan ditampilkan di panel Metrik Dampak dasbor Kepala Sekolah (REQ-F10). Angka kondisi awal di P05 (mis. "2–3 hari") ternyata tidak bersumber, sehingga baseline tidak diklaim dan diukur pada uji coba awal dengan cara manual.'),
    ...tabel('3.3', 'Rencana metrik dampak', ['Metrik', 'Definisi & cara ukur', 'Baseline', 'Target', 'REQ penghasil data'],
      metrik.map((m) => [`**${m.id}** ${m.nama}`, m.definisi, m.baseline, m.target, m.req.join(', ')]), [0.17, 0.35, 0.22, 0.11, 0.15], { ukuran: 16, tanpaSpasi: true }),
  ];
}

// ============================== BAB 4 ==============================
function bab4() {
  const namaEnt = Object.fromEntries(entitasLuar.map((e) => [e.id, e.nama]));
  const ujung = (x) => (x === 'SISTEM' ? 'Sistem' : namaEnt[x]);
  return [
    ...bab('IV', 'Model Terstruktur'),
    paragraf('Seluruh diagram dibuat dengan PlantUML. Berkas sumbernya (`.puml`) dan DDL ada di folder `diagram/` dan diserahkan sebagai RPL20251_UG1_Cerimut_G1_diagram.zip (Lampiran D). Diagram DFD dibangkitkan dari satu berkas data (`isi/dfd.mjs`) sehingga konteks, level 1, dan level 2 selalu memakai aliran yang sama.'),
    sub('4.1 Use Case'),
    ...gambar(png('4-1-use-case'), '4.1', 'Use case diagram CeRiMut (10 use case inti)', 'Ada lima aktor manusia. Siswa tidak memiliki akun, tetapi tetap aktor karena ia yang mengerjakan latihan (lewat Profil Anak di HP Bersama) dan asesmen ulang (lewat Perangkat Kelas). Hanya Guru Kelas yang terhubung ke UC-02 dan UC-08, yaitu dua titik pengesahan. Wali dan Relawan TBM berbagi UC-04 dan UC-05 karena keduanya pendamping di HP Bersama; relasi *include/extend* tidak dipakai karena tidak ada langkah yang benar-benar dipakai ulang antar-use case. Kebutuhan yang dilayani tiap use case tercantum di kolom UC pada Tabel 9.1.', 10, 12.3),
    sub('4.2 Flow Map As-Is dan To-Be'),
    ...gambar(png('4-2-flowmap-asis'), '4.2', 'Flow Map as-is (proses manual saat ini)', 'Ikuti panah dari kolom Guru Kelas ke Wali lalu kembali ke Guru Kelas. Setiap perpindahan kolom memakai kertas atau WhatsApp, dan tiga aktivitas berada di kolom guru sebagai pekerjaan salin-ulang: menyalin nilai LKS, menyalin kiriman WhatsApp, dan menghitung 85% secara manual. Catatan Relawan TBM berhenti di buku tulis TBM dan tidak pernah sampai ke guru.', 12, 16),
    ...gambar(png('4-3-flowmap-tobe'), '4.3', 'Flow Map to-be (setelah CeRiMut)', 'Kolom Sistem CeRiMut mengambil alih tiga pekerjaan salin-ulang tadi: skor dihitung saat latihan, hasil dikirim lewat sinkronisasi, dan status Siap Asesmen Ulang muncul sendiri. Guru hanya tersisa di titik keputusan, yaitu mengesahkan level, menerbitkan token, dan mengesahkan hasil. Cabang gagal tidak lagi berarti "ulang semuanya", melainkan Remedial Bab hanya pada bab di bawah 80.', 13.5, 16),
    paragraf('Selisih kedua Flow Map adalah nilai proyek: pemetaan level tidak lagi bergantung pada catatan kertas, hasil latihan rumah dan TBM masuk ke satu rekam jejak, dan keputusan naik level atau remedial berbasis skor per bab.'),
    sub('4.3 Data Flow Diagram'),
    ...gambar(png('4-4-dfd-konteks'), '4.4', 'DFD konteks', 'Seluruh sistem dipandang sebagai satu proses. Guru Kelas memiliki aliran terbanyak karena ia satu-satunya pemegang pengesahan. Siswa hanya bertukar soal dan jawaban; tidak ada aliran data siswa yang keluar ke Wali lain atau ke Relawan TBM selain daftar siswa binaan beratribut minimal.', 13, 8),
    ...gambar(png('4-5-dfd-level1'), '4.5', 'DFD level 1', 'Enam proses mengikuti modul server. Perhatikan D3 Siswa: hampir semua proses membaca atau menulisnya karena status belajar disimpan di sana. Satu-satunya aliran antarproses adalah paket offline dari P-3 ke P-4. Label A01–A21 dan pemetaan D1–D9 ke entitas ERD dirinci di Lampiran F (Tabel F.1 dan F.2).', 15, 13.8),
    ...gambar(png('4-6-dfd-level2-p5'), '4.6', 'DFD level 2 untuk P-5 Asesmen Ulang & Pengesahan', 'P-5 dipilih karena memuat aturan bisnis terbanyak: token sekali pakai, nilai total berbeda untuk Level 1, remedial per bab, dan penanda pendampingan. Aliran A12–A17 sama persis dengan aliran P-5 di level 1, begitu pula store D3, D5, D7, D8, dan D9; tidak ada aliran yang muncul atau hilang.', 15.5, 8),
    paragraf('**Pemeriksaan balancing.** Ke-21 aliran konteks muncul tepat sekali di level 1 (Tabel F.1), dan setiap proses level 1 memiliki minimal satu aliran luar. Aliran luar dan akses store P-5 di level 1 identik dengan gabungan subprosesnya di level 2. Keduanya diperiksa otomatis oleh `periksa.mjs`. Logika bersyarat tidak digambar di DFD; tempatnya di PSPEC (4.5).'),
    sub('4.4 Entity Relationship Diagram'),
    ...gambar(png('4-7-erd'), '4.7', 'ERD CeRiMut (11 entitas, notasi crow’s foot)', 'Pusatnya E-04 siswa. Riwayat latihan (E-08) hanya disisipkan, sedangkan status per bab disimpan terpisah di E-09 sehingga penanda remedial tidak hilang walaupun bab belum pernah dilatih (ADR-0002). Asesmen ulang selalu lewat E-10 sesi bertoken sebelum menjadi E-11 riwayat asesmen. Kamus data lengkap ada di Lampiran A.', 13, 12.3),
    ...tabel('4.1', 'Uji kalimat kardinalitas', ['Relasi', 'Kardinalitas', 'Kalimat uji'], kardinalitas, [0.27, 0.11, 0.62], { ukuran: 17 }),
    sub('4.5 Spesifikasi Proses (PSPEC)'),
    paragraf('Tiga PSPEC dipilih pada proses yang paling banyak aturan bisnisnya. Logika ditulis tanpa query basis data karena aturannya akan menjadi fungsi murni di `packages/domain` yang dipakai HP dan server (ADR-0001).'),
    ...pspec.flatMap((p) => [subsubbab(`PSPEC ${p.proses} — ${p.nama}`), ...tabelLabel([
      ['PROCESS', `${p.proses} ${p.nama}`], ['INPUT', p.input], ['OUTPUT', p.output],
      ['PROCESS LOGIC', p.logika.map((x, i) => `${i + 1}. ${x}`)], ['BUSINESS RULES', p.aturan.map((x) => `• ${x}`)], ['ERROR HANDLING', p.galat.map((x) => `• ${x}`)],
    ], { kiri: 0.18, ukuran: 17 })]),
    sub('4.6 Silang-Periksa Antar-Model'),
    ...tabel('4.2', 'Hasil silang-periksa', ['Pasangan', 'Yang dicek', 'Temuan & tindakan'], [
      ['Entitas luar DFD ↔ aktor use case', 'Nama dan jumlah', 'Sama: Guru Kelas, Siswa, Wali, Relawan TBM, Kepala Sekolah. v1 memuat "5 peran aktif" padahal siswa tanpa akun; kini Siswa tetap aktor, akun teknis Perangkat Kelas hanya muncul di matriks hak akses.'],
      ['Data store DFD ↔ entitas ERD', 'Setiap store punya entitas', 'D1–D9 memetakan 11 entitas (Tabel F.2); E-09 dan E-10 baru di v2 punya store D7 dan D8. ERD sama dengan DDL Lampiran B; kolom v1 yang dihapus (status_sinkron, disahkan_oleh_id_guru, soal.id_level) tidak dipakai lagi.'],
      ['Proses ber-PSPEC ↔ proses DFD', 'Nomor proses', 'P-2, P-4, dan P-5.3 ada di DFD level 1/2.'],
      ['Kebutuhan ↔ use case', 'Setiap REQ-F ada di UC', 'Lulus (dicek otomatis oleh `periksa.mjs`).'],
    ], [0.25, 0.18, 0.57], { ukuran: 17, tanpaSpasi: true }),
  ];
}

// ============================== BAB 5 ==============================
function bab5() {
  return [
    ...bab('V', 'Desain Konseptual'),
    sub('5.1 Arsitektur'),
    ...gambar(png('5-1-arsitektur'), '5.1', 'Arsitektur CeRiMut', 'Batas penting ada di panah HTTPS: di sebelah kiri semua berjalan di HP tanpa internet (PWA, Service Worker, IndexedDB, dan aturan domain); di sebelah kanan satu server *modular monolith* dengan lima modul yang semuanya melewati satu lapis middleware. Paket `packages/domain` muncul di dua sisi karena fungsinya sama persis.', 14, 6.2),
    ...tabel('5.1', 'Alasan pemilihan arsitektur', ['Keputusan', 'Alasan', 'NFR'], alasanArsitektur.map(([k, a, r]) => [k, a, r.join(', ')]), [0.3, 0.55, 0.15], { ukuran: 19 }),
    sub('5.2 Wireframe'),
    ...gambarGrid([
      [png('5-2-wf-latihan-anak'), '5.2', 'Latihan Anak'],
      [png('5-3-wf-dasbor-wali-tbm'), '5.3', 'Dasbor Wali & Relawan TBM'],
    ], 7.0),
    paragraf('**Bacaannya:** Pada Gambar 5.2 anak melihat namanya, status offline, progres level, peta bab, lalu soal dengan tombol Dengarkan, sehingga audio berbunyi dalam ≤ 3 ketukan (REQ-N03). Pada Gambar 5.3 banner antrean tertunda selalu paling atas agar Wali tahu ada latihan yang belum terkirim; panel persetujuan hanya tampil untuk Wali, dan tidak ada peringkat (REQ-N02).'),
    ...gambar(png('5-4-wf-dasbor-guru'), '5.4', 'Wireframe Dasbor Guru Kelas', 'Kuota "26 / 28" dan tab level memperlihatkan rombel terpisah dari level (REQ-D01, REQ-D05); kolom terakhir sinkron menggantikan syarat "semua data tersinkron" yang dihapus (REV-06).', 15.5, 5),
    ...gambar(png('5-5-wf-panel-asesmen'), '5.5', 'Wireframe Panel Asesmen Ulang (HP guru)', 'Token dan hitung mundur di atas, observasi lisan hanya untuk Level 1, lalu skor per bab yang langsung menunjukkan bab mana yang menjadi Remedial Bab (REQ-F07, REQ-F08).', 7.5, 5.8),
    sub('5.3 Matriks Peran–Hak Akses'),
    ...tabel('5.2', 'Matriks peran–hak akses (Lihat / Ubah / Tidak boleh)', ['Peran', ...kolomAkses], peran.map((p, i) => [`**${p}**`, ...isiAkses[i]]), [0.12, 0.11, 0.11, 0.11, 0.1, 0.11, 0.12, 0.12, 0.1], { ukuran: 16 }),
    paragraf('Siswa tidak punya baris karena tidak punya akun. Semua sel ditegakkan di server (REQ-N02), bukan sekadar disembunyikan di antarmuka. Wireframe di 5.2 hanya sketsa tata letak; nilai visual akhir mengikuti `packages/tampilan` (ADR-0007).'),
    sub('5.4 Keputusan Keamanan'),
    ...tabel('5.3', 'Empat keputusan keamanan', ['Aspek', 'Keputusan', 'Kebutuhan'], keamanan.map((k) => [k.judul, k.keputusan, k.req.join(', ')]), [0.16, 0.71, 0.13], { ukuran: 18 }),
    sub('5.5 Spesifikasi Teknis: Tiga Endpoint API'),
    paragraf('Dipilih spesifikasi tiga endpoint karena ketiganya memuat aturan bisnis paling rumit; DDL lengkap ada di Lampiran B.'),
    ...endpoint.flatMap((e, i) => tabelLabel([
      ['Endpoint', `**${e.metode}** \`${e.path}\` — ${e.peran} (${e.req})`],
      ['Permintaan', `\`${e.permintaan}\``], ['Jawaban sukses', `\`${e.sukses}\``], ['Galat', e.galat.map(([k, a]) => `${k} — ${a}`)],
    ], { kiri: 0.13, ukuran: 15, tanpaSpasi: i === endpoint.length - 1 })),
  ];
}

// ============================== BAB 9 ==============================
const entitasReq = {
  'REQ-F01': 'E-02, E-04, E-05', 'REQ-F02': 'E-04, E-07, E-11', 'REQ-F03': 'E-03, E-06, E-07', 'REQ-F04': 'E-06, E-07, E-08', 'REQ-F05': 'E-04, E-09',
  'REQ-F06': 'E-05, E-08, E-09', 'REQ-F07': 'E-07, E-10', 'REQ-F08': 'E-09, E-10, E-11', 'REQ-F09': 'E-05', 'REQ-F10': 'E-02, E-04, E-11',
  'REQ-N01': 'E-08', 'REQ-N02': 'E-01, E-04, E-05', 'REQ-N03': 'E-07', 'REQ-N04': 'E-04', 'REQ-N05': 'E-06',
  'REQ-D01': 'E-02, E-04', 'REQ-D02': 'E-04', 'REQ-D03': 'E-03, E-06', 'REQ-D04': 'E-01, E-11', 'REQ-D05': 'E-02, E-04', 'REQ-D06': 'E-04, E-05', 'REQ-D07': 'E-04, E-11',
};
export function barisTrace() {
  return kebutuhan.map((r) => {
    const uc = useCase.filter((u) => u.req.includes(r.id));
    const proses = [...new Set(uc.map((u) => u.proses))];
    const ps = pspec.filter((p) => proses.some((x) => p.proses.startsWith(x))).map((p) => `PSPEC ${p.proses}`);
    return [r.id, r.asal.join(', '), r.prioritas, uc.map((u) => u.id).join(', '), [...proses, ...ps].join(', '), entitasReq[r.id], '—', '—', '—'];
  });
}
function bab9() {
  return [
    ...bab('IX', 'Matriks Ketertelusuran'),
    paragraf('Matriks versi G1 v2. Kolom Kelas/Sequence diisi di G2, kolom Kasus uji di G3, dan kolom Status di aplikasi diisi saat aplikasi diuji; kolom yang belum waktunya ditandai "—". Matriks ini dibangkitkan dari data kebutuhan dan use case yang sama dengan Bab 3 dan Bab 4, sehingga tidak bisa berbeda dari isi bab tersebut.'),
    ...tabel('9.1', 'Matriks ketertelusuran', ['REQ', 'Asal (KD/SH)', 'Prioritas', 'UC', 'Proses DFD', 'Entitas', 'Kelas/ Sequence', 'Kasus uji', 'Status di aplikasi'],
      barisTrace(), [0.1, 0.21, 0.09, 0.1, 0.15, 0.12, 0.07, 0.07, 0.09], { ukuran: 15, tanpaSpasi: true }),
  ];
}

// ============================== BAB 10 ==============================
function bab10() {
  return [
    ...bab('X', 'Deklarasi Pemanfaatan AI'),
    ...tabel('10.1', 'Deklarasi AI', ['Bagian', 'Alat', 'Untuk apa', 'Yang diverifikasi, diubah, atau ditolak'], [
      ['Bab 3 (v1)', 'Gemini', 'Merapikan kebutuhan ke templat dan memeriksa kalimat kriteria penerimaan.', 'Kebutuhan generik seperti "sistem dapat mengelola data pengguna" ditolak dan diganti kebutuhan spesifik domain; proporsi Must 72,7% usulan AI dipangkas (REV-04).'],
      ['Bab 4 (v1)', 'Gemini', 'Menyusun sintaks diagram dan merapikan PSPEC.', 'Aliran yang tidak balanced diperbaiki; usulan PSPEC untuk "tambah materi" ditolak karena terlalu sepele.'],
      ['Bab 5 (v1)', 'Gemini', 'Menjajaki pola arsitektur dan memeriksa sintaks DDL.', 'Usulan microservices + message broker ditolak karena berlebihan untuk tim 4 orang.'],
      ['Seluruh dokumen (v2)', 'Claude (Anthropic) lewat Claude Code', 'Membandingkan G1 v1 dengan petunjuk, P05, dan PRD v2; menyusun ulang dokumen; menulis berkas sumber PlantUML; memeriksa ulang rujukan regulasi; membuat skrip pemeriksa konsistensi.', 'Rujukan yang keliru dikoreksi setelah dibuka di salinan resmi (Lampiran E); klaim tanpa bukti (wawancara lanjutan, baseline P05, batas kata per kalimat Jenjang A) dihapus. *Tim wajib memeriksa ulang isi v2 dan melengkapi kolom ini dengan keluaran AI yang mereka tolak/koreksi sendiri.*'],
    ], [0.14, 0.14, 0.32, 0.4], { ukuran: 19, tanpaSpasi: true }),
  ];
}

// ============================== LAMPIRAN ==============================
function lampiran() {
  const namaEnt = Object.fromEntries(entitasLuar.map((e) => [e.id, e.nama]));
  const ujung = (x) => (x === 'SISTEM' ? 'Sistem' : namaEnt[x]);
  const prd = readFileSync('../../docs/prd.md', 'utf8');
  const ddl = prd.split('```sql')[1].split('```')[0].trim().split('\n');
  writeFileSync(`${DIAGRAM}/schema_cerimut.sql`, ddl.join('\n') + '\n');
  const kodeBaris = (b) => new Paragraph({ spacing: { before: 0, after: 0, line: 220 }, children: [new TextRun({ text: b || ' ', font: 'Courier New', size: 14 })] });
  return [
    tanpaNomor('Lampiran A — Kamus Data'),
    ...entitas.flatMap((e) => [subsubbab(`${e.id} ${e.nama} (store ${e.store})`), ...tabel(null, null, ['Atribut', 'Tipe', 'Batasan', 'Keterangan'], e.atribut, [0.3, 0.2, 0.28, 0.22], { ukuran: 17 })]),
    tanpaNomor('Lampiran B — DDL PostgreSQL 16'),
    paragraf('Salinan skema dari `docs/prd.md` §7; berkas yang sama ada di `diagram/schema_cerimut.sql`. Penanda `-- [DEV]` menunjukkan perubahan terhadap G1 v1.', { tanpaIndent: true }),
    ...ddl.map(kodeBaris),
    tanpaNomor('Lampiran C — Daftar Pustaka'),
    ...[
      'Badan Standar, Kurikulum, dan Asesmen Pendidikan. (2022). *Peraturan Kepala BSKAP Nomor 030/P/2022 tentang Pedoman Perjenjangan Buku*. Kemendikbudristek. https://static.buku.kemdikbud.go.id/content/undang-undang/No_030_P_2022.pdf',
      'Badan Standar, Kurikulum, dan Asesmen Pendidikan. (2024). *Panduan pembelajaran dan asesmen pendidikan anak usia dini, pendidikan dasar, dan pendidikan menengah* (Edisi revisi 2024). Kemendikbudristek. https://uploads.belajar.id/document/files/Panduan_Pembelajaran_dan_Asesmen_01j1z0waaj2pwy101n8qn148fv.pdf',
      'Kelompok CeRiMut. (2026a). *Kajian domain software literasi dan numerasi anak SD* (RPL20251_UG1_Cerimut_P05_v1) [Dokumen proyek tidak diterbitkan]. Universitas Dian Nuswantoro.',
      'Kelompok CeRiMut. (2026b). *PRD CeRiMut v2 dan Architecture Decision Records 0001–0007* [Dokumen proyek tidak diterbitkan]. Repositori proyek CeRiMut.',
      'Kementerian Pendidikan, Kebudayaan, Riset, dan Teknologi. (2022). *Peraturan Menteri Pendidikan, Kebudayaan, Riset, dan Teknologi Nomor 21 Tahun 2022 tentang Standar Penilaian Pendidikan pada Pendidikan Anak Usia Dini, Jenjang Pendidikan Dasar, dan Jenjang Pendidikan Menengah* (Berita Negara RI Tahun 2022 Nomor 460). https://peraturan.go.id/files/bn460-2022.pdf',
      'Kementerian Pendidikan, Kebudayaan, Riset, dan Teknologi. (2023). *Peraturan Menteri Pendidikan, Kebudayaan, Riset, dan Teknologi Nomor 47 Tahun 2023 tentang Standar Pengelolaan pada Pendidikan Anak Usia Dini, Jenjang Pendidikan Dasar, dan Jenjang Pendidikan Menengah* (Berita Negara RI Tahun 2023 Nomor 596). https://disdikbud.sragenkab.go.id/public/unduh/produkhukum/1691739028_99af81c41d7688e7344f.pdf',
      'Republik Indonesia. (2022). *Undang-Undang Nomor 27 Tahun 2022 tentang Pelindungan Data Pribadi*. https://jdih.kemenkeu.go.id/download/46c17b53-4a45-411c-9b76-c6799e5769fc/UU_Nomor_27_Tahun_2022%20Perlindungan%20Data%20Pribadi.pdf',
    ].map((t) => new Paragraph({ alignment: AlignmentType.LEFT, indent: { left: 709, hanging: 709 }, spacing: { after: 100, line: 300 }, children: runs(t) })),
    tanpaNomor('Lampiran D — Berkas Sumber Diagram'),
    paragraf('Arsip RPL20251_UG1_Cerimut_G1_diagram.zip berisi folder `diagram/` berikut. Render ulang: `plantuml -tpng -Sdpi=150 -o png diagram/*.puml`; DFD dibangkitkan dulu dengan `node gen-dfd.mjs`.', { tanpaIndent: true }),
    ...tabel(null, null, ['Gambar', 'Berkas sumber'], [
      ['4.1 Use case', 'diagram/4-1-use-case.puml'], ['4.2 Flow Map as-is', 'diagram/4-2-flowmap-asis.puml'], ['4.3 Flow Map to-be', 'diagram/4-3-flowmap-tobe.puml'],
      ['4.4 DFD konteks', 'diagram/4-4-dfd-konteks.puml'], ['4.5 DFD level 1', 'diagram/4-5-dfd-level1.puml'], ['4.6 DFD level 2 P-5', 'diagram/4-6-dfd-level2-p5.puml'],
      ['4.7 ERD', 'diagram/4-7-erd.puml'], ['5.1 Arsitektur', 'diagram/5-1-arsitektur.puml'], ['5.2–5.5 Wireframe', 'diagram/5-2…5-5-wf-*.puml'],
      ['Lampiran B DDL', 'diagram/schema_cerimut.sql'], ['Data DFD & pembangkit', 'isi/dfd.mjs, gen-dfd.mjs'],
    ], [0.35, 0.65], { ukuran: 19 }),
    tanpaNomor('Lampiran E — Koreksi Rujukan dan Kekosongan P05'),
    ...tabel('E.1', 'Rujukan yang dikoreksi dan kekosongan yang ditutup', ['Kode', 'Yang tertulis sebelumnya', 'Yang benar / keputusan v2'], [
      ['KD-09', 'Kuota 28 siswa: Permendikbudristek 47/2023 Ps. 18 ayat (2) huruf b.', 'Ps. 8 ayat (2) huruf d. Ps. 8 ayat (4) mengizinkan pengecualian bila akses atau jumlah pendidik terbatas; prototipe belum mendukung pengecualian ini.'],
      ['KD-23', 'Pengawasan kepala sekolah: Permendikbudristek 47/2023 Ps. 24 & 25.', 'Ps. 19–20 (pemantauan, supervisi, evaluasi). Ps. 24–25 hanya pencabutan dan masa berlaku.'],
      ['KD-05', 'Asesmen awal "wajib" menurut Permendikbudristek 21/2022.', 'Regulasi menyatakan penilaian *dapat* dilakukan sebelum pembelajaran (Ps. 6) untuk mengetahui kebutuhan belajar (Ps. 1 angka 2). Keharusan asesmen awal sebelum latihan adalah aturan desain CeRiMut.'],
      ['KD-12', 'Prinsip asesmen non-klinis: PPA 2024 Bab III.', 'Tidak ditemukan di PPA 2024. Diganti Permendikbudristek 21/2022 Ps. 2 ayat (2) (penilaian tidak bias oleh kebutuhan khusus) dan aturan etika proyek.'],
      ['KD-28', 'Resolusi konflik sinkron "sesuai Permendikbudristek 21/2022 Ps. 7".', 'Pasal itu tidak mengatur hal ini. Aturan idempoten UUID, riwayat hanya disisipkan, dan skor bab tertinggi adalah keputusan rekayasa (ADR-0002, ADR-0003).'],
      ['KD-29', 'Format membaca lisan Level 1 dari wawancara lanjutan guru.', 'Tidak ada bukti wawancara lanjutan. Tiga indikator Observasi Lisan (ketepatan bunyi huruf/suku kata, kelancaran dekode kata, pemahaman makna lisan) dan audio di setiap soal Level 1 ditetapkan sebagai **penyederhanaan proyek** yang bersandar pada asesmen awal PPA 2024 dan karakter Jenjang A (Perka BSKAP 030/P/2022).'],
    ], [0.1, 0.35, 0.55], { ukuran: 19 }),
    tanpaNomor('Lampiran F — Tabel Pendukung DFD'),
    ...tabel('F.1', 'Aliran data ke/dari entitas luar (balancing konteks ↔ level 1)', ['ID', 'Dari → ke', 'Aliran', 'Proses L1', 'Level 2'],
      aliranLuar.map((a) => [a.id, `${ujung(a.dari)} → ${ujung(a.ke)}`, a.nama, a.proses, a.sub ?? '—']), [0.07, 0.26, 0.43, 0.11, 0.13], { ukuran: 17 }),
    ...tabel('F.2', 'Data store dan entitas ERD', ['Store', 'Nama', 'Entitas'], store.map((s) => [s.id, s.nama, s.entitas.map((e) => `${e} ${entitas.find((x) => x.id === e).nama}`).join(', ')]), [0.12, 0.33, 0.55], { ukuran: 19 }),
  ];
}

// ============================== RAKIT ==============================
const isiBadan = [...bab0(), ...bab3(), ...bab4(), ...bab5(), ...bab9(), ...bab10(), ...lampiran()];
const kaki = (fmt) => ({ default: new Footer({ children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ children: [PageNumber.CURRENT], font: FONT, size: 22 })] })] }) });
const halamanA4 = { size: { width: 11906, height: 16838 }, margin: { top: 1417, bottom: 1417, left: 1701, right: 1417, footer: 567 } };

const doc = new Document({
  creator: 'Kelompok CeRiMut', title: 'RPL20251_UG1_Cerimut_G1_v2', description: 'G1 — Kebutuhan & Model Terstruktur, versi 2.0',
  styles: {
    default: { document: { run: { font: FONT, size: 24 } } },
    paragraphStyles: [
      { id: 'Heading1', name: 'Heading 1', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 28, bold: true }, paragraph: { spacing: { before: 0, after: 240 }, keepNext: true, outlineLevel: 0 } },
      { id: 'Heading2', name: 'Heading 2', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 24, bold: true }, paragraph: { spacing: { before: 200, after: 80 }, keepNext: true, outlineLevel: 1 } },
      { id: 'Heading3', name: 'Heading 3', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 24, bold: true }, paragraph: { spacing: { before: 120, after: 60 }, keepNext: true, outlineLevel: 2 } },
    ],
  },
  sections: [
    // Sampul + daftar isi satu bagian tanpa nomor halaman; isi mulai dari halaman 1.
    { properties: { page: halamanA4 }, footers: { default: new Footer({ children: [new Paragraph({ children: [] })] }) },
      children: [...sampul(), new Paragraph({ children: [new PageBreak()] }), ...halamanDaftarIsi(daftarIsi)] },
    { properties: { page: { ...halamanA4, pageNumbers: { start: 1, formatType: NumberFormat.DECIMAL } } }, footers: kaki(), children: isiBadan },
  ],
});

writeFileSync('daftar-isi.json', JSON.stringify(daftarIsi, null, 1));
writeFileSync(KELUARAN, await Packer.toBuffer(doc));
console.log('Ditulis', KELUARAN);
