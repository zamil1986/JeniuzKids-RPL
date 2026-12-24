// Model DFD G1 v2 sebagai data. Diagram DFD (.puml) dibangkitkan dari berkas ini
// supaya konteks, level 1, dan level 2 selalu balanced.

export const entitasLuar = [
  { id: 'GURU', nama: 'Guru Kelas' },
  { id: 'SISWA', nama: 'Siswa' },
  { id: 'WALI', nama: 'Wali' },
  { id: 'TBM', nama: 'Relawan TBM' },
  { id: 'KEPSEK', nama: 'Kepala Sekolah' },
];

export const proses = [
  { id: 'P-1', nama: 'Kelola Rombel, Siswa & Persetujuan' },
  { id: 'P-2', nama: 'Asesmen Awal & Penetapan Level' },
  { id: 'P-3', nama: 'Kelola Bab, Soal & Paket Offline' },
  { id: 'P-4', nama: 'Latihan Offline & Sinkronisasi' },
  { id: 'P-5', nama: 'Asesmen Ulang & Pengesahan' },
  { id: 'P-6', nama: 'Pelaporan & Anonimisasi' },
];

// Data store → entitas ERD (Bab 4.4)
export const store = [
  { id: 'D1', nama: 'Pengguna', entitas: ['E-01'] },
  { id: 'D2', nama: 'Rombel', entitas: ['E-02'] },
  { id: 'D3', nama: 'Siswa', entitas: ['E-04'] },
  { id: 'D4', nama: 'Persetujuan Wali', entitas: ['E-05'] },
  { id: 'D5', nama: 'Level, Bab & Soal', entitas: ['E-03', 'E-06', 'E-07'] },
  { id: 'D6', nama: 'Riwayat Latihan', entitas: ['E-08'] },
  { id: 'D7', nama: 'Status Bab Siswa', entitas: ['E-09'] },
  { id: 'D8', nama: 'Sesi Asesmen Ulang', entitas: ['E-10'] },
  { id: 'D9', nama: 'Riwayat Asesmen', entitas: ['E-11'] },
  { id: 'D10', nama: 'Jejak Perubahan', entitas: ['E-12'] },
];

// Aliran yang melintasi batas sistem (konteks). `proses` = proses level 1 yang menanganinya.
export const aliranLuar = [
  { id: 'A01', dari: 'GURU', ke: 'SISTEM', nama: 'data rombel, siswa & status keanggotaan', proses: 'P-1' },
  { id: 'A02', dari: 'GURU', ke: 'SISTEM', nama: 'berkas form persetujuan fisik', proses: 'P-1' },
  { id: 'A03', dari: 'WALI', ke: 'SISTEM', nama: 'persetujuan wali & izin TBM', proses: 'P-1' },
  { id: 'A04', dari: 'SISTEM', ke: 'TBM', nama: 'daftar siswa binaan (atribut minimal)', proses: 'P-1' },
  { id: 'A05', dari: 'GURU', ke: 'SISTEM', nama: 'observasi lisan, jawaban diagnostik & level disahkan', proses: 'P-2' },
  { id: 'A06', dari: 'SISTEM', ke: 'GURU', nama: 'skor awal & rekomendasi level', proses: 'P-2' },
  { id: 'A07', dari: 'GURU', ke: 'SISTEM', nama: 'bab & soal', proses: 'P-3' },
  { id: 'A08', dari: 'WALI', ke: 'SISTEM', nama: 'PIN profil anak', proses: 'P-4' },
  { id: 'A09', dari: 'TBM', ke: 'SISTEM', nama: 'PIN profil siswa binaan', proses: 'P-4' },
  { id: 'A10', dari: 'SISWA', ke: 'SISTEM', nama: 'jawaban latihan', proses: 'P-4' },
  { id: 'A11', dari: 'SISTEM', ke: 'SISWA', nama: 'soal, audio & skor latihan', proses: 'P-4' },
  { id: 'A12', dari: 'GURU', ke: 'SISTEM', nama: 'permintaan token asesmen ulang', proses: 'P-5', sub: 'P-5.1' },
  { id: 'A13', dari: 'SISTEM', ke: 'GURU', nama: 'token sesi asesmen', proses: 'P-5', sub: 'P-5.1' },
  { id: 'A14', dari: 'SISWA', ke: 'SISTEM', nama: 'token & jawaban asesmen ulang', proses: 'P-5', sub: 'P-5.2' },
  { id: 'A15', dari: 'SISTEM', ke: 'SISWA', nama: 'soal asesmen ulang', proses: 'P-5', sub: 'P-5.2' },
  { id: 'A16', dari: 'SISTEM', ke: 'GURU', nama: 'tinjauan skor per bab & nilai total', proses: 'P-5', sub: 'P-5.3' },
  { id: 'A17', dari: 'GURU', ke: 'SISTEM', nama: 'observasi lisan L1, catatan & pengesahan', proses: 'P-5', sub: 'P-5.3' },
  { id: 'A18', dari: 'SISTEM', ke: 'GURU', nama: 'dasbor rombel & lencana status', proses: 'P-6' },
  { id: 'A19', dari: 'SISTEM', ke: 'WALI', nama: 'rapor anak', proses: 'P-6' },
  { id: 'A20', dari: 'KEPSEK', ke: 'SISTEM', nama: 'perintah anonimisasi', proses: 'P-6' },
  { id: 'A21', dari: 'SISTEM', ke: 'KEPSEK', nama: 'dasbor agregat & metrik dampak', proses: 'P-6' },
];

// Aliran internal level 1: proses ↔ store, proses ↔ proses. arah 'baca' = store → proses.
export const aliranDalam = [
  { proses: 'P-1', store: 'D1', arah: 'baca', nama: 'akun wali' },
  { proses: 'P-1', store: 'D1', arah: 'tulis', nama: 'akun wali & perangkat kelas' },
  { proses: 'P-1', store: 'D2', arah: 'tulis', nama: 'rombel' },
  { proses: 'P-1', store: 'D3', arah: 'tulis', nama: 'siswa baru' },
  { proses: 'P-1', store: 'D3', arah: 'baca', nama: 'jumlah siswa aktif' },
  { proses: 'P-1', store: 'D4', arah: 'tulis', nama: 'status persetujuan' },
  { proses: 'P-1', store: 'D4', arah: 'baca', nama: 'izin TBM' },
  { proses: 'P-1', store: 'D7', arah: 'baca', nama: 'bab belum tuntas' },
  { proses: 'P-1', store: 'D10', arah: 'tulis', nama: 'perubahan status keanggotaan' },
  { proses: 'P-2', store: 'D3', arah: 'baca', nama: 'siswa belum asesmen' },
  { proses: 'P-2', store: 'D5', arah: 'baca', nama: 'soal diagnostik' },
  { proses: 'P-2', store: 'D3', arah: 'tulis', nama: 'level aktif & status' },
  { proses: 'P-2', store: 'D9', arah: 'tulis', nama: 'asesmen awal' },
  { proses: 'P-2', store: 'D7', arah: 'tulis', nama: 'status bab level awal' },
  { proses: 'P-3', store: 'D5', arah: 'tulis', nama: 'bab & soal tervalidasi' },
  { proses: 'P-3', store: 'D5', arah: 'baca', nama: 'isi bab per level' },
  { proses: 'P-4', store: 'D3', arah: 'baca', nama: 'profil anak & hash PIN' },
  { proses: 'P-4', store: 'D4', arah: 'baca', nama: 'izin TBM & waktu cabut' },
  { proses: 'P-4', store: 'D6', arah: 'tulis', nama: 'percobaan latihan' },
  { proses: 'P-4', store: 'D7', arah: 'tulis', nama: 'skor bab & ketuntasan' },
  { proses: 'P-4', store: 'D7', arah: 'baca', nama: 'status bab & remedial' },
  { proses: 'P-4', store: 'D3', arah: 'tulis', nama: 'progres & status belajar' },
  { proses: 'P-5', store: 'D3', arah: 'baca', nama: 'status siswa' },
  { proses: 'P-5', store: 'D8', arah: 'tulis', nama: 'sesi & jawaban' },
  { proses: 'P-5', store: 'D8', arah: 'baca', nama: 'sesi aktif & jawaban' },
  { proses: 'P-5', store: 'D5', arah: 'baca', nama: 'soal & kunci asesmen ulang' },
  { proses: 'P-5', store: 'D9', arah: 'tulis', nama: 'asesmen ulang' },
  { proses: 'P-5', store: 'D7', arah: 'tulis', nama: 'tuntas/remedial per bab' },
  { proses: 'P-5', store: 'D3', arah: 'tulis', nama: 'level, status & gagal beruntun' },
  { proses: 'P-6', store: 'D2', arah: 'baca', nama: 'rombel' },
  { proses: 'P-6', store: 'D3', arah: 'baca', nama: 'siswa & progres' },
  { proses: 'P-6', store: 'D6', arah: 'baca', nama: 'riwayat latihan' },
  { proses: 'P-6', store: 'D9', arah: 'baca', nama: 'riwayat asesmen' },
  { proses: 'P-6', store: 'D3', arah: 'tulis', nama: 'identitas pseudonim' },
  { proses: 'P-6', store: 'D4', arah: 'tulis', nama: 'hapus persetujuan' },
  { proses: 'P-6', store: 'D4', arah: 'baca', nama: 'status persetujuan & izin TBM' },
  { proses: 'P-6', store: 'D5', arah: 'baca', nama: 'bab level aktif' },
  { proses: 'P-6', store: 'D7', arah: 'baca', nama: 'skor bab & ketuntasan' },
  { proses: 'P-6', store: 'D9', arah: 'tulis', nama: 'kosongkan catatan pedagogis' },
  { proses: 'P-6', store: 'D10', arah: 'tulis', nama: 'jejak anonimisasi' },
  { proses: 'P-6', store: 'D10', arah: 'baca', nama: 'jejak terakhir siswa lulus/pindah' },
];

export const aliranAntarProses = [
  { dari: 'P-3', ke: 'P-4', nama: 'paket offline level aktif' },
];

// Level 2 untuk P-5 (proses dengan aturan bisnis terbanyak).
export const subProsesP5 = [
  { id: 'P-5.1', nama: 'Terbitkan Token Sesi' },
  { id: 'P-5.2', nama: 'Sajikan Soal & Terima Jawaban' },
  { id: 'P-5.3', nama: 'Hitung Nilai & Sahkan Hasil' },
];

export const aliranDalamP5 = [
  { proses: 'P-5.1', store: 'D3', arah: 'baca', nama: 'status siswa' },
  { proses: 'P-5.1', store: 'D8', arah: 'tulis', nama: 'sesi & jawaban' },
  { proses: 'P-5.2', store: 'D8', arah: 'baca', nama: 'sesi aktif & jawaban' },
  { proses: 'P-5.2', store: 'D5', arah: 'baca', nama: 'soal & kunci asesmen ulang' },
  { proses: 'P-5.2', store: 'D8', arah: 'tulis', nama: 'sesi & jawaban' },
  { proses: 'P-5.3', store: 'D8', arah: 'baca', nama: 'sesi aktif & jawaban' },
  { proses: 'P-5.3', store: 'D5', arah: 'baca', nama: 'soal & kunci asesmen ulang' },
  { proses: 'P-5.3', store: 'D3', arah: 'baca', nama: 'status siswa' },
  { proses: 'P-5.3', store: 'D9', arah: 'tulis', nama: 'asesmen ulang' },
  { proses: 'P-5.3', store: 'D7', arah: 'tulis', nama: 'tuntas/remedial per bab' },
  { proses: 'P-5.3', store: 'D3', arah: 'tulis', nama: 'level, status & gagal beruntun' },
];
