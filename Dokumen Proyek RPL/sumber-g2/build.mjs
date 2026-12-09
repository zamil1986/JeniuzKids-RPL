// Membangkitkan RPL20251_UG1_Cerimut_G2_v1.docx (snapshot G2: Bab 0, VI, IX, X, lampiran). Jalankan lewat bangun.sh.
import { writeFileSync, readFileSync, existsSync, mkdirSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
import { Document, Packer, Paragraph, TextRun, AlignmentType, ImageRun, Footer, PageNumber, NumberFormat, PageBreak } from 'docx';
import { FONT, judulBab, judulTanpaNomor, subbab, subsubbab, paragraf, daftar, tabel, tabelLabel, gambar, gambarGrid, tabelPolos, runs } from './gaya.mjs';
import { kebutuhan } from '../sumber-g1/isi/kebutuhan.mjs';
import { useCase, pspec } from '../sumber-g1/isi/model.mjs';
import { kelas, komponen, node } from './isi/oo.mjs';
import { temuan, perubahan, traceKelas, statusAplikasi } from './isi/bab6.mjs';

const KELUARAN = '../RPL20251_UG1_Cerimut_G2_v1.docx';
const halaman = existsSync('halaman.json') ? JSON.parse(readFileSync('halaman.json', 'utf8')) : {};
const daftarIsi = [];
// Diagram tinggal di folder `diagram/g2` di root repo.
const DIAGRAM = '../../diagram/g2';
const png = (n) => `${DIAGRAM}/png/${n}.png`;

// Diagram lebar diputar 90° agar teksnya terbaca di A4 (dipecah/diputar, bukan dikecilkan).
mkdirSync(`${DIAGRAM}/png-putar`, { recursive: true });
function putar(n) {
  const keluar = `${DIAGRAM}/png-putar/${n}.png`;
  execFileSync('sips', ['-r', '270', png(n), '--out', keluar], { stdio: 'ignore' });
  return keluar;
}

const bab = (r, j) => { daftarIsi.push({ level: 1, teks: `BAB ${r} ${j.toUpperCase()}`, cari: `BAB ${r}` }); return judulBab(r, j); };
const sub = (t) => { daftarIsi.push({ level: 2, teks: t, cari: t }); return subbab(t); };
const tanpaNomor = (t, pisah = true) => { daftarIsi.push({ level: 1, teks: t.toUpperCase(), cari: t.toUpperCase() }); return judulTanpaNomor(t, pisah); };
const pisahHalaman = () => new Paragraph({ children: [new PageBreak()] });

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
    p('G2 — MODEL BERORIENTASI OBJEK', { size: 28, after: 160 }),
    p('JeniuzKids (dulu CeRiMut): Aplikasi Asesmen, Pengelompokan Level (TaRL),', { size: 24, bold: false }),
    p('dan Latihan Literasi–Numerasi Anak SD Berbasis Offline-First', { size: 24, bold: false, after: 80 }),
    p('Versi 1.0 · 3 Desember 2026', { size: 22, bold: false, after: 300 }),
    new Paragraph({ alignment: AlignmentType.CENTER, spacing: { after: 300 }, children: [new ImageRun({ type: 'png', data: readFileSync('aset/logo-udinus.png'), transformation: { width: 180, height: 188 } })] }),
    p('Kelompok CeRiMut (Kelas UG1):', { after: 80 }),
    tabelPolos(anggota.map(([n, nim], i) => [`**${i + 1}. ${n}**`, `**${nim}**`]), [5200, 2600], 24),
    p('Dosen Pengampu:', { before: 300 }),
    p('Fahri Firdausillah, S.Kom., M.Cs.', { after: 600 }),
    p('PROGRAM STUDI TEKNIK INFORMATIKA'), p('FAKULTAS ILMU KOMPUTER'), p('UNIVERSITAS DIAN NUSWANTORO'), p('SEMARANG'), p('2026'),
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
    paragraf('Produk berganti nama dari CeRiMut menjadi **JeniuzKids** (ADR-0008); CeRiMut tetap nama kelompok. Lingkup sama dengan G1: satu siklus TaRL Literasi Membaca dan Numerasi Dasar, dari Asesmen Awal, latihan *offline* di HP Bersama, sinkronisasi, sampai Asesmen Ulang bertoken dan keputusan naik level atau Remedial Bab. Permukaannya **JeniuzKids** (Android, wajib jalan *offline*) dan **JeniuzKids Sekolah** (web guru dan kepala sekolah). Dokumen ini *snapshot* G2: Bab 6 baru, Bab 9 dan 10 diperbarui; Bab 1–5 tetap seperti G1 v2.'),
    sub('0.2 Riwayat Versi'),
    ...tabel('0.1', 'Riwayat versi dokumen', ['Versi', 'Tanggal', 'Gate', 'Ringkasan perubahan dan alasan', 'Dikerjakan oleh'], [
      ['0.1–1.1', '3–21 Okt 2026', 'P03–G1', 'Kajian domain (KD-01..KD-29), 22 kebutuhan, model terstruktur, desain konseptual, matriks ketertelusuran.', 'Seluruh anggota'],
      ['2.0', '16 Nov 2026', 'G1 (revisi)', 'Diselaraskan dengan PRD v2; diagram dibuat ulang dengan berkas sumber; rujukan diverifikasi.', 'Muhammad Zamil, dibantu Claude'],
      ['G2 1.0', '3 Des 2026', 'G2', 'Bab 6 baru (model OO per 4+1 view, validasi konsistensi, perubahan dari G1); traceability v2; deklarasi AI. Alasan: gate G2 dan perubahan stack ADR-0008.', 'Muhammad Zamil, dibantu Claude — *[KONFIRMASI TIM]*'],
    ], [0.1, 0.13, 0.1, 0.47, 0.2], { ukuran: 18 }),
    sub('0.3 Pembagian Kerja G2'),
    ...tabel('0.2', 'Pembagian kerja G2 (class diagram dikerjakan bersama) *[KONFIRMASI TIM]*', ['Anggota', 'Bagian G2', 'Peran tambahan'], [
      ['Muhammad Zamil (A11.2025.16473)', 'Class diagram (bersama), SEQ-03 sinkronisasi, component & deployment, pemeriksa konsistensi `periksa.mjs`', 'Penanggung jawab keselarasan model ↔ aplikasi'],
      ['Naylla Aura Prastica (A11.2025.16286)', 'Class diagram (bersama), SEQ-01, SEQ-04, SEQ-05 (asesmen), STM-02 sesi', 'Pembaca dalam sesi validasi'],
      ['In Sola Scriptura (A11.2025.16563)', 'Class diagram (bersama), SEQ-02 latihan offline, STM-01 status belajar, SEQ-06', 'Pencocok dalam sesi validasi'],
      ['Nadine Berliana Haty Imany (A11.2025.16285)', 'Class diagram (bersama), activity diagram, SEQ-07, STM-03 persetujuan, traceability v2', 'Pemeriksa daftar §6 sebelum unggah'],
    ], [0.32, 0.45, 0.23], { ukuran: 18 }),
    sub('0.4 Tindak Lanjut Review G1'),
    ...tabel('0.3', 'Temuan Review G1 (P09) dan tindak lanjutnya', ['No.', 'Temuan dosen', 'Tindak lanjut', 'Lokasi'], [
      ['1', '*[ISI: temuan Review G1 dari dosen]*', '*[ISI]*', '*[ISI]*'],
      ['2', '*[ISI]*', '*[ISI]*', '*[ISI]*'],
    ], [0.07, 0.38, 0.4, 0.15], { ukuran: 18, tanpaSpasi: true }),
  ];
}

// ============================== BAB 6 ==============================
function bab6() {
  const g = (n, nomor, judul, tanya, baca, lebar = 15.5, maks = 21) => gambar(png(n), nomor, judul, [tanya, baca], lebar, maks);
  const gp = (n, nomor, judul, tanya, baca) => gambar(putar(n), nomor, judul, [tanya, baca], 15.5, 19.6, { pisah: true });
  const gt = (n, nomor, judul, tanya, baca) => gambar(png(n), nomor, judul, [tanya, baca], 15.5, 19.6, { pisah: true });
  return [
    ...bab('VI', 'Model Berorientasi Objek'),
    sub('6.1 Peta Model menurut 4+1 View'),
    paragraf('Bab ini disusun per *view* (Kruchten, 4+1). Class, component, dan deployment diagram dibangkitkan dari satu kamus model (`isi/oo.mjs`); diagram lain diperiksa terhadap kamus itu oleh `periksa.mjs` (6.7). CLS-xx adalah kode kelas (Lampiran B); SEQ-xx dan STM-xx nomor sequence dan state machine.'),
    ...tabel('6.1', 'Peta 4+1 view dokumen G2', ['View', 'Pertanyaan yang dijawab', 'Diagram', 'Pembaca utama'], [
      ['Logis (6.3)', 'Objek apa yang bertanggung jawab atas aturan apa?', 'Gambar 6.1–6.4 class diagram', 'Pemrogram `packages/domain`'],
      ['Proses (6.4)', 'Siapa memanggil siapa, kapan aturan gagal, dan status apa yang berubah?', 'Gambar 6.5–6.11 sequence (SEQ-01..07), 6.12 activity, 6.13–6.15 state machine (STM-01..03)', 'Pemrogram endpoint & layar, penguji G3'],
      ['Pengembangan (6.5)', 'Di paket mana tiap kelas tinggal dan antarmuka apa yang dipakai?', 'Gambar 6.16 component', 'Seluruh tim (pembagian repo)'],
      ['Fisik (6.5)', 'Di gawai mana tiap komponen berjalan dan lewat protokol apa?', 'Gambar 6.17 deployment', 'Penyiap demo UAS'],
      ['Skenario (6.6)', 'Use case mana yang dibuktikan oleh diagram mana?', 'Tabel 6.3', 'Dosen, penguji'],
    ], [0.15, 0.37, 0.3, 0.18], { ukuran: 18 }),

    sub('6.2 Perbandingan Pendekatan dan Identifikasi Objek'),
    paragraf('G1 memandang JeniuzKids sebagai aliran data, yang menyembunyikan dua hal paling rawan di domain ini. Pertama, **status berjenjang**: siswa, sesi asesmen ulang, status bab, dan persetujuan wali masing-masing hanya boleh berpindah lewat transisi tertentu, padahal PSPEC G1 menyebar pemeriksaannya ke beberapa proses. Di model OO pemeriksaan itu milik satu objek (`Siswa.hitungUlangStatus()`, `SesiAsesmenUlang.mulai()`), sehingga transisi terlarang ditolak di satu tempat. Kedua, **hak akses per peran**: "wali hanya anaknya, relawan hanya siswa binaan sebelum izin dicabut, perangkat kelas tidak boleh membaca skor" menjadi rantai `if peran == …` di setiap proses DFD; di model OO aturan itu menjadi operasi polimorfik `Akun.bolehMelihat()` yang dioverride kelima subkelas.'),
    paragraf('Bagian yang **tetap prosedural**, dengan sengaja: (1) **pelaporan dan Metrik Dampak** (UC-09, REQ-F10) adalah agregasi `GROUP BY` atas `riwayat_latihan` dan `riwayat_asesmen`; membungkusnya dengan kelas tidak menambah apa pun, jadi `PelaporanEndpoint` berupa kueri SQL dan tidak punya sequence. (2) **Aturan bisnis** di `packages/domain` ditulis sebagai fungsi murni tanpa I/O dan tanpa `DateTime.now()` (ADR-0001, ADR-0008). Tujuh kelas «kebijakan» di Gambar 6.4 tidak menyimpan state; mereka wadah fungsi murni yang bisa diuji dengan tabel. (3) **Sinkronisasi batch** adalah *transaction script* di `SinkronisasiEndpoint`: satu transaksi yang memanggil objek domain per item (SEQ-03). (4) Batasan data tetap dijaga juga oleh CHECK di PostgreSQL sebagai pertahanan kedua.'),
    paragraf('Objek diidentifikasi dari kata benda glosarium (`CONTEXT.md`) dan narasi kajian domain, bukan dari ERD. Hasilnya 28 kelas dari 11 entitas ERD. Selisihnya ada di Tabel B.1 (Lampiran B).'),

    sub('6.3 View Logis: Class Diagram'),
    paragraf('Diagram dipecah empat agar terbaca di A4. Kotak «rujukan» digambar lengkap di diagram lain; tipe parameter tidak digambar (signatur lengkap di `isi/oo.mjs`). Jawaban tiap kelas atas "kamu bisa melakukan apa?" ada di Tabel B.2.'),
    ...g('6-1-kelas-materi-latihan', '6.1', 'Class diagram: materi dan latihan', 'Bagaimana satu percobaan di HP menjadi Skor Bab dan penanda remedial?', '`PercobaanLatihan` tidak pernah diubah (append-only); `StatusBabSiswa` yang berubah lewat `terapkanPercobaan()`. Dua kelas bertanda «apps/mobile» hidup di HP: `ProfilAnak` membuka profil dengan PIN dan menghitung progres *perkiraan*, `AntreanTertunda` menahan percobaan sampai ada ack server.'),
    ...g('6-2-kelas-akun-siswa', '6.2', 'Class diagram: akun, rombel, dan siswa', 'Siapa boleh menangani siswa mana, dan objek mana yang memegang status belajar?', 'Pewarisan `Akun` menggantikan kolom `peran`: tiap subkelas menjawab `bolehMelihat()` dengan aturannya sendiri. `Siswa` adalah satu-satunya pemilik `statusBelajar`; komposisi ke `PersetujuanWali` dan `PinProfil` berarti keduanya hilang bersama siswa (anonimisasi). Agregasi `Rombel`–`Siswa` dibatasi 28 siswa AKTIF, dijaga `bisaMenerima()`.', 13.5, 19),
    ...g('6-3-kelas-asesmen', '6.3', 'Class diagram: asesmen ulang', 'Apa yang terjadi pada token sampai menjadi riwayat asesmen?', 'Satu `SesiAsesmenUlang` paling banyak disahkan menjadi satu `RiwayatAsesmen`. Status sesi (enum `StatusSesi`) hanya berubah lewat lima operasinya; urutannya ada di STM-02.'),
    ...g('6-4-kelas-kebijakan', '6.4', 'Class diagram: kebijakan aturan bisnis', 'Di mana aturan angka (85, 80, 40/60, 60 menit) dihitung?', 'Semua ambang dihitung di tujuh kelas «kebijakan» di `packages/domain`, yang dipanggil sama persis oleh server, HP, dan web. `PenilaiAsesmenAwal/Ulang` bergantung pada `KebijakanProgres.bulatkan()` sehingga pembulatan *half-up* 2 desimal hanya ada di satu tempat.', 14, 13),

    sub('6.4 View Proses: Sequence, Activity, dan State Machine'),
    paragraf('Tujuh skenario dipilih dari use case dengan kolaborasi terbanyak. Lifeline selalu objek dari class diagram, «endpoint» Serverpod dari PRD §8, atau «layar»; tidak ada lifeline "Sistem". Setiap sequence memuat jalur gagal dari aturan bisnis nyata dalam fragmen `alt`/`opt`. SEQ-06 dan SEQ-07 yang pendek tampil lebih dulu; sequence lebar menempati satu halaman penuh, sebagian diputar 90°.'),
    ...gambarGrid([[png('6-5-seq-simpan-bab'), '6.5', 'SEQ-06 Simpan bab (UC-03)'], [png('6-6-seq-anonimkan'), '6.6', 'SEQ-07 Status keanggotaan dan anonimisasi (UC-10)']], 7.2),
    paragraf('**Pertanyaan yang dijawab:** apa syarat materi masuk paket, dan kapan anonimisasi boleh jalan? **Bacaannya:** `ValidatorMateri` mengembalikan semua pelanggaran sekaligus. Anonimisasi hanya untuk siswa LULUS/PINDAH, oleh Kepala Sekolah, setelah nama diketik ulang.'),
    ...gp('6-7-seq-daftar-asesmen-awal', '6.7', 'SEQ-01 Daftarkan siswa dan sahkan Asesmen Awal (UC-01, UC-02)', 'Kapan pendaftaran dan pengesahan level ditolak?', 'Kuota diperiksa `Rombel`, bukan endpoint. Pada asesmen awal, istilah klinis diperiksa sebelum pilihan level; level yang berbeda dari rekomendasi tanpa catatan ditolak 422. Hanya jalur sah yang memanggil `tetapkanLevelAwal()` (transisi pertama STM-01).'),
    ...gp('6-8-seq-latihan-offline', '6.8', 'SEQ-02 Ganti profil dan latihan offline (UC-04)', 'Apa yang terjadi di HP tanpa internet, dan apa yang dijaga server saat paket diunduh?', 'Bagian atas satu-satunya yang butuh sinyal: server menolak paket untuk anak orang lain (403), siswa yang belum asesmen awal (422), atau level di atas level aktif (403). Bagian bawah berjalan penuh tanpa internet: PIN dicocokkan dengan jeda 30 detik, skor dihitung `PercobaanLatihan.dariJawaban()`, lalu masuk `AntreanTertunda`.'),
    ...gp('6-9-seq-sinkronisasi', '6.9', 'SEQ-03 Sinkronisasi batch latihan (UC-05)', 'Bagaimana batch dari banyak HP diterima tanpa duplikat, tanpa data tak berhak, dan tanpa menghapus remedial secara keliru?', 'Tiap item diputuskan `OtorisasiItemSinkron` menjadi DUPLIKAT (tetap di-ack), DITOLAK (batch jalan terus), atau DITERIMA. Fragmen `opt` memperlihatkan aturan ADR-0003: penanda Remedial Bab hanya hilang bila percobaan tuntas dikerjakan *sesudah* penanda dipasang. Status belajar dihitung ulang dalam transaksi yang sama (MD-04).'),
    ...gt('6-10-seq-token-sesi', '6.10', 'SEQ-04 Token dan sesi asesmen ulang di Perangkat Kelas (UC-07)', 'Kapan token ditolak, dan apa yang tidak boleh sampai ke Perangkat Kelas?', 'Tiga jalur gagal token: tidak dikenal/terpakai/kedaluwarsa (422), perangkat rombel lain (403), serta kunci numpad 60 detik setelah 5 kali salah. Soal dikirim lewat `Soal.tanpaKunci()` sehingga kunci jawaban tidak pernah meninggalkan server.'),
    ...gp('6-11-seq-sahkan-asesmen-ulang', '6.11', 'SEQ-05 Pengesahan asesmen ulang (UC-08)', 'Bagaimana Nilai Total menjadi naik level atau Remedial Bab?', 'Empat penolakan berurutan (peran, prasyarat, istilah klinis, observasi Level 1) mendahului perhitungan. Cabang gagal memasang remedial hanya pada bab < 80 dan menuntaskan bab ≥ 80 (MD-05), lalu menaikkan gagal beruntun, yang memicu Perlu Pendampingan Khusus.'),
    ...g('6-12-aktivitas-siklus', '6.12', 'Activity diagram berswimlane: siklus latihan sampai keputusan asesmen ulang', 'Di titik mana tanggung jawab berpindah antarpelaku?', 'Lajur Pendamping berarti Wali atau Relawan TBM. Tiga perpindahan lajur (Pendamping → Server, Guru → Siswa, Siswa → Guru) dulu berupa kertas atau WhatsApp (Flow Map as-is G1). Guru hanya muncul di titik keputusan. Setiap langkah dipetakan ke pesan sequence di `isi/validasi.mjs`.', 13.5, 21),
    ...g('6-13-state-status-belajar', '6.13', 'STM-01 Status belajar siswa (atribut `Siswa.statusBelajar`)', 'Transisi status belajar apa yang sah, dan apa pemicunya?', 'Setiap transisi berlabel operasi `Siswa` + syarat. Tidak ada transisi dari SIAP_ASESMEN_ULANG kembali ke BERLATIH lewat sinkronisasi, karena Skor Bab tertinggi tidak pernah turun. LULUS_FASE satu-satunya akhir; status keanggotaan LULUS/PINDAH membekukan status belajar tanpa mengubahnya.', 15.5, 10),
    ...gambarGrid([[png('6-14-state-sesi'), '6.14', 'STM-02 Status sesi asesmen ulang'], [png('6-15-state-persetujuan'), '6.15', 'STM-03 Status persetujuan wali']], 7.2),
    paragraf('**Pertanyaan yang dijawab:** bagaimana sesi dan persetujuan berakhir? **Bacaannya:** sesi berakhir di DISAHKAN atau KEDALUWARSA; transisi DIKERJAKAN → KEDALUWARSA adalah usulan G2 untuk menutup *state* buntu (Tabel 6.4). Persetujuan berakhir saat siswa dianonimkan; izin TBM adalah atribut yang diatur di dalam DISETUJUI, bukan *state* sendiri.'),

    sub('6.5 View Pengembangan dan View Fisik'),
    ...g('6-16-komponen', '6.16', 'Component diagram', 'Di paket mana tiap kelas tinggal, dan siapa bergantung pada siapa?', 'Tidak ada panah dari `packages/domain` ke komponen lain: aturan bisnis tidak bergantung pada Serverpod, DB, atau Flutter. Ketiga pemakai (`server`, `mobile`, `web`) memakai antarmuka `IAturanDomain` yang sama. Penyimpanan berkas form fisik muncul sebagai komponen tersendiri di balik `IPenyimpananBerkas` agar bisa diganti ke S3.', 8, 15),
    ...g('6-17-deployment', '6.17', 'Deployment diagram (demo UAS)', 'Di gawai mana tiap komponen berjalan, dan sambungan mana yang boleh putus?', 'Satu APK dipasang di dua jenis node: HP Bersama (boleh *offline* berhari-hari) dan Perangkat Kelas (wajib *online* saat asesmen ulang). `packages/domain` ikut ke tiga artefak. Protokol ditulis HTTP(S) karena ADR-0008 menyebut tautan HTTPS sedangkan roadmap K-1 mengusulkan jaringan lokal tanpa internet; keputusan K-1 masih terbuka.'),

    sub('6.6 View Skenario'),
    ...tabel('6.2', 'Arsitektur G1 v2 dan padanannya di G2', ['G1 v2 (Gambar 5.1, DFD)', 'G2 (component)'], [
      ['P-1 Kelola rombel, siswa & persetujuan', '`RombelPdpEndpoint` + `Rombel`, `Siswa`, `PersetujuanWali`'],
      ['P-2 Asesmen awal', '`AsesmenEndpoint.sahkanAsesmenAwal` + `PenilaiAsesmenAwal`'],
      ['P-3 Kelola bab, soal & paket', '`MateriPaketEndpoint` + `ValidatorMateri`, `PaketOffline`'],
      ['P-4 Latihan offline & sinkronisasi', '`apps/mobile` (`ProfilAnak`, `AntreanTertunda`) + `SinkronisasiEndpoint`'],
      ['P-5 Asesmen ulang & pengesahan', '`AsesmenEndpoint` + `PenerbitToken`, `PenilaiAsesmenUlang`'],
      ['P-6 Pelaporan & anonimisasi', '`PelaporanEndpoint` (prosedural), `RombelPdpEndpoint.anonimkanSiswa`'],
    ], [0.4, 0.6], { ukuran: 18 }),
    ...tabel('6.3', 'Use case dan diagram yang membuktikannya', ['UC', 'Diagram', 'Catatan'], [
      ['UC-01, UC-02', 'SEQ-01, STM-01', ''], ['UC-03', 'SEQ-06', ''], ['UC-04', 'SEQ-02, activity', ''], ['UC-05', 'SEQ-03, activity', ''],
      ['UC-06', 'STM-03, SEQ-03 (izin TBM)', 'Tanpa sequence: transisinya sederhana dan sudah lengkap di STM-03.'],
      ['UC-07', 'SEQ-04, STM-02, activity', ''], ['UC-08', 'SEQ-05, STM-01, activity', ''],
      ['UC-09', '— (prosedural)', 'Agregasi SQL; hak lihat dijaga `Akun.bolehMelihat()` (6.2).'],
      ['UC-10', 'SEQ-07, STM-03', ''],
    ], [0.17, 0.35, 0.48], { ukuran: 18 }),

    sub('6.7 Validasi Konsistensi'),
    paragraf('Validasi dilakukan dua cara. Pertama, `periksa.mjs` memeriksa secara tekstual: setiap pesan ke objek harus berupa operasi kelasnya (termasuk warisan), setiap kelas dan operasi harus muncul di sequence atau state machine, setiap *state* harus nilai enum milik atribut kelas, setiap transisi berlabel pemicu dan *guard* serta tanpa *state* buntu, setiap langkah activity punya pesan sequence, setiap kelas berumah di komponen, dan setiap komponen di-deploy ke node. Kedua, temuan yang tidak bisa dicek otomatis (state buntu, aturan tanpa kelas, protokol) dicatat saat penyusunan. Tabel 6.4 mencatat temuan dan tindakannya; versi akhir lolos `periksa.mjs` dengan 0 temuan. *[KONFIRMASI TIM: lakukan sesi baca-berdampingan (satu membacakan, satu mencocokkan) dan tambahkan temuannya.]*'),
    ...tabel('6.4', 'Validasi konsistensi lima pasangan diagram', ['Pasangan', 'Yang dicek', 'Temuan', 'Tindakan'],
      temuan.map((t) => [`**${t.pasangan}**`, t.cek, t.temuan, t.tindakan]), [0.13, 0.2, 0.35, 0.32], { ukuran: 16 }),

    sub('6.8 Perubahan dari G1 dan Keselarasan dengan Aplikasi'),
    ...tabel('6.5', 'Daftar perubahan model terhadap G1 v2', ['No.', 'Di G1 v2', 'Di G2', 'Alasan / rujukan'],
      perubahan.map((p, i) => [String(i + 1), p[0], p[1], p[2]]), [0.06, 0.29, 0.33, 0.32], { ukuran: 16 }),
    paragraf(statusAplikasi),
  ];
}

// ============================== BAB 9 ==============================
const entitasReq = {
  'REQ-F01': 'E-02, E-04, E-05', 'REQ-F02': 'E-04, E-07, E-11', 'REQ-F03': 'E-03, E-06, E-07', 'REQ-F04': 'E-06, E-07, E-08', 'REQ-F05': 'E-04, E-09',
  'REQ-F06': 'E-05, E-08, E-09', 'REQ-F07': 'E-07, E-10', 'REQ-F08': 'E-09, E-10, E-11', 'REQ-F09': 'E-05', 'REQ-F10': 'E-02, E-04, E-11',
  'REQ-N01': 'E-08', 'REQ-N02': 'E-01, E-04, E-05', 'REQ-N03': 'E-07', 'REQ-N04': 'E-04', 'REQ-N05': 'E-06',
  'REQ-D01': 'E-02, E-04', 'REQ-D02': 'E-04', 'REQ-D03': 'E-03, E-06', 'REQ-D04': 'E-01, E-11', 'REQ-D05': 'E-02, E-04', 'REQ-D06': 'E-04, E-05', 'REQ-D07': 'E-04, E-11',
};
function barisTrace() {
  return kebutuhan.map((r) => {
    const uc = useCase.filter((u) => u.req.includes(r.id));
    const proses = [...new Set(uc.map((u) => u.proses))];
    const ps = pspec.filter((p) => proses.some((x) => p.proses.startsWith(x))).map((p) => `PSPEC ${p.proses}`);
    return [r.id, r.asal.join(', '), r.prioritas, uc.map((u) => u.id).join(', '), [...proses, ...ps].join(', '), entitasReq[r.id], traceKelas[r.id], '—', statusAplikasi_[r.id] ?? 'belum'];
  });
}
const statusAplikasi_ = { 'REQ-N03': 'sebagian' };
function bab9() {
  return [
    ...bab('IX', 'Matriks Ketertelusuran'),
    paragraf('Kolom UC sampai Entitas sama dengan G1 v2. Kolom **Kelas/Sequence** baru: CLS-xx (Lampiran B), SEQ-xx, STM-xx. Kasus uji diisi di G3. Status di aplikasi per 3 Desember 2026 (lihat 6.8). *[PERBARUI sebelum unggah bila bagian aplikasi sudah berjalan.]*'),
    ...tabel('9.1', 'Matriks ketertelusuran v2', ['REQ', 'Asal (KD/SH)', 'Prio', 'UC', 'Proses DFD', 'Entitas', 'Kelas/ Sequence', 'Kasus uji', 'Status di aplikasi'],
      barisTrace(), [0.085, 0.18, 0.065, 0.085, 0.14, 0.1, 0.205, 0.06, 0.08], { ukuran: 13, tanpaSpasi: true }),
  ];
}

// ============================== BAB 10 ==============================
function bab10() {
  return [
    ...bab('X', 'Deklarasi Pemanfaatan AI'),
    ...tabel('10.1', 'Deklarasi AI G2', ['Bagian', 'Alat', 'Untuk apa', 'Yang diverifikasi, diubah, atau ditolak'], [
      ['Bab 6 (draf)', 'Claude (Anthropic) lewat Claude Code', 'Menyusun kamus model `isi/oo.mjs`, berkas PlantUML, pemeriksa `periksa.mjs`, dan draf narasi Bab 6, 9, 10.', 'Keluaran dicek `periksa.mjs`; temuan pemeriksa dan temuan saat penyusunan diselesaikan (Tabel 6.4). Dua keputusan desain AI dikoreksi (Tabel 10.2).'],
      ['Bab 6 (tinjauan)', '*[ISI alat]*', '*[ISI: pemakaian AI oleh anggota]*', '*[ISI]*'],
      ['Bab 9', 'Claude', 'Mengisi kolom Kelas/Sequence dari pemetaan REQ → kelas.', 'Status di aplikasi tidak diisi "jalan" karena kode belum ada; ditulis "belum".'],
    ], [0.14, 0.17, 0.32, 0.37], { ukuran: 18 }),
    paragraf('Tabel 10.2 memuat keluaran AI yang ditolak atau dikoreksi karena keputusan desainnya, bukan karena salah ketik. Dua blok pertama tercatat saat penyusunan draf bersama Claude *[KONFIRMASI TIM]*; blok ketiga wajib diisi anggota.', { tanpaIndent: true }),
    captionTabelP('10.2', 'Keluaran AI yang ditolak atau dikoreksi'),
    ...tabelLabel([
      ['Keluaran yang ditolak', 'Draf class diagram dari AI memberi `Akun` operasi abstrak `bolehMengirimLatihan()` untuk otorisasi sinkronisasi, padahal kelas kebijakan `OtorisasiItemSinkron` juga memutuskan hal yang sama.'],
      ['Alasan penolakan', 'Satu aturan (siapa boleh mengirim percobaan siapa, termasuk batas waktu pencabutan izin TBM) diputuskan di dua tempat; sequence SEQ-03 hanya memakai salah satunya, sehingga yang lain menjadi kode mati yang bisa menyimpang.'],
      ['Yang kami lakukan', 'Operasi dihapus dari `Akun`. Keputusan per item tetap di `OtorisasiItemSinkron.periksa()`, yang memanggil `Wali.waliDari()` atau `RelawanTbm.membina()` dan `PersetujuanWali.izinTbmBerlakuPada()`.'],
    ], { kiri: 0.22, ukuran: 18 }),
    ...tabelLabel([
      ['Keluaran yang dikoreksi', 'Draf SEQ-02 dari AI: `MateriPaketEndpoint.paketOffline()` langsung memeriksa status dan level siswa tanpa memeriksa apakah pemanggil berhak atas siswa itu.'],
      ['Alasan', 'Wali bisa mengunduh paket (termasuk PIN hash anak) untuk anak orang lain; melanggar REQ-N02. Ditemukan karena `Akun.bolehMelihat()` tidak dipakai di sequence mana pun.'],
      ['Yang kami lakukan', 'Ditambah `bolehMelihat(s)` dan cabang `alt` 403 sebagai pemeriksaan pertama.'],
    ], { kiri: 0.22, ukuran: 18 }),
    ...tabelLabel([
      ['Keluaran yang ditolak oleh anggota', '*[WAJIB DIISI TIM: minimal satu keluaran AI yang ditolak anggota sendiri saat meninjau G2, format sama.]*'],
      ['Alasan penolakan', '*[ISI]*'], ['Yang kami lakukan', '*[ISI]*'],
    ], { kiri: 0.22, ukuran: 18 }),
  ];
}
function captionTabelP(nomor, judul) {
  return new Paragraph({ alignment: AlignmentType.CENTER, keepNext: true, spacing: { before: 120, after: 60, line: 240 },
    children: [new TextRun({ text: `Tabel ${nomor} `, bold: true, font: FONT, size: 22 }), new TextRun({ text: judul, font: FONT, size: 22 })] });
}

// ============================== LAMPIRAN ==============================
function lampiran() {
  const namaKomp = Object.fromEntries(komponen.map((k) => [k.id, k.nama]));
  return [
    tanpaNomor('Lampiran A — Berkas Sumber Diagram'),
    paragraf('Arsip RPL20251_UG1_Cerimut_G2_diagram.zip berisi folder `diagram/` (berkas `.puml`), kamus model `isi/oo.mjs`, `isi/validasi.mjs`, pembangkit `gen-diagram.mjs`, dan pemeriksa `periksa.mjs`. Render ulang: `node gen-diagram.mjs && plantuml -tpng -o png diagram/*.puml`, lalu `node periksa.mjs`.', { tanpaIndent: true }),
    ...tabel(null, null, ['Gambar', 'Berkas sumber'], [
      ['6.1–6.4 Class diagram', 'diagram/6-1-kelas-materi-latihan.puml, 6-2-kelas-akun-siswa.puml, 6-3-kelas-asesmen.puml, 6-4-kelas-kebijakan.puml (dibangkitkan dari isi/oo.mjs)'],
      ['6.5–6.11 Sequence SEQ-01..07', 'diagram/6-5-seq-simpan-bab.puml … 6-11-seq-sahkan-asesmen-ulang.puml (nomor berkas = nomor gambar), gaya-seq.iuml'],
      ['6.12 Activity', 'diagram/6-12-aktivitas-siklus.puml'],
      ['6.13–6.15 State machine STM-01..03', 'diagram/6-13-state-status-belajar.puml, 6-14-state-sesi.puml, 6-15-state-persetujuan.puml, gaya-state.iuml'],
      ['6.16 Component, 6.17 Deployment', 'diagram/6-16-komponen.puml, 6-17-deployment.puml (dibangkitkan dari isi/oo.mjs)'],
    ], [0.3, 0.7], { ukuran: 18 }),
    tanpaNomor('Lampiran B — Identifikasi Objek dan Kamus Kelas'),
    ...tabel('B.1', 'Selisih kata benda domain, entitas ERD, dan kelas', ['Kata benda domain', 'Di ERD G1', 'Keputusan di model OO'], [
      ['Guru Kelas, Wali, Relawan TBM, Kepala Sekolah, Perangkat Kelas', 'satu tabel E-01 `pengguna`', 'Kelas abstrak `Akun` + 5 subkelas (pewarisan): perilaku aksesnya berbeda, datanya sama.'],
      ['Progres Level, Siap Asesmen Ulang, Nilai Total, rekomendasi level, Token Sesi Asesmen, istilah klinis, syarat materi, otorisasi sinkron', 'tidak ada (aturan di PSPEC)', '7 kelas «kebijakan» tanpa tabel (CLS-22..28).'],
      ['Profil Anak, Antrean Tertunda, Paket Offline', 'tidak ada (penyimpanan HP)', '`ProfilAnak`, `AntreanTertunda` di `apps/mobile`; `PaketOffline` di domain.'],
      ['PIN Profil, Observasi Lisan', 'kolom E-04; JSONB di E-11', '*Value object* (`PinProfil`, `ObservasiLisan`) karena punya perilaku: `cocok()`, `rataRata()`.'],
      ['Skor Bab, Bab Tuntas, Remedial Bab', 'E-09 `status_bab_siswa` (kunci gabungan)', 'Bukan tabel relasi murni: menjadi kelas `StatusBabSiswa` dengan tiga operasi.'],
      ['Jenjang BSKAP, Perlu Pendampingan Khusus, Status Keanggotaan; HP Bersama', 'kolom; —', 'Tetap atribut; HP Bersama menjadi node deployment.'],
    ], [0.36, 0.22, 0.42], { ukuran: 17 }),
    ...tabel('B.2', 'Kamus kelas', ['ID', 'Kelas', 'Komponen', 'Asal ERD', 'Tanggung jawab ("kamu bisa melakukan apa?")'],
      kelas.map((k) => [k.id, `\`${k.nama}\`${k.abstrak ? ' {abstract}' : ''}${k.induk ? ` ◁ ${k.induk}` : ''}`, namaKomp[k.komponen], k.tabel, k.tanggungJawab]),
      [0.09, 0.22, 0.17, 0.12, 0.4], { ukuran: 16, tanpaSpasi: true }),
  ];
}

// ============================== RAKIT ==============================
const isiBadan = [...bab0(), ...bab6(), ...bab9(), ...bab10(), ...lampiran()];
const kaki = () => ({ default: new Footer({ children: [new Paragraph({ alignment: AlignmentType.RIGHT, children: [new TextRun({ children: [PageNumber.CURRENT], font: FONT, size: 22 })] })] }) });
const halamanA4 = { size: { width: 11906, height: 16838 }, margin: { top: 1417, bottom: 1417, left: 1701, right: 1417, footer: 567 } };

const doc = new Document({
  creator: 'Kelompok CeRiMut', title: 'RPL20251_UG1_Cerimut_G2_v1', description: 'G2 — Model Berorientasi Objek, versi 1.0',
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
