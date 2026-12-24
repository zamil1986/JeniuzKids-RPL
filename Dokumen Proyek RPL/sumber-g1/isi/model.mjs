// Bab 4 — use case, ERD/kamus data, PSPEC.

export const aktorUseCase = ['Guru Kelas', 'Siswa', 'Wali', 'Relawan TBM', 'Kepala Sekolah'];

export const useCase = [
  { id: 'UC-01', nama: 'Kelola Rombel & Daftarkan Siswa', aktor: ['Guru Kelas'], req: ['REQ-F01', 'REQ-D01', 'REQ-D05'], proses: 'P-1' },
  { id: 'UC-02', nama: 'Asesmen Awal & Sahkan Level', aktor: ['Guru Kelas', 'Siswa'], req: ['REQ-F02', 'REQ-D01', 'REQ-D02', 'REQ-D04'], proses: 'P-2' },
  { id: 'UC-03', nama: 'Kelola Bab & Soal', aktor: ['Guru Kelas'], req: ['REQ-F03', 'REQ-D03', 'REQ-N05'], proses: 'P-3' },
  { id: 'UC-04', nama: 'Kerjakan Latihan Offline', aktor: ['Siswa', 'Wali', 'Relawan TBM'], req: ['REQ-F04', 'REQ-N01', 'REQ-N03', 'REQ-N04', 'REQ-D03'], proses: 'P-4' },
  { id: 'UC-05', nama: 'Sinkronkan Latihan', aktor: ['Wali', 'Relawan TBM'], req: ['REQ-F05', 'REQ-F06', 'REQ-N01'], proses: 'P-4' },
  { id: 'UC-06', nama: 'Kelola Persetujuan Wali & Izin TBM', aktor: ['Wali', 'Guru Kelas'], req: ['REQ-F09', 'REQ-D06', 'REQ-N02'], proses: 'P-1' },
  { id: 'UC-07', nama: 'Kerjakan Asesmen Ulang Bertoken', aktor: ['Guru Kelas', 'Siswa'], req: ['REQ-F07'], proses: 'P-5' },
  { id: 'UC-08', nama: 'Sahkan Hasil Asesmen Ulang', aktor: ['Guru Kelas'], req: ['REQ-F08', 'REQ-D04', 'REQ-D07'], proses: 'P-5' },
  { id: 'UC-09', nama: 'Lihat Rapor & Dasbor', aktor: ['Guru Kelas', 'Wali', 'Relawan TBM', 'Kepala Sekolah'], req: ['REQ-F10', 'REQ-N02', 'REQ-D07'], proses: 'P-6' },
  { id: 'UC-10', nama: 'Anonimkan Siswa Lulus/Pindah', aktor: ['Kepala Sekolah'], req: ['REQ-D06'], proses: 'P-6' },
];

// Kamus data ringkas (Lampiran A). Tipe dan batasan dari docs/prd.md §7.
export const entitas = [
  { id: 'E-01', nama: 'pengguna', store: 'D1', atribut: [
    ['id_pengguna', 'UUID', 'PK', 'Akun dewasa atau Perangkat Kelas'],
    ['nama_lengkap', 'VARCHAR(100)', 'NOT NULL', ''],
    ['no_hp_atau_username', 'VARCHAR(30)', 'NOT NULL, UNIQUE', 'Nama masuk'],
    ['password_hash', 'VARCHAR(255)', 'NOT NULL', 'bcrypt cost 12'],
    ['peran', 'VARCHAR(20)', 'CHECK 5 peran', 'GURU_KELAS, ORANG_TUA (Wali), RELAWAN_TBM, KEPALA_SEKOLAH, PERANGKAT_KELAS'],
    ['id_rombel_perangkat', 'UUID', 'FK rombel, wajib hanya untuk PERANGKAT_KELAS', 'Mengikat Perangkat Kelas ke satu rombel'],
    ['status_aktif', 'BOOLEAN', 'DEFAULT TRUE', ''],
  ] },
  { id: 'E-02', nama: 'rombel', store: 'D2', atribut: [
    ['id_rombel', 'UUID', 'PK', ''], ['nama_rombel', 'VARCHAR(30)', 'NOT NULL', 'mis. Kelas III-A'],
    ['tingkat_kelas', 'SMALLINT', 'CHECK 1–6', 'Terpisah dari level (REQ-D01)'], ['tahun_ajaran', 'VARCHAR(9)', 'NOT NULL', ''],
    ['kuota_maksimal', 'SMALLINT', 'DEFAULT 28, CHECK 1–28', 'REQ-D05'], ['id_guru_wali', 'UUID', 'FK pengguna, NOT NULL', 'Guru Kelas pengampu'],
  ] },
  { id: 'E-03', nama: 'level_pembelajaran', store: 'D5', atribut: [
    ['id_level', 'VARCHAR(15)', 'PK, LEVEL_1..3', ''], ['kode_jenjang_bskap', 'VARCHAR(20)', 'JENJANG_A / B1_B3 / C', 'REQ-D03'],
    ['nama_level_lapangan', 'VARCHAR(60)', 'NOT NULL', 'Istilah guru di lapangan'], ['urutan_level', 'SMALLINT', 'UNIQUE, 1–3', ''],
    ['syarat_progres_latihan', 'NUMERIC(5,2)', '= 85.00', 'Ambang Siap Asesmen Ulang'], ['syarat_nilai_asesmen', 'NUMERIC(5,2)', '= 80.00', 'Ambang naik level'],
  ] },
  { id: 'E-04', nama: 'siswa', store: 'D3', atribut: [
    ['id_siswa', 'UUID', 'PK', ''], ['nisn_lokal', 'VARCHAR(20)', 'NOT NULL, UNIQUE', 'Pseudonim setelah anonimisasi'],
    ['nama_lengkap, nama_panggilan', 'VARCHAR(100), VARCHAR(30)', 'NOT NULL', ''], ['tanggal_lahir', 'DATE', 'NULL setelah anonimisasi', ''],
    ['pin_hash, pin_salt', 'VARCHAR', 'NULL setelah anonimisasi', 'PBKDF2, pemisah profil'], ['id_rombel', 'UUID', 'FK rombel, NOT NULL', ''],
    ['id_wali', 'UUID', 'FK pengguna', 'Tepat satu Wali'], ['id_level_aktif', 'VARCHAR(15)', 'FK level; NULL ⇔ Belum Asesmen Awal', 'REQ-D02'],
    ['status_belajar', 'VARCHAR(25)', 'CHECK 5 status', 'Belum Asesmen Awal, Berlatih, Siap Asesmen Ulang, Remedial Bab, Lulus Fase'],
    ['persentase_progres', 'NUMERIC(5,2)', 'CHECK 0–100', 'Cache Progres Level'], ['jumlah_gagal_asesmen_beruntun', 'SMALLINT', '≥ 0', 'REQ-D07'],
    ['perlu_pendampingan_khusus', 'BOOLEAN', 'DEFAULT FALSE', 'Penanda non-klinis'], ['status_keanggotaan', 'VARCHAR(10)', 'AKTIF / LULUS / PINDAH', 'Kuota hanya hitung AKTIF'],
    ['dianonimkan_pada', 'TIMESTAMPTZ', 'hanya bila bukan AKTIF', 'REQ-D06'],
  ] },
  { id: 'E-05', nama: 'persetujuan_wali', store: 'D4', atribut: [
    ['id_persetujuan', 'UUID', 'PK', ''], ['id_siswa', 'UUID', 'FK siswa, UNIQUE', 'Satu persetujuan per siswa'],
    ['status_persetujuan', 'VARCHAR(20)', 'MENUNGGU / DISETUJUI / DICABUT', ''], ['izin_berbagi_tbm', 'BOOLEAN', 'DEFAULT FALSE', 'Syarat Siswa Binaan'],
    ['metode_persetujuan', 'VARCHAR(25)', 'digital / form fisik; NULL selama MENUNGGU', ''], ['path_bukti_form', 'VARCHAR(255)', 'kunci storage', 'Bukan URL publik'],
    ['waktu_persetujuan, waktu_izin_tbm_dicabut', 'TIMESTAMPTZ', 'NULL', 'Aturan revokasi offline'],
  ] },
  { id: 'E-06', nama: 'materi_bab', store: 'D5', atribut: [
    ['id_bab', 'UUID', 'PK', ''], ['id_level', 'VARCHAR(15)', 'FK level, NOT NULL', ''], ['kategori_kompetensi', 'VARCHAR(15)', 'LITERASI / NUMERASI', ''],
    ['nomor_urut_bab', 'SMALLINT', '≥ 1; UNIQUE (level, kompetensi, nomor)', ''], ['judul_bab, teks_bacaan', 'VARCHAR(120), TEXT', '', ''],
    ['ambang_lulus_bab', 'NUMERIC(5,2)', 'DEFAULT 80, 0–100', ''], ['ukuran_paket_kb', 'INTEGER', '1–1536, dihitung server', 'REQ-N05'],
  ] },
  { id: 'E-07', nama: 'soal', store: 'D5', atribut: [
    ['id_soal', 'UUID', 'PK', ''], ['id_bab', 'UUID', 'FK bab; NULL ⇔ ASESMEN_AWAL', 'Soal diagnostik tidak terikat bab'],
    ['peruntukan_soal', 'VARCHAR(20)', 'ASESMEN_AWAL / LATIHAN_BAB / ASESMEN_ULANG', ''], ['jenis_kompetensi_soal', 'VARCHAR(25)', '4 jenis', 'PEMAHAMAN_ISI ≥ 40% pada bab Literasi'],
    ['pertanyaan_teks, teks_audio_prompt', 'TEXT', 'audio wajib di Level 1 (validasi modul)', ''], ['opsi_a..c, kunci_jawaban', 'VARCHAR(150), CHAR(1)', 'kunci A/B/C', ''],
  ] },
  { id: 'E-08', nama: 'riwayat_latihan', store: 'D6', atribut: [
    ['id_riwayat_latihan', 'UUID', 'PK', 'Hanya INSERT'], ['id_percobaan_lokal', 'UUID', 'NOT NULL, UNIQUE', 'Kunci idempoten'],
    ['id_siswa, id_bab, id_pendamping', 'UUID', 'FK', ''], ['id_perangkat', 'VARCHAR(64)', 'NOT NULL', 'Untuk "terakhir sinkron"'],
    ['skor_latihan, is_tuntas', 'NUMERIC(5,2), BOOLEAN', '0–100', ''], ['waktu_kerja_asli, waktu_sinkron_server', 'TIMESTAMPTZ', 'NOT NULL', 'MD-03'],
  ] },
  { id: 'E-09', nama: 'status_bab_siswa', store: 'D7', atribut: [
    ['id_siswa, id_bab', 'UUID', 'PK gabungan, FK', ''], ['skor_bab', 'NUMERIC(5,2)', '0–100', 'Skor tertinggi latihan'],
    ['skor_asesmen_terakhir', 'NUMERIC(5,2)', 'NULL', ''], ['is_tuntas, sumber_tuntas', 'BOOLEAN, VARCHAR(10)', 'LATIHAN / ASESMEN', ''],
    ['wajib_ulang_remedial, waktu_remedial_ditetapkan', 'BOOLEAN, TIMESTAMPTZ', 'tidak boleh remedial sekaligus tuntas', 'ADR-0002'],
  ] },
  { id: 'E-10', nama: 'sesi_asesmen_ulang', store: 'D8', atribut: [
    ['id_sesi', 'UUID', 'PK', ''], ['id_siswa, id_rombel, id_level_diuji, id_guru_pembuat', '—', 'FK', ''],
    ['token', 'CHAR(4)', '4 digit; unik di antara token aktif rombel', 'REQ-F07'], ['kedaluwarsa_pada', 'TIMESTAMPTZ', 'NOT NULL (+60 menit)', ''],
    ['status_sesi', 'VARCHAR(15)', 'MENUNGGU / DIKERJAKAN / DIKIRIM / DISAHKAN / KEDALUWARSA', ''], ['jawaban', 'JSONB', 'NULL', ''],
  ] },
  { id: 'E-11', nama: 'riwayat_asesmen', store: 'D9', atribut: [
    ['id_asesmen', 'UUID', 'PK', ''], ['jenis_asesmen', 'VARCHAR(20)', 'ASESMEN_AWAL / ASESMEN_ULANG', ''],
    ['id_sesi', 'UUID', 'FK; wajib untuk ASESMEN_ULANG', ''], ['id_level_diuji, id_level_rekomendasi, id_level_hasil', 'VARCHAR(15)', 'FK level', ''],
    ['id_guru_penguji', 'UUID', 'FK pengguna, NOT NULL', 'REQ-D04'], ['skor_observasi_lisan, rincian_skor_per_bab', 'JSONB', '', ''],
    ['nilai_total', 'NUMERIC(5,2)', '0–100', ''], ['keputusan_asesmen', 'VARCHAR(30)', '4 keputusan', ''],
    ['catatan_pedagogis_guru', 'TEXT', 'wajib bila level ≠ rekomendasi', 'Validasi istilah klinis'], ['waktu_mulai, waktu_pengesahan', 'TIMESTAMPTZ', 'NOT NULL', 'MD-01'],
  ] },
  { id: 'E-12', nama: 'jejak_perubahan', store: 'D10', atribut: [
    ['id', 'UUID', 'PK', 'Hanya INSERT (ADR-0011)'], ['id_siswa', 'UUID', 'FK siswa, NOT NULL', ''],
    ['jenis_perubahan', 'VARCHAR(15)', 'AKTIF / LULUS / PINDAH / ANONIMISASI', ''], ['id_pengguna_pelaku', 'UUID', 'FK pengguna, NOT NULL', 'Siapa yang mengubah'],
    ['waktu', 'TIMESTAMPTZ', 'NOT NULL', 'Kapan diubah'],
  ] },
];

export const kardinalitas = [
  ['pengguna – rombel', '1 : N', 'Satu Guru Kelas mengampu nol atau banyak rombel; satu rombel diampu tepat satu guru.'],
  ['rombel – siswa', '1 : N', 'Satu rombel memuat nol sampai 28 siswa aktif; satu siswa berada di tepat satu rombel.'],
  ['pengguna (Wali) – siswa', '1 : N', 'Satu Wali bisa memiliki beberapa anak (kakak-adik); satu siswa punya tepat satu Wali (nol setelah anonimisasi).'],
  ['level – siswa', '1 : N', 'Satu level ditempati banyak siswa; siswa tanpa level selama Belum Asesmen Awal.'],
  ['siswa – persetujuan_wali', '1 : 1', 'Satu siswa memiliki tepat satu catatan persetujuan.'],
  ['level – materi_bab', '1 : N', 'Satu level berisi banyak bab; satu bab milik tepat satu level.'],
  ['materi_bab – soal', '1 : N', 'Satu bab memuat banyak soal; soal diagnostik tidak terikat bab.'],
  ['siswa/bab – riwayat_latihan', '1 : N', 'Satu siswa bisa mengerjakan satu bab berkali-kali; setiap percobaan milik satu siswa dan satu bab.'],
  ['siswa/bab – status_bab_siswa', '1 : N', 'Satu siswa punya satu status untuk setiap bab yang pernah disentuh.'],
  ['siswa – sesi_asesmen_ulang', '1 : N', 'Satu siswa bisa punya beberapa sesi; satu sesi untuk tepat satu siswa.'],
  ['sesi – riwayat_asesmen', '1 : 0..1', 'Satu sesi menghasilkan paling banyak satu hasil yang disahkan.'],
];

export const pspec = [
  {
    proses: 'P-2', nama: 'Asesmen Awal & Penetapan Level',
    input: 'id_siswa; skor 3 indikator Observasi Lisan (0–100); jawaban 15 soal diagnostik; level dipilih guru; catatan pedagogis; waktu_mulai; identitas guru (JWT).',
    output: 'Riwayat asesmen awal; level aktif dan status Berlatih pada siswa; rekomendasi level.',
    logika: [
      'Tolak bila peran bukan Guru Kelas atau siswa bukan anggota rombelnya.',
      'Tolak bila status siswa bukan Belum Asesmen Awal.',
      'skor_diagnostik ← % jawaban benar; observasi ← rata-rata 3 indikator.',
      'skor_awal ← round2(0,4 × observasi + 0,6 × skor_diagnostik).',
      'rekomendasi ← Level 1 bila < 55; Level 2 bila < 80; selain itu Level 3.',
      'Bila level dipilih ≠ rekomendasi dan catatan kosong → tolak.',
      'Simpan riwayat asesmen awal; set level aktif = level dipilih, status = Berlatih (satu transaksi).',
    ],
    aturan: ['Rumus 40/60 dan ambang 55/80 (PRD §5.2).', 'Hanya Guru Kelas yang mengesahkan (REQ-D04).', 'Asesmen awal sebelum latihan (REQ-D02).', 'Catatan bebas dicek daftar blokir istilah klinis (REQ-D07).'],
    galat: ['403 ERR_UNAUTHORIZED_ROLE — bukan Guru Kelas.', '422 ERR_PREREQUISITE_NOT_MET — siswa sudah punya level.', '422 ERR_CATATAN_WAJIB — level ≠ rekomendasi tanpa catatan.', '422 ERR_CLINICAL_TERM_FORBIDDEN — catatan memuat istilah klinis.'],
  },
  {
    proses: 'P-4', nama: 'Latihan Offline & Sinkronisasi (batch)',
    input: 'id_perangkat; daftar percobaan {id_percobaan_lokal, id_siswa, id_bab, skor_latihan, waktu_kerja_asli}; identitas Wali/Relawan TBM (JWT).',
    output: 'ack_ids; ditolak[] berkode; ringkasan status per siswa; profil_dicabut[].',
    logika: [
      'Untuk setiap item: periksa hak — Wali hanya anaknya; Relawan TBM hanya Siswa Binaan atau waktu_kerja_asli < waktu_izin_tbm_dicabut. Item tidak berhak → masuk ditolak[], lanjut item berikutnya.',
      'Bila id_percobaan_lokal sudah ada → masukkan ke ack, jangan sisipkan ulang.',
      'Sisipkan riwayat latihan (hanya INSERT) beserta id_perangkat.',
      'Perbarui status bab: skor_bab ← max(skor_bab, skor_latihan); bila skor ≥ ambang dan percobaan dikerjakan setelah remedial dipasang → hapus remedial, tuntas.',
      'Hitung ulang Progres Level dan status belajar dengan fungsi domain yang sama dengan HP.',
      'Kumpulkan siswa yang izin TBM-nya sudah dicabut ke profil_dicabut.',
      'Semua langkah satu siswa dalam satu transaksi.',
    ],
    aturan: ['Idempoten per UUID (ADR-0003).', 'Skor bab = skor tertinggi; data terlambat hanya bisa menaikkan progres.', 'Remedial hanya hilang oleh percobaan tuntas yang dikerjakan setelah penanda dipasang.', 'Riwayat latihan tidak pernah diubah atau dihapus (ADR-0002).'],
    galat: ['401 — token JWT tidak sah (seluruh batch).', 'Per item ERR_TIDAK_BERHAK — tidak menggagalkan batch.', '422 ERR_BAB_DI_ATAS_LEVEL — bab bukan di level aktif siswa.', 'Gagal transaksi satu siswa → item siswa itu tidak di-ack, HP mengirim ulang.'],
  },
  {
    proses: 'P-5.3', nama: 'Hitung Nilai & Sahkan Hasil Asesmen Ulang',
    input: 'id_sesi berstatus Dikirim; jawaban per soal; Observasi Lisan (wajib Level 1); catatan pedagogis; identitas guru (JWT).',
    output: 'Riwayat asesmen ulang; level/status baru; daftar bab remedial; penanda Perlu Pendampingan Khusus.',
    logika: [
      'Tolak bila bukan Guru Kelas rombel sesi atau sesi bukan Dikirim.',
      'skor_bab[b] ← % benar soal bab b untuk semua bab di level aktif.',
      'Bila Level 1: wajib observasi; nilai ← 0,4 × rata-rata observasi + 0,6 × rata-rata skor_bab; selain itu nilai ← rata-rata skor_bab. Bulatkan 2 desimal.',
      'Bila nilai ≥ 80,00: Level 3 → Lulus Fase; selain itu level +1, status Berlatih, progres 0; gagal beruntun ← 0; Perlu Pendampingan Khusus ← mati.',
      'Bila nilai < 80,00: bab dengan skor < 80 → remedial (catat waktu); bab ≥ 80 → tuntas sumber Asesmen; status Remedial Bab; gagal beruntun +1; bila ≥ 3 → Perlu Pendampingan Khusus.',
      'Simpan riwayat asesmen dan ubah sesi menjadi Disahkan (satu transaksi).',
    ],
    aturan: ['Nilai Total ≥ 80 lulus (KD-08, PRD §5.6).', 'Remedial per bab, bukan seluruh level (KD-20).', 'Gagal 3 kali berturut → penanda non-klinis (REQ-D07).', 'Pembulatan half-up 2 desimal; 79,995 → 80,00 = lulus.'],
    galat: ['403 ERR_UNAUTHORIZED_ROLE.', '422 ERR_PREREQUISITE_NOT_MET — sesi belum Dikirim atau siswa tidak Siap Asesmen Ulang.', '422 ERR_OBSERVASI_WAJIB — Level 1 tanpa observasi.', '422 ERR_CLINICAL_TERM_FORBIDDEN — catatan memuat istilah klinis.'],
  },
];
