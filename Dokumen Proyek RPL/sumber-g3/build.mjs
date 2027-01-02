// Membangkitkan RPL20251_UG1_Cerimut_G3_v1.docx (snapshot G3: Bab 0, VII–X, lampiran). Jalankan lewat bangun.sh.
import { writeFileSync, readFileSync, existsSync } from 'node:fs';
import { Document, Packer, Paragraph, TextRun, AlignmentType, ImageRun, Footer, PageNumber, NumberFormat, PageBreak } from 'docx';
import { FONT, judulBab, judulTanpaNomor, subbab, paragraf, captionTabel, tabel, tabelLabel, tabelPolos } from './gaya.mjs';
import { kebutuhan } from '../sumber-g1/isi/kebutuhan.mjs';
import { useCase, pspec } from '../sumber-g1/isi/model.mjs';
import { traceKelas } from '../sumber-g2/isi/bab6.mjs';
import { belumTercakup } from './isi/kasus.mjs';
import { kasus, statusReq, rentang, ringkas, hasilUji } from './isi/olah.mjs';
import { dokumen, isianDitutup, pembagianDisetujui, reviewG2, lingkungan, inspeksi, cacat, ci, ciHijau, penolakanAI } from './isi/tim.mjs';

const KELUARAN = '../RPL20251_UG1_Cerimut_G3_v1.docx';
const halaman = existsSync('halaman.json') ? JSON.parse(readFileSync('halaman.json', 'utf8')) : {};
const daftarIsi = [];
const bab = (r, j) => { daftarIsi.push({ level: 1, teks: `BAB ${r} ${j.toUpperCase()}`, cari: `BAB ${r}` }); return judulBab(r, j); };
const sub = (t) => { daftarIsi.push({ level: 2, teks: t, cari: t }); return subbab(t); };
const tanpaNomor = (t) => { daftarIsi.push({ level: 1, teks: t.toUpperCase(), cari: t.toUpperCase() }); return judulTanpaNomor(t, true); };
// Isian kosong: ditagih sebagai [ISI …], atau ditulis apa adanya sesudah isian tim ditutup.
const kosongkan = (apa, tertutup) => isianDitutup ? tertutup : `**[ISI: ${apa}]**`;
const isi = (nilai, apa, tertutup) => nilai || kosongkan(apa, tertutup);
const capPembagian = pembagianDisetujui ? '' : isianDitutup ? ' (rencana; persetujuan anggota belum dilaksanakan)' : ' [ISI: konfirmasi tim]';
const persen = (a, b) => `${((a / b) * 100).toFixed(a === b ? 0 : 1).replace('.', ',')}%`;
const kapital = (s) => s[0].toUpperCase() + s.slice(1);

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
    p('G3 — RENCANA UJI DAN SQA', { size: 28, after: 160 }),
    p('JeniuzKids (dulu CeRiMut): Aplikasi Asesmen, Pengelompokan Level (TaRL),', { bold: false }),
    p('dan Latihan Literasi–Numerasi Anak SD Berbasis Offline-First', { bold: false, after: 80 }),
    p(`Versi ${dokumen.versi} · ${dokumen.tanggal}`, { size: 22, bold: false, after: 300 }),
    new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 300 }, children: [new ImageRun({ type: 'png', data: readFileSync('aset/logo-udinus.png'), transformation: { width: 180, height: 188 } })] }),
    p('Kelompok CeRiMut (Kelas UG1):', { after: 80 }),
    tabelPolos(anggota.map(([n, nim], i) => [`**${i + 1}. ${n}**`, `**${nim}**`]), [5200, 2600], 24),
    p('Dosen Pengampu:', { before: 300 }),
    p('Fahri Firdausillah, S.Kom., M.Cs.', { after: 600 }),
    p('PROGRAM STUDI TEKNIK INFORMATIKA'), p('FAKULTAS ILMU KOMPUTER'), p('UNIVERSITAS DIAN NUSWANTORO'), p('SEMARANG'), p(dokumen.tanggal.slice(-4)),
  ];
}

// ============================== DAFTAR ISI ==============================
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
      const kiri = `${e.level === 2 ? '  ' : ''}${e.teks}${titik(e)}`;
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
    paragraf('**JeniuzKids** membantu Guru Kelas, Wali, dan Relawan TBM menjalankan satu siklus TaRL Literasi Membaca dan Numerasi Dasar: Asesmen Awal, latihan *offline* di HP Bersama, sinkronisasi, lalu Asesmen Ulang yang menghasilkan naik level atau Remedial Bab. CeRiMut tetap nama kelompok. Dokumen ini *snapshot* G3: Bab 7 dan 8 baru, Bab 9 dan 10 diperbarui. Bab 1–5 ada di dokumen G1 v2 dan Bab 6 di dokumen G2.'),
    sub('0.2 Riwayat Versi'),
    ...tabel('0.1', 'Riwayat versi dokumen', ['Versi', 'Tanggal', 'Gate', 'Ringkasan perubahan dan alasan', 'Dikerjakan oleh'], [
      ['0.1–1.1', '3–21 Okt 2026', 'P03–G1', 'Kajian domain, 22 kebutuhan, model terstruktur, desain konseptual, matriks ketertelusuran.', 'Seluruh anggota'],
      ['2.0', '16 Nov 2026', 'G1 (revisi)', 'Diselaraskan dengan PRD v2; diagram dibuat ulang dengan berkas sumber.', 'Muhammad Zamil, dibantu Claude'],
      ['G2 1.0', '3 Des 2026', 'G2', 'Bab 6 baru (model berorientasi objek); matriks ketertelusuran v2; deklarasi AI.', 'Muhammad Zamil, dibantu Claude'],
      [`G3 ${dokumen.versi}`, dokumen.tanggal, 'G3', 'Bab 7 (rencana dan kasus uji) dan Bab 8 (rencana SQA) baru; kolom Kasus uji dan Status di aplikasi terisi, karena server dan kedua aplikasi sudah dibangun sejak G2.', `Draf: Muhammad Zamil, dibantu Claude; ${pembagianDisetujui ? 'ditinjau seluruh anggota' : kosongkan('konfirmasi tim', 'tinjauan versi ini oleh anggota lain belum dilaksanakan')}`],
    ], [0.1, 0.13, 0.1, 0.46, 0.21], { ukuran: 18 }),
    sub('0.3 Pembagian Kerja G3'),
    ...tabel('0.2', `Pembagian kerja G3${capPembagian}`, ['Anggota', 'Bagian G3', 'Tugas uji dan mutu'], [
      ['Muhammad Zamil', 'Uji sinkronisasi (TC-028 s.d. TC-033) dan bukti uji otomatis', 'Penulis kode yang diinspeksi; menyiapkan server uji; memperbaiki cacat'],
      ['Naylla Aura Prastica', 'Kasus uji (7.3–7.6) dan matriks ketertelusuran (Bab 9)', 'Penguji sistem untuk kasus fungsional; inspektur'],
      ['In Sola Scriptura', 'Uji non-fungsional (7.5)', 'Penguji sistem untuk kasus NFR; inspektur'],
      ['Nadine Berliana Haty Imany', 'Rencana SQA (Bab 8)', 'Moderator dan pencatat inspeksi; penjaga metrik mutu'],
    ], [0.27, 0.36, 0.37], { ukuran: 18 }),
    sub('0.4 Tindak Lanjut Review G2'),
    ...tabel('0.3', 'Temuan Review G2 dan tindak lanjutnya', ['No.', 'Temuan dosen', 'Tindak lanjut', 'Lokasi'],
      (reviewG2.length ? reviewG2 : [[kosongkan('temuan Review G2', 'Belum dilaksanakan: temuan Review G2 belum dicatat oleh tim'), kosongkan('tindak lanjut', 'Belum dilaksanakan'), kosongkan('lokasi', '—')]]).map((r, i) => [String(i + 1), ...r]), [0.07, 0.4, 0.37, 0.16], { ukuran: 18, tanpaSpasi: true }),
  ];
}

// ============================== BAB 7 ==============================
const kartu = (k, ukuran = 17) => tabelLabel([
  ['ID', `**${k.id}** — ${k.judul}`],
  ['REQ', k.req.join(', ')],
  ['Level / Teknik', `${kapital(k.level)} / ${k.teknik}${k.gagal ? ' (uji negatif)' : ''}`],
  ['Prasyarat', k.prasyarat],
  ['Langkah', k.langkah.length > 1 ? k.langkah.map((l, i) => `${i + 1}. ${l}`) : k.langkah[0]],
  ['Data uji', k.data], ['Hasil harapan', k.harapan], ['Hasil aktual', k.aktual],
  ['Status', `**${kapital(k.status)}** (${k.penguji})`],
], { kiri: 0.18, ukuran, utuh: true });
const lv = (l) => kasus.filter((k) => k.level === l).length;
function bab7() {
  const j = hasilUji.jumlah;
  return [
    ...bab('VII', 'Rencana dan Kasus Uji'),
    sub('7.1 Rencana Uji'),
    paragraf(`Tujuan uji adalah membuktikan bahwa setiap kebutuhan berprioritas Must berjalan sesuai kriteria penerimaannya di G1, terutama dua hal yang paling merugikan anak bila salah: keputusan level dan hasil latihan yang hilang saat sinkronisasi. Ada ${kasus.length} kasus uji pada tiga level (Tabel 7.1). Uji penerimaan bersama guru atau wali tidak dilakukan pada semester ini; kriteria penerimaan G1 diuji oleh anggota tim di level sistem.`),
    ...tabel('7.1', 'Level uji dan lingkupnya', ['Level', 'Lingkup', 'Cara menjalankan', 'Jumlah'], [
      ['Unit', 'Aturan bisnis murni di `packages/domain` (Nilai Total, status belajar, token, kuota) dan nilai visual di `packages/tampilan`', 'Otomatis: `dart test`, `flutter test`', String(lv('unit'))],
      ['Integrasi', '`jeniuzkids_server` bersama PostgreSQL 16; pengirim sinkronisasi bersama basis data lokal HP (drift)', 'Otomatis, dengan basis data sementara', String(lv('integrasi'))],
      ['Sistem', 'Alur use case lengkap di JeniuzKids (Android) dan JeniuzKids Sekolah (web) dengan server di laptop', 'Manual oleh anggota yang bukan penulis kode', String(lv('sistem'))],
    ], [0.11, 0.45, 0.33, 0.11], { ukuran: 18 }),
    ...tabel('7.2', 'Lingkungan uji, data uji, dan kriteria selesai', ['Unsur', 'Ketentuan'], [
      ['Perangkat', [`HP A: ${isi(lingkungan.hpA, 'tipe, versi Android, RAM', 'pencatatan tipe belum dilaksanakan')}. HP B: ${isi(lingkungan.hpB, 'tipe, versi Android, RAM', 'pencatatan tipe belum dilaksanakan')}.`, 'Laptop server (Victus, Windows): Docker dengan `jeniuzkids_server` dan PostgreSQL 16; peramban untuk JeniuzKids Sekolah. HP dan laptop tersambung ke satu *hotspot* tanpa internet.']],
      ['Data uji', 'Seed fiktif SDN Jlarem 1: Kelas I-A (27 siswa aktif) dan III-A (26 aktif, 1 lulus), dengan siswa contoh Andi, Budi, Siti, Citra, dan Rina. Data dikembalikan dengan Reset Data Demo sebelum tiap rangkaian. Tidak ada data anak sungguhan.'],
      ['Jadwal', 'Uji otomatis: setiap perubahan kode. Uji sistem: setelah G3 diunggah, sebelum UAS. Uji 7 hari tanpa internet: direncanakan 26 Desember 2026 – 2 Januari 2027; sampai versi ini hasilnya belum dicatat.'],
      ['Aturan status', '"Lulus" hanya ditulis setelah kasus benar-benar dijalankan. Status kasus otomatis dibaca dari rekaman hasil uji, bukan diketik. Kasus manual wajib punya hasil aktual, penguji, dan tanggal.'],
      ['Kriteria selesai', '(1) Setiap REQ Must punya minimal satu kasus uji sistem; (2) semua kasus uji REQ Must lulus; (3) tidak ada cacat kritis atau mayor yang terbuka; (4) semua batas waktu diukur, bukan diperkirakan.'],
      ['Uji ulang', 'Setelah cacat diperbaiki, kasus yang gagal dan seluruh uji otomatis dijalankan lagi.'],
    ], [0.17, 0.83], { ukuran: 18 }),
    paragraf(`**Hasil sampai versi ini.** Pada ${new Date(`${hasilUji.tanggal}T00:00`).toLocaleDateString('id-ID', { day: 'numeric', month: 'long', year: 'numeric' })}, ${ringkas.totalUjiLulus} dari ${ringkas.totalUji} uji otomatis di repositori lulus (domain ${j.domain.total}, server ${j.server.total}, aplikasi Android ${j.mobile.total}, web ${j.web.total}, tampilan ${j.tampilan.total}). Dari ${kasus.length} kasus uji dokumen ini, ${ringkas.lulus} lulus, ${ringkas.gagal} gagal, dan ${ringkas.belum} belum dijalankan. Sebanyak ${ringkas.negatif} kasus (${Math.round((ringkas.negatif / kasus.length) * 100)}%) adalah uji negatif. ${ringkas.belum ? `Kasus uji sistem dijalankan setelah G3 diunggah, sehingga kriteria selesai (2)${cacat.kritisMayorTerbuka ? ', (3),' : ''} dan (4) belum terpenuhi. Kebutuhan yang terkait berstatus "sebagian" di Bab 9. ` : ''}Kasus unit dan integrasi bisa dijalankan ulang di laptop tanpa internet; perintahnya tertulis di Lampiran A.`),
    paragraf('**Uji fitur AI tidak berlaku.** JeniuzKids tidak memakai AI saat berjalan: skor, saran level, dan Nilai Total dihitung dengan rumus tetap. AI hanya dipakai menyusun draf soal dan audio seed, yang ditandai `draf: true` dan wajib ditinjau manusia (RSK-04).'),

    sub('7.2 Teknik Perancangan Kasus Uji'),
    paragraf('*Equivalence partitioning* (EP) dan *boundary value analysis* (BVA) dipakai untuk masukan yang punya batas, *decision table* untuk hasil asesmen ulang, uji transisi untuk status belajar, dan skenario use case untuk level sistem. Kasus negatif menguji jalur yang harus ditolak, misalnya token rombel lain atau siswa ke-29.'),

    sub('7.3 Equivalence Partitioning dan Boundary Value Analysis'),
    ...tabel('7.3', 'Kelas ekuivalen dan nilai batas', ['Masukan', 'Kelas sah', 'Kelas tidak sah atau berlawanan', 'Nilai di tepi → hasil', 'Kasus uji'], [
      ['Siswa aktif di rombel sebelum pendaftaran (kuota 28)', '0–27: pendaftaran diterima', '28: pendaftaran ditolak. Siswa Lulus dan Pindah tidak dihitung.', ['27 → diterima, menjadi 28', '28 → siswa ke-29 ditolak'], 'TC-011, TC-012, TC-013, TC-014'],
      ['Nilai Total asesmen ulang (0–100, dua desimal)', '80,00–100: lulus', '0–79,99: belum lulus', ['79,99 → belum lulus', '79,995 → dibulatkan 80,00, lulus', '80,00 → lulus'], 'TC-009'],
      ['Umur token asesmen (menit)', '0 ≤ umur < 60: berlaku', 'umur ≥ 60: kedaluwarsa', ['59:59 → berlaku', '60:00 → kedaluwarsa'], 'TC-015, TC-016'],
      ['Soal Pemahaman Isi per bab Literasi (dari 10)', '4–10: bab tersimpan', '0–3: ditolak', ['4 → tersimpan', '3 → ditolak'], 'TC-023'],
      ['Percobaan masuk yang gagal dalam 15 menit', '0–4: boleh mencoba lagi', '≥ 5: ditahan', ['Percobaan ke-6 → ditolak walau sandi benar'], 'TC-039'],
    ], [0.2, 0.18, 0.23, 0.25, 0.14], { ukuran: 17 }),

    sub('7.4 Decision Table Hasil Asesmen Ulang'),
    paragraf('Aturan REQ-F08 menggabungkan tiga kondisi, sehingga ada 2³ = 8 kombinasi. Semuanya mungkin terjadi di Level 1, karena Nilai Total Level 1 memuat 40% Observasi Lisan: siswa bisa belum lulus walau semua babnya ≥ 80. Setiap kolom Tabel 7.4 adalah satu kasus uji. Lulus di Level 3 (Lulus Fase) diuji terpisah di TC-010.'),
    ...tabel('7.4', 'Decision table hasil asesmen ulang (Level 1)', ['Kondisi dan tindakan', '1', '2', '3', '4', '5', '6', '7', '8'], [
      ['K1. Nilai Total ≥ 80', 'Y', 'Y', 'Y', 'Y', 'T', 'T', 'T', 'T'],
      ['K2. Ada bab dengan skor < 80', 'Y', 'Y', 'T', 'T', 'Y', 'Y', 'T', 'T'],
      ['K3. Sudah gagal 2 kali berturut-turut', 'Y', 'T', 'Y', 'T', 'Y', 'T', 'Y', 'T'],
      ['A1. Naik level, progres 0, gagal beruntun 0', 'X', 'X', 'X', 'X', '', '', '', ''],
      ['A2. Remedial Bab untuk bab < 80', '', '', '', '', 'X', 'X', '', ''],
      ['A3. Tetap Siap Asesmen Ulang (tanpa remedial)', '', '', '', '', '', '', 'X', 'X'],
      ['A4. Gagal beruntun bertambah 1', '', '', '', '', 'X', 'X', 'X', 'X'],
      ['A5. Perlu Pendampingan Khusus menyala', '', '', '', '', 'X', '', 'X', ''],
      ['**Kasus uji**', ...[1, 2, 3, 4, 5, 6, 7, 8].map((n) => `00${n}`)],
    ], [0.44, 0.07, 0.07, 0.07, 0.07, 0.07, 0.07, 0.07, 0.07], { ukuran: 19, utuh: true }),
    paragraf('Y = ya, T = tidak, X = tindakan dilakukan; 001 berarti TC-001. Kolom 1 dan 2 menunjukkan keputusan yang disengaja: siswa yang lulus tetap naik level walau ada satu bab di bawah 80.', { tanpaIndent: true }),

    sub('7.5 Uji Non-Fungsional Konteks 3T'),
    paragraf('Batas waktu diukur dari rekaman layar yang diputar per bingkai, dari sentuhan sampai layar tujuan tampil lengkap. Setiap pengukuran waktu di Tabel 7.5 diulang lima kali dan **kelimanya** harus memenuhi batas; satu saja meleset berarti gagal dan dicatat sebagai cacat. Batas waktu pada kasus fungsional, misalnya TC-011, diukur sekali saat kasusnya dijalankan karena langkahnya mengubah data.'),
    ...tabel('7.5', 'Kasus uji non-fungsional dan cara mengukurnya', ['Kasus uji', 'Yang diuji', 'Batas', 'Cara mengukur', 'Status'], [
      ['TC-027', 'Tujuh hari berlatih tanpa internet (REQ-N01)', '≥ 7 × 24 jam; 0% percobaan hilang', 'HP dalam mode pesawat; catatan harian (Lampiran C) dibandingkan dengan jumlah baris riwayat di server'],
      ['TC-026', 'Latihan penuh dalam mode pesawat (REQ-N01, F04)', 'Layar soal dan skor ≤ 1,5 detik', 'Rekaman layar, 5 ulangan'],
      ['TC-028', 'Jaringan putus di tengah pengiriman (REQ-N01, F06)', '0 hilang, 0 ganda', 'Uji otomatis memutus sambungan setelah sebagian batch sampai, lalu mengirim ulang'],
      ['TC-042', 'Ganti profil tanpa internet (REQ-N04)', '≤ 3 detik', 'Rekaman layar, 5 ulangan'],
      ['TC-040', 'Pilih profil sampai audio berbunyi (REQ-N03)', '≤ 3 ketukan', 'Menghitung penanda sentuhan di rekaman; angka PIN tidak dihitung'],
      ['TC-041', 'Kontras teks (REQ-N03)', '≥ 4,5 : 1', 'Uji otomatis menghitung rasio setiap pasangan warna'],
      ['TC-052', 'Ukuran tombol layar anak (REQ-N03)', '≥ 64 dp', 'Uji otomatis mengukur setiap tombol'],
      ['TC-047', 'Dasbor Kepala Sekolah (REQ-F10)', '≤ 2 detik', 'Rekaman layar, 5 ulangan'],
    ].map((b) => [...b, kasus.find((k) => k.id === b[0]).status]), [0.1, 0.27, 0.19, 0.31, 0.13], { ukuran: 17 }),

    sub('7.6 Daftar Kasus Uji'),
    paragraf('Tabel 7.6 memuat seluruh kasus uji. Tanda (−) berarti uji negatif. Prasyarat, langkah, data, hasil harapan, dan hasil aktual tiap kasus ada di Lampiran A.'),
    ...tabel('7.6', 'Ringkasan seluruh kasus uji', ['ID', 'REQ', 'Level', 'Teknik', 'Kasus', 'Status'],
      kasus.map((k) => [`${k.id}${k.gagal ? ' (−)' : ''}`, k.req.map((r) => r.replace('REQ-', '')).join(', '), kapital(k.level), k.teknik, k.judul, k.status]),
      [0.125, 0.115, 0.1, 0.2, 0.33, 0.13], { ukuran: 17 }),
    sub('7.7 Contoh Kasus Uji Lengkap'),
    paragraf('Tiga kasus berikut mewakili uji batas, uji negatif, dan uji konteks 3T. Kasus lain memakai templat yang sama di Lampiran A.'),
    ...['TC-012', 'TC-023', 'TC-027'].flatMap((id) => kartu(kasus.find((k) => k.id === id), 18)),
  ];
}

// ============================== BAB 8 ==============================
function bab8() {
  const kosongLog = isianDitutup ? [['—', `Inspeksi belum dilaksanakan sampai ${isianDitutup}, sehingga belum ada temuan`, '—', '—', '—']] : Array.from({ length: 5 }, () => ['**[ISI]**', '', '', '', '']);
  const adaInspeksi = inspeksi.temuan.length > 0;
  const log = (inspeksi.temuan.length ? inspeksi.temuan.map((t) => t.slice(0, 5)) : kosongLog).map((t, i) => [String(i + 1), ...t]);
  const hitung = (kelas) => inspeksi.temuan.filter((t) => t[2] === kelas).length;
  return [
    ...bab('VIII', 'Rencana Penjaminan Mutu (SQA)'),
    sub('8.1 Tujuan dan Lingkup Mutu'),
    paragraf('Rencana ini meringkas kerangka IEEE 730 untuk proyek satu semester. Tujuannya tiga: keputusan level anak selalu mengikuti aturan yang sama, hasil latihan tidak pernah hilang, dan data anak hanya terlihat oleh yang berhak. Lingkupnya kode di repositori JeniuzKids, dokumen G1–G3, dan konten seed. Mutu pedagogis soal di luar draf seed tidak dinilai karena membutuhkan ahli.'),
    sub('8.2 Peran dan Tanggung Jawab'),
    ...tabel('8.1', `Peran mutu tiap anggota${capPembagian}`, ['Anggota', 'Tanggung jawab terhadap mutu'], [
      ['Nadine Berliana Haty Imany', 'Penanggung jawab SQA: memimpin inspeksi, mengisi metrik, memutuskan apakah kriteria selesai terpenuhi'],
      ['Naylla Aura Prastica', 'Menjaga setiap REQ tertelusur ke kasus uji; menjalankan uji sistem fungsional; mencatat cacat'],
      ['In Sola Scriptura', 'Menjalankan dan mengukur uji NFR; memeriksa keterbacaan layar anak'],
      ['Muhammad Zamil', 'Menjaga uji otomatis dan CI; memperbaiki cacat. Tidak menguji sendiri kode yang ditulisnya di level sistem'],
    ], [0.3, 0.7], { ukuran: 18 }),
    sub('8.3 Standar yang Dipakai'),
    ...tabel('8.2', 'Standar proyek', ['Bidang', 'Standar', 'Diperiksa dengan'], [
      ['Gaya kode', '`dart format` dan `package:lints/recommended`; semua peringatan dianggap galat', '`dart analyze --fatal-infos` di CI'],
      ['Penamaan', 'Istilah domain mengikuti glosarium `CONTEXT.md` di kode, layar, dan dokumen; "skor" dan "Nilai Total" tidak dicampur', 'Review PR'],
      ['Susunan kode', 'Aturan bisnis hanya di `packages/domain`; warna dan ukuran hanya dari `packages/tampilan`; keputusan tidak lazim dicatat sebagai ADR', 'Review PR dan inspeksi'],
      ['Dokumen', 'ID tetap (REQ, UC, CLS, TC, RSK) dan tidak dipakai ulang; tabel dan gambar bernomor; nama berkas `RPL20251_UG1_Cerimut_<gate>_v<n>`', '`periksa.mjs` di pembangkit G2 dan G3'],
      ['Konten', 'Seed buatan AI bertanda `draf: true`; tanpa istilah diagnosis klinis', 'Uji konten otomatis'],
    ], [0.14, 0.56, 0.3], { ukuran: 18 }),
    sub('8.4 Strategi Review'),
    ...tabel('8.3', 'Apa yang direview, kapan, dan oleh siapa', ['Objek', 'Kapan', 'Oleh', 'Cara'], [
      ['Perubahan kode', 'Setiap *pull request*, mulai G3', 'Satu anggota selain penulisnya', 'Review PR; CI harus hijau sebelum digabung'],
      ['Modul berisiko tinggi', adaInspeksi ? 'Sekali sebelum G3 diunggah' : 'Direncanakan sekali sebelum G3 diunggah; belum dilaksanakan', 'Seluruh anggota', 'Inspeksi formal (8.5)'],
      ['Dokumen gate', 'Paling lambat sehari sebelum unggah', 'Anggota yang tidak menulis bagian itu', 'Baca silang dengan daftar ketentuan panduan'],
      ['Konten soal dan audio', 'Sebelum tanda `draf` dilepas', 'Anggota tim, idealnya bersama guru', 'Mendengarkan audio dan mengerjakan soalnya'],
    ], [0.2, 0.25, 0.25, 0.3], { ukuran: 18 }),
    sub('8.5 Inspeksi Formal'),
    paragraf(`Objek inspeksi adalah \`otorisasi_sinkron.dart\` di \`packages/domain\` (115 baris), yaitu aturan yang menentukan kiriman latihan siapa yang diterima server. Berkas ini dipilih karena kesalahannya bisa menolak hasil latihan yang sah atau menerima kiriman dari orang yang tidak berhak (RSK-02). Moderator dan pencatat: Nadine; penulis: Zamil; inspektur: Naylla dan In Sola. ${adaInspeksi ? 'Inspeksi dilakukan' : `**Inspeksi ini belum dilaksanakan sampai ${isianDitutup || 'versi ini'}.** Caranya sudah ditetapkan,`} tanpa rapat: (1) moderator membagikan berkas dan daftar periksa (Lampiran B); (2) tiap inspektur membaca sendiri dan mengirim temuan beserta nomor barisnya secara tertulis; (3) moderator menggabungkan temuan yang sama dan menetapkan kelasnya; (4) penulis memperbaiki; (5) moderator memeriksa ulang sebelum menutup temuan. Tanggal inspeksi: ${isi(inspeksi.tanggal, 'tanggal', 'belum dilaksanakan')}; commit yang diperiksa: ${isi(inspeksi.commit, 'commit', 'belum ada')}.`),
    ...tabel('8.4', 'Log temuan inspeksi', ['No.', 'Lokasi', 'Deskripsi', 'Kelas', 'Tindakan', 'Status penutupan'], log, [0.06, 0.2, 0.32, 0.09, 0.2, 0.13], { ukuran: 17 }),
    ...(inspeksi.temuan.length ? [paragraf(`Rekap: ${hitung('kritis')} kritis, ${hitung('mayor')} mayor, ${hitung('minor')} minor, ${hitung('saran')} saran.`)] : []),
    sub('8.6 Metrik Mutu'),
    ...tabel('8.5', 'Metrik mutu, ambang, dan hasil terakhir', ['Metrik', 'Ambang', 'Cara mengukur', 'Hasil terakhir'], [
      ['M1. REQ Must yang punya kasus uji', '100%', '`periksa.mjs` menghitung dari daftar kasus uji', `${persen(ringkas.mustPunyaTc, ringkas.must.length)} (${ringkas.mustPunyaTc} dari ${ringkas.must.length})`],
      ['M2. Kasus uji REQ Must yang lulus', '100%', 'Kasus lulus ÷ seluruh kasus REQ Must; yang belum dijalankan dihitung belum lulus', `${persen(ringkas.tcMustLulus, ringkas.tcMust.length)} (${ringkas.tcMustLulus} dari ${ringkas.tcMust.length})`],
      ['M3. Cacat kritis dan mayor yang terbuka', '0', 'Jumlah *issue* terbuka berlabel `kritis` atau `mayor` di GitHub', cacat.kritisMayorTerbuka === null ? '**[ISI: jumlah dan tanggal]**' : `${cacat.kritisMayorTerbuka} terbuka dari ${cacat.total} cacat (${cacat.tanggal})`],
      ['M4. Analisis kode dan uji otomatis di `main`', '0 galat', 'Job CI pada commit terakhir', ciHijau ? 'Hijau' : `Di laptop: 0 temuan analisis, ${ringkas.totalUjiLulus}/${ringkas.totalUji} uji lulus. CI belum hijau penuh.`],
      ['M5. Percobaan latihan yang hilang saat sinkronisasi (MD-02)', '0%', '(Percobaan di HP − percobaan di server) ÷ percobaan di HP, pada TC-027 dan TC-028', `TC-028: 0%. TC-027: ${kasus.find((k) => k.id === 'TC-027').status}`],
    ], [0.27, 0.1, 0.35, 0.28], { ukuran: 17 }),
    paragraf(`${cacat.catatan ? `Catatan M3: ${cacat.catatan} ` : ''}Catatan M4: ${ci}`),
    sub('8.7 Penanganan Cacat'),
    paragraf('Cacat dicatat sebagai GitHub Issue di repositori proyek dengan isi: ID kasus uji, langkah, hasil harapan, hasil aktual, tangkapan layar, dan kelas. Data pribadi tidak boleh ikut tercatat. Cacat ditutup oleh pelapornya setelah kasus uji yang sama lulus, bukan oleh yang memperbaiki.'),
    ...tabel('8.6', 'Kelas cacat dan eskalasi', ['Kelas', 'Artinya', 'Tenggat dan eskalasi'], [
      ['Kritis', 'Hasil latihan hilang, level salah, atau data anak bocor', 'Dikabarkan ke seluruh tim saat itu juga; pekerjaan lain berhenti sampai selesai'],
      ['Mayor', 'REQ Must tidak berjalan, atau batas NFR terlampaui', 'Diperbaiki sebelum G3 diunggah; bila tidak sempat, Nadine memimpin keputusan tim dan status REQ ditulis "sebagian"'],
      ['Minor', 'Ada jalan lain, atau hanya mengganggu tampilan', 'Diperbaiki sebelum UAS bila sempat'],
      ['Saran', 'Usulan perbaikan, bukan pelanggaran', 'Dicatat; dikerjakan setelah kelas lain habis'],
    ], [0.1, 0.42, 0.48], { ukuran: 18 }),
    sub('8.8 Risiko Mutu'),
    ...tabel('8.7', 'Risiko mutu dan mitigasinya', ['ID', 'Risiko', 'Dampak', 'Mitigasi'], [
      ['RSK-02', 'Cacat sinkronisasi: percobaan ganda, remedial hilang, profil terlambat dicabut', 'Hasil latihan hilang; keputusan level salah', 'TC-027 s.d. TC-033 dan TC-037; inspeksi formal pada aturan otorisasinya (8.5)' + (adaInspeksi ? '' : ', yang belum dilaksanakan')],
      ['RSK-03', 'HP tidak bisa menjangkau server di laptop saat UAS', 'Demo berhenti', 'Uji sistem memakai *hotspot* tanpa internet yang sama dengan UAS; alamat server bisa diganti di layar masuk'],
      ['RSK-04', 'Soal dan audio masih draf buatan AI', 'Anak menerima soal keliru', 'Tanda `draf: true`; tinjauan manusia sebelum tanda dilepas; uji konten otomatis'],
      ['RSK-06', 'Repositori publik memuat data pribadi atau kredensial', 'Melanggar privasi dan UU PDP', 'Seed fiktif; `.env` tidak disimpan di Git; pemeriksaan sebelum repositori dibuka'],
      ['RSK-07', 'Kasus uji ditulis "lulus" padahal tidak', 'Klaim palsu saat UAS', 'Status otomatis dibaca dari rekaman; pembangkit dokumen berhenti bila kasus manual "lulus" tanpa bukti'],
      ['RSK-08', 'Uji sistem baru dijalankan setelah G3 diunggah', 'Cacat ditemukan terlalu dekat dengan UAS; banyak kebutuhan masih "sebagian" di G3', 'Kasus REQ Must dijalankan lebih dulu; fitur dibekukan; cacat minor ditunda'],
    ], [0.09, 0.3, 0.23, 0.38], { ukuran: 17, tanpaSpasi: true }),
  ];
}

// ============================== BAB 9 ==============================
const entitasReq = {
  'REQ-F01': 'E-02, E-04, E-05', 'REQ-F02': 'E-04, E-07, E-11', 'REQ-F03': 'E-03, E-06, E-07', 'REQ-F04': 'E-06, E-07, E-08', 'REQ-F05': 'E-04, E-09',
  'REQ-F06': 'E-05, E-08, E-09', 'REQ-F07': 'E-07, E-10', 'REQ-F08': 'E-09, E-10, E-11', 'REQ-F09': 'E-05', 'REQ-F10': 'E-02, E-04, E-11',
  'REQ-N01': 'E-08', 'REQ-N02': 'E-01, E-04, E-05', 'REQ-N03': 'E-07', 'REQ-N04': 'E-04', 'REQ-N05': 'E-06',
  'REQ-D01': 'E-02, E-04', 'REQ-D02': 'E-04', 'REQ-D03': 'E-03, E-06', 'REQ-D04': 'E-01, E-11', 'REQ-D05': 'E-02, E-04', 'REQ-D06': 'E-04, E-05', 'REQ-D07': 'E-04, E-11',
};
function bab9() {
  const baris = kebutuhan.map((r) => {
    const uc = useCase.filter((u) => u.req.includes(r.id));
    const proses = [...new Set(uc.map((u) => u.proses))];
    const ps = pspec.filter((p) => proses.some((x) => p.proses.startsWith(x))).map((p) => `PSPEC ${p.proses}`);
    const s = statusReq[r.id];
    return [r.id, r.asal.join(', '), r.prioritas, uc.map((u) => u.id).join(', '), [...proses, ...ps].join(', '), entitasReq[r.id], traceKelas[r.id], rentang(s.tc), s.status + (s.alasan.length ? ` (${s.alasan.join(', ')})` : '')];
  });
  const dipakai = new Set(Object.values(statusReq).flatMap((s) => s.alasan));
  const arti = {
    a: '(a) ada kasus uji yang gagal; lihat Tabel 7.6 dan daftar cacat',
    b: '(b) fiturnya sudah dibangun dan uji otomatisnya lulus, tetapi kasus uji sistemnya belum dijalankan di HP atau peramban',
    c: `(c) ada kriteria penerimaan yang belum diuji: ${Object.entries(belumTercakup).map(([r, t]) => `${r}, ${t}`).join('; ')}`,
  };
  const n = (s) => Object.values(statusReq).filter((x) => x.status === s).length;
  return [
    ...bab('IX', 'Matriks Ketertelusuran'),
    paragraf(`Matriks ini versi akhir: kolom Kasus uji dan Status di aplikasi terisi. "Jalan" hanya ditulis bila **semua** kasus uji kebutuhan itu lulus, termasuk uji sistemnya. Saat ini ${n('jalan')} kebutuhan jalan, ${n('sebagian')} sebagian, dan ${n('belum')} belum.`),
    ...tabel('9.1', 'Matriks ketertelusuran v3', ['REQ', 'Asal (KD/SH)', 'Prio', 'UC', 'Proses DFD', 'Entitas', 'Kelas/ Sequence', 'Kasus uji', 'Status di aplikasi'],
      baris, [0.09, 0.14, 0.075, 0.075, 0.115, 0.085, 0.165, 0.15, 0.105], { ukuran: 14 }),
    ...(dipakai.size ? [paragraf(`Alasan status: ${[...dipakai].sort().map((a) => arti[a]).join('; ')}.`, { tanpaIndent: true })] : []),
  ];
}

// ============================== BAB 10 ==============================
function bab10() {
  return [
    ...bab('X', 'Deklarasi Pemanfaatan AI'),
    paragraf('G3 disusun dengan bantuan besar dari AI. Tabel 10.1 menyebut bagian yang dibuat AI dan cara memeriksanya. Hasil uji sistem, temuan inspeksi, dan keluaran AI yang ditolak hanya diisi oleh anggota.'),
    ...tabel('10.1', 'Deklarasi AI G3', ['Artefak', 'Alat', 'Bagian yang dibuat AI', 'Cara verifikasi'], [
      ['Bab 7 dan Lampiran A', 'Claude (Anthropic) lewat Claude Code', 'Rancangan 47 kasus uji, tabel EP/BVA, decision table, dan narasi. Keputusan jumlah kasus, teknik, dan batas pengukuran disetujui Muhammad Zamil sebelum ditulis.', 'Hasil harapan diambil dari G1 dan PRD, bukan dari keluaran program. `periksa.mjs` mencocokkan tiap kasus otomatis dengan uji yang benar-benar lulus.'],
      ['Uji otomatis TC-001 s.d. TC-008', 'Claude Code', 'Kode uji `decision_table_asesmen_ulang_test.dart`', 'Dijalankan dengan `dart test`; hasil harapan dihitung dari rumus di PRD §5.6.'],
      ['Bab 8 dan Lampiran B', 'Claude Code', 'Rencana SQA, daftar periksa inspeksi, dan format log. Temuan inspeksi tidak dibuat AI.', pembagianDisetujui ? 'Rencana: dibaca silang oleh penanggung jawab SQA sebelum unggah.' : kosongkan('baca silang', 'Baca silang oleh penanggung jawab SQA belum dilaksanakan.')],
      ['Bab 9', 'Claude Code', 'Pembangkit matriks; status dihitung dari hasil uji', 'Kolom lama sama dengan G2; status tidak bisa "jalan" bila ada uji yang belum lulus.'],
      ['Kode aplikasi dan konten seed', 'Claude Code', 'Sebagian besar kode serta draf soal dan audio', `Uji otomatis (Tabel 7.6) dan tanda \`draf: true\` pada konten. ${inspeksi.temuan.length >= 5 ? 'Inspeksi formal pada aturan otorisasi sinkronisasi (8.5).' : 'Inspeksi formal (8.5) belum dilaksanakan.'}`],
      ['Perbaikan cacat dan pencarian cacat', 'Claude Code', 'Menemukan issue #2 dan #3 dengan membandingkan kode dan prototipe tampilan; menulis perbaikan issue #2 (PR #4) beserta ujinya', 'Uji dibuat gagal dulu, lalu lulus setelah perbaikan; CI hijau; PR ditinjau Nadine. Uji ulang di HP belum dilaksanakan.'],
      ...(isianDitutup ? [['Penutupan dokumen ini', 'Claude Code', 'Menulis keterangan "belum dilaksanakan" pada bagian yang isiannya belum diterima dari anggota, atas keputusan Muhammad Zamil', '`periksa.mjs` mendaftar setiap isian yang kosong. Pemakaian AI oleh tiga anggota lain belum dilaporkan, sehingga belum tercantum di tabel ini.']] : []),
    ].map((b) => [b[0], b[1], b[2].replace('47', String(kasus.length)), b[3]]), [0.17, 0.15, 0.34, 0.34], { ukuran: 18 }),
    captionTabel('10.2', 'Keluaran AI yang ditolak atau dikoreksi anggota saat meninjau G3'),
    ...tabel(null, null, ['Anggota', 'Keluaran AI', 'Alasan ditolak', 'Yang kami lakukan'],
      Object.entries(penolakanAI).map(([n, p]) => [n, ...(p ?? (isianDitutup ? ['Belum dilaksanakan: contohnya belum ditulis anggota ini', '—', '—'] : ['**[ISI]**', '**[ISI]**', '**[ISI]**']))]), [0.2, 0.3, 0.27, 0.23], { ukuran: 18, tanpaSpasi: true }),
  ];
}

// ============================== LAMPIRAN ==============================
const kosong = (n, k) => Array.from({ length: n }, (_, i) => [String(i + 1), ...Array(k).fill('')]);
function lampiran() {
  return [
    tanpaNomor('Lampiran A — Rincian Kasus Uji'),
    paragraf('Kasus otomatis dijalankan dengan perintah di baris Langkah. Untuk uji server, nyalakan dulu PostgreSQL (`docker compose up -d --wait postgres`) dan muat `. ./jeniuzkids_server/env-lokal.sh` dari akar repositori. Uji ini membuat basis data sementara sendiri, sehingga data demo tidak berubah. Uji manual dikerjakan dalam urutan ini agar prasyaratnya terpenuhi: (1) TC-011, 012, 020, 023; (2) Reset Data Demo, lalu TC-026, 029, 018, 046, 034; (3) Reset, lalu TC-019, 035, 036; (4) Reset, lalu TC-040, 042, 043, 045, 047. TC-027 memakai HP tersendiri dan direncanakan ditutup pada 2 Januari 2027.', { tanpaIndent: true }),
    ...kasus.flatMap((k) => kartu(k)),

    tanpaNomor('Lampiran B — Daftar Periksa Inspeksi'),
    paragraf('Berkas: `packages/domain/lib/src/otorisasi_sinkron.dart`. Setiap inspektur mengisi daftar ini sendiri dan mencatat nomor barisnya. Jawaban "tidak" atau "ragu" menjadi bahan temuan di Tabel 8.4.', { tanpaIndent: true }),
    ...tabel('B.1', 'Daftar periksa otorisasi_sinkron.dart', ['No.', 'Pertanyaan', 'Rujukan', 'Ya / Tidak / Ragu', 'Baris'], [
      ['Apakah kiriman untuk siswa yang tidak berstatus Aktif selalu ditolak?', 'PRD §5.8, §5.11'],
      ['Apakah Wali hanya bisa mengirim latihan anaknya sendiri?', 'REQ-N02'],
      ['Apakah Relawan TBM hanya bisa mengirim untuk Siswa Binaan, yaitu persetujuan wali disetujui dan izin TBM aktif?', 'REQ-F09, PRD §5.9'],
      ['Setelah izin TBM dicabut, apakah yang dibandingkan waktu kerja asli, bukan waktu tiba di server?', 'ADR-0003, TC-037'],
      ['Bagaimana bila jam di HP salah, misalnya waktu kerja di masa depan atau terlalu lampau?', 'ADR-0003'],
      ['Apakah peran selain Wali dan Relawan TBM selalu ditolak?', 'REQ-N02'],
      ['Apakah latihan ditolak bila asesmen awal belum disahkan atau babnya di atas level aktif?', 'PRD §5.2, §5.3'],
      ['Apakah skor di luar 0–100 ditolak, dan 0 serta 100 diterima?', 'REQ-F05'],
      ['Apakah aturan pencabutan profil sejalan dengan aturan penerimaan kiriman?', 'PRD §5.8'],
      ['Apakah berkas ini bebas dari basis data, jaringan, dan pembacaan jam sistem?', 'ADR-0008'],
      ['Apakah setiap penolakan memakai kode galat yang tepat?', 'PRD §8'],
      ['Apakah nama dan komentar memakai istilah glosarium dan sesuai dengan yang dilakukan kode?', 'CONTEXT.md'],
    ].map(([t, r], i) => [String(i + 1), t, r, '', '']), [0.06, 0.48, 0.18, 0.14, 0.14], { ukuran: 18 }),

    tanpaNomor('Lampiran C — Lembar Pencatatan Uji'),
    ...tabel('C.1', 'Catatan harian TC-027 (tujuh hari tanpa internet)', ['No.', 'Tanggal dan jam', 'Bab', 'Skor', 'Audio berbunyi?', 'Mode pesawat tetap menyala?', 'Paraf'], kosong(10, 6), [0.07, 0.24, 0.1, 0.1, 0.16, 0.21, 0.12], { ukuran: 18 }),
    ...tabel('C.2', 'Hasil akhir TC-027', ['Percobaan di catatan', 'Percobaan di server', 'Hilang', 'Ganda', 'Lama tanpa internet (jam)'], [['', '', '', '', '']], [0.22, 0.22, 0.14, 0.14, 0.28], { ukuran: 18 }),
    ...tabel('C.3', 'Pengukuran waktu (detik) dari rekaman layar', ['Kasus uji', 'Yang diukur', 'Batas', '1', '2', '3', '4', '5'], [
      ['TC-011', 'Tekan "Daftarkan" sampai siswa tampil', '2,0', '', '—', '—', '—', '—'],
      ['TC-020', 'Tekan "Sahkan" sampai level tampil', '1,0', '', '—', '—', '—', '—'],
      ['TC-026', 'Buka bab sampai soal pertama tampil', '1,5', '', '', '', '', ''],
      ['TC-026', 'Jawaban terakhir sampai skor tampil', '1,5', '', '', '', '', ''],
      ['TC-029', 'Selesai mengirim sampai status berubah', '1,0', '', '—', '—', '—', '—'],
      ['TC-036', 'Tekan "Perbarui data anak" sampai Budi hilang', '1,0', '', '—', '—', '—', '—'],
      ['TC-042', 'Angka PIN terakhir sampai peta bab tampil', '3,0', '', '', '', '', ''],
      ['TC-047', 'Muat ulang sampai semua rombel tampil', '2,0', '', '', '', '', ''],
    ], [0.11, 0.39, 0.1, 0.08, 0.08, 0.08, 0.08, 0.08], { ukuran: 18 }),

    tanpaNomor('Lampiran D — Berkas Sumber'),
    ...tabel(null, null, ['Berkas di `Dokumen Proyek RPL/sumber-g3/`', 'Isi'], [
      ['`isi/kasus.mjs`', 'Satu-satunya sumber kasus uji; Tabel 7.6, Bab 9, dan Lampiran A dibangkitkan dari sini'],
      ['`hasil-uji.json`, `rekam-uji.sh`', 'Rekaman hasil uji otomatis (nama uji, hasil, commit, tanggal) dan skrip perekamnya'],
      ['`hasil-manual.json`', 'Hasil uji sistem: status, hasil aktual, penguji, tanggal'],
      ['`isi/tim.mjs`', 'Temuan inspeksi, perangkat uji, jumlah cacat, dan keluaran AI yang ditolak'],
      ['`periksa.mjs`', 'Pemeriksa ketentuan: cakupan REQ, kasus negatif, baris decision table, dan bukti tiap status "lulus"'],
      ['`bangun.sh`', 'Membangun ulang dokumen ini'],
    ], [0.4, 0.6], { ukuran: 18, tanpaSpasi: true }),
  ];
}

// ============================== RAKIT ==============================
const isiBadan = [...bab0(), ...bab7(), ...bab8(), ...bab9(), ...bab10(), ...lampiran()];
const kaki = () => ({ default: new Footer({ children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ children: [PageNumber.CURRENT], font: FONT, size: 22 })] })] }) });
const halamanA4 = { size: { width: 11906, height: 16838 }, margin: { top: 1417, bottom: 1417, left: 1701, right: 1417, footer: 567 } };

const doc = new Document({
  creator: 'Kelompok CeRiMut', title: 'RPL20251_UG1_Cerimut_G3_v1', description: 'G3 — Rencana Uji dan SQA',
  styles: {
    default: { document: { run: { font: FONT, size: 24 } } },
    paragraphStyles: [
      { id: 'Heading1', name: 'Heading 1', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 28, bold: true }, paragraph: { spacing: { before: 0, after: 240 }, keepNext: true, outlineLevel: 0 } },
      { id: 'Heading2', name: 'Heading 2', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 24, bold: true }, paragraph: { spacing: { before: 200, after: 80 }, keepNext: true, outlineLevel: 1 } },
      { id: 'Heading3', name: 'Heading 3', basedOn: 'Normal', next: 'Normal', quickFormat: true, run: { font: FONT, size: 24, bold: true }, paragraph: { spacing: { before: 120, after: 60 }, keepNext: true, outlineLevel: 2 } },
    ],
  },
  sections: [
    { properties: { page: halamanA4 }, footers: { default: new Footer({ children: [new Paragraph({ children: [] })] }) },
      children: [...sampul(), new Paragraph({ children: [new PageBreak()] }), ...halamanDaftarIsi(daftarIsi)] },
    { properties: { page: { ...halamanA4, pageNumbers: { start: 1, formatType: NumberFormat.DECIMAL } } }, footers: kaki(), children: isiBadan },
  ],
});

writeFileSync('daftar-isi.json', JSON.stringify(daftarIsi, null, 1));
writeFileSync(KELUARAN, await Packer.toBuffer(doc));
console.log('Ditulis', KELUARAN);
