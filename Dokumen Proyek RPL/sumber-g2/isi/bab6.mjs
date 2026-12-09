// Isi tabel Bab 6.7–6.8 dan kolom Kelas/Sequence Bab 9. Temuan di sini nyata: muncul saat menyusun dan memeriksa G2.

export const temuan = [
  { pasangan: 'Class ↔ Sequence', cek: 'Setiap kelas non-abstrak muncul di ≥ 1 sequence', temuan: 'Draf awal tiga sequence menyisakan 9 kelas tanpa skenario (mis. `Rombel`, `PinProfil`, `ValidatorMateri`, `PaketOffline`).', tindakan: 'Ditambah SEQ-01, SEQ-02, SEQ-06, SEQ-07; semua 27 kelas konkret kini muncul.' },
  { pasangan: 'Class ↔ Sequence', cek: 'Setiap pesan ke objek adalah operasi kelasnya', temuan: 'SEQ-06 mengirim `simpan()` ke `Bab`, padahal `Bab` tidak punya operasi itu (penyimpanan urusan endpoint).', tindakan: 'Diganti pesan-diri "INSERT materi_bab + soal" pada `MateriPaketEndpoint`.' },
  { pasangan: 'Class ↔ Sequence', cek: 'Setiap operasi dipakai di sequence/state', temuan: '`Akun.bolehMengirimLatihan()` tak pernah dipanggil dan menduplikasi `OtorisasiItemSinkron`.', tindakan: 'Operasi dihapus (Tabel 10.2).' },
  { pasangan: 'Class ↔ Sequence', cek: 'idem', temuan: '`Akun.bolehMelihat()` tak dipakai: ternyata `paketOffline` tidak memeriksa kepemilikan siswa (celah REQ-N02).', tindakan: 'Ditambah pemeriksaan + `alt` 403 di SEQ-02.' },
  { pasangan: 'Class ↔ Sequence', cek: 'idem', temuan: '`PersetujuanWali.menjadikanBinaan()` dan `KebijakanProgres.bulatkan()` tak dipakai; Penilai asesmen tidak bergantung pada `bulatkan()` (risiko pembulatan ganda).', tindakan: 'Dipanggil di SEQ-03/SEQ-05; dependensi ditambah di Gambar 6.4.' },
  { pasangan: 'Class ↔ Component', cek: 'Setiap kelas berumah di komponen', temuan: '`ProfilAnak` dan `AntreanTertunda` memakai drift (I/O), tidak boleh di `packages/domain` (ADR-0008).', tindakan: 'Dipindah ke `apps/mobile`, diberi stereotipe «apps/mobile».' },
  { pasangan: 'Class ↔ Component', cek: 'Aturan yang tidak punya kelas', temuan: 'Batas login 5 gagal/15 menit dan kunci numpad token tidak punya kelas atau tabel.', tindakan: 'Pembatas di `AkunEndpoint` (penyimpanan belum diputuskan); kunci numpad di `LayarPerangkatKelas` (SEQ-04).' },
  { pasangan: 'Class ↔ Component', cek: 'Antarmuka dibutuhkan = disediakan', temuan: 'Unggah form fisik (REQ-D02) butuh tempat berkas, tetapi arsitektur G1 v2 tidak punya.', tindakan: 'Komponen Penyimpanan berkas + `IPenyimpananBerkas` ditambah.' },
  { pasangan: 'Sequence ↔ Activity', cek: 'Langkah activity punya pesan sequence (14 langkah)', temuan: 'Cabang "token ditolak" di draf activity memakai `detach` (aliran menggantung).', tindakan: 'Diganti aksi + `end`; 14 langkah dipetakan di `isi/validasi.mjs`.' },
  { pasangan: 'Sequence ↔ Activity', cek: 'idem', temuan: 'Langkah "guru melihat dasbor" tidak punya sequence.', tindakan: 'Diterima: UC-09 sengaja prosedural (6.2).' },
  { pasangan: 'State ↔ Class', cek: 'Tidak ada state buntu', temuan: 'StatusSesi DIKERJAKAN tidak punya keluar bila siswa tidak pernah mengirim jawaban.', tindakan: 'Usul transisi DIKERJAKAN → KEDALUWARSA (60 menit); PRD §5.6 diperbarui setelah disetujui tim.' },
  { pasangan: 'State ↔ Class', cek: 'Setiap state punya pemicu operasi', temuan: 'StatusPersetujuan: persetujuan ulang setelah DICABUT dan akhir hidup tidak didefinisikan PRD.', tindakan: 'Usul DICABUT → DISETUJUI via `setujui()`; akhir = `anonimkan()`.' },
  { pasangan: 'State ↔ Class', cek: 'State = nilai enum atribut', temuan: 'Draf menjadikan Perlu Pendampingan Khusus dan LULUS/PINDAH sebagai state status belajar.', tindakan: 'Tetap atribut (`perluPendampinganKhusus`, `statusKeanggotaan`): dimensinya berbeda.' },
  { pasangan: 'Component ↔ Deployment', cek: 'Setiap komponen di-deploy', temuan: '`packages/domain` tidak punya node sendiri.', tindakan: 'Sengaja: ikut dikompilasi ke APK, bundel web, dan server (3 node).' },
  { pasangan: 'Component ↔ Deployment', cek: 'Protokol konsisten dengan ADR', temuan: 'ADR-0008 menulis tautan HTTPS, roadmap K-1 mengusulkan LAN tanpa internet.', tindakan: 'Ditulis "HTTP(S)"; keputusan K-1 dicatat terbuka.' },
  { pasangan: 'Component ↔ Deployment', cek: 'Kebutuhan konektivitas', temuan: 'Perangkat Kelas memakai APK yang sama dengan HP Bersama, tetapi tidak boleh *offline* saat asesmen.', tindakan: 'Label "wajib online" pada sambungan di Gambar 6.17.' },
];

export const perubahan = [
  ['Nama produk CeRiMut', 'JeniuzKids (CeRiMut = nama kelompok)', 'ADR-0008, PRD §12'],
  ['Arsitektur PWA React + Fastify (Gambar 5.1)', 'Dua aplikasi Flutter (Android + web) + Serverpod; Gambar 6.16–6.17 menggantikan Gambar 5.1', 'ADR-0008: satu bahasa (Dart) untuk domain yang dipakai bersama'],
  ['API REST', 'RPC Serverpod per kelompok endpoint; kode galat ERR_* tetap', 'ADR-0008; PRD §8'],
  ['Dexie/IndexedDB di peramban', 'drift (SQLite) di HP; `ProfilAnak`, `AntreanTertunda`', 'ADR-0008'],
  ['TTS Web Speech', 'Berkas audio di Paket Offline (`draf: true` bila buatan AI)', 'Suara konsisten tanpa internet'],
  ['WebCrypto untuk PIN', 'Kripto Dart; PBKDF2 tidak berubah (`PinProfil`)', 'ADR-0008'],
  ['Proses DFD P-1..P-6', 'Kelompok endpoint (Tabel 6.2)', 'Proses menjadi pemilik operasi'],
  ['11 entitas ERD', '28 kelas (Tabel B.1); DDL tidak berubah', 'Perilaku butuh kelas yang tidak punya tabel'],
  ['StatusSesi tanpa keluar dari DIKERJAKAN', 'Usul DIKERJAKAN → KEDALUWARSA', 'Temuan Tabel 6.4; menunggu persetujuan tim'],
  ['StatusPersetujuan tanpa persetujuan ulang', 'Usul DICABUT → DISETUJUI', 'Temuan Tabel 6.4; menunggu persetujuan tim'],
  ['Kode peran `ORANG_TUA` di skema', 'Nama kelas `Wali` (glosarium)', 'Kode DB dipertahankan agar DDL G1 tetap berlaku'],
];

export const traceKelas = {
  'REQ-F01': 'CLS-07, 08; SEQ-01', 'REQ-F02': 'CLS-08, 20, 21, 23; SEQ-01; STM-01', 'REQ-F03': 'CLS-12, 13, 28; SEQ-06',
  'REQ-F04': 'CLS-13–17; SEQ-02', 'REQ-F05': 'CLS-08, 18, 22; SEQ-03; STM-01', 'REQ-F06': 'CLS-16, 17, 26; SEQ-03',
  'REQ-F07': 'CLS-06, 19, 25; SEQ-04; STM-02', 'REQ-F08': 'CLS-08, 11, 18, 20, 24; SEQ-05; STM-01', 'REQ-F09': 'CLS-04, 10; SEQ-03; STM-03',
  'REQ-F10': 'CLS-01; — (prosedural)', 'REQ-N01': 'CLS-14, 16, 17; SEQ-02, 03', 'REQ-N02': 'CLS-01–06; SEQ-02, 04, 05',
  'REQ-N03': '— (packages/ tampilan); SEQ-02', 'REQ-N04': 'CLS-09, 15; SEQ-02', 'REQ-N05': 'CLS-14, 28; SEQ-06',
  'REQ-D01': 'CLS-07, 11; SEQ-01', 'REQ-D02': 'CLS-08; SEQ-01, 02; STM-01', 'REQ-D03': 'CLS-11, 12; SEQ-02',
  'REQ-D04': 'CLS-02, 20; SEQ-01, 05', 'REQ-D05': 'CLS-07; SEQ-01', 'REQ-D06': 'CLS-05, 08, 10; SEQ-03, 07; STM-03',
  'REQ-D07': 'CLS-08, 27; SEQ-01, 05',
};

export const statusAplikasi = '**Keselarasan dengan aplikasi.** Per 3 Desember 2026 repositori JeniuzKids baru berisi `packages/tampilan` (token warna, ukuran, target sentuh 64 dp). `packages/domain`, server, dan kedua aplikasi belum ditulis, sehingga Bab 6 adalah rancangan yang akan diikuti kode, bukan gambaran kode yang sudah ada. Nama kelas, operasi, dan enum di Bab 6 menjadi nama di kode (`CONTEXT.md`); bila kode menyimpang, model atau kode diperbarui dalam perubahan yang sama dan dicatat di riwayat versi. Kolom Status di aplikasi Tabel 9.1 karena itu masih "belum", kecuali REQ-N03 "sebagian".';
