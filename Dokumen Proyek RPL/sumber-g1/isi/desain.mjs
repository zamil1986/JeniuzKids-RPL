// Bab 5 — desain konseptual.

export const alasanArsitektur = [
  ['Modular monolith, bukan microservices', 'Satu basis kode dan satu basis data cukup untuk 22 kebutuhan dan tim 4 orang; transaksi sinkron dan pengesahan tetap ACID.', ['REQ-N01', 'REQ-N02']],
  ['PWA offline-first (Service Worker + IndexedDB)', 'Paket, audio, dan antrean tetap tersedia di HP tanpa internet; demo cukup lewat peramban dan bisa dibungkus APK.', ['REQ-N01', 'REQ-N05']],
  ['Aturan bisnis sebagai fungsi murni di packages/domain', 'HP dan server memakai fungsi yang sama sehingga progres di HP offline sama dengan hasil resmi server.', ['REQ-N01']],
  ['Profil anak lokal dengan PIN PBKDF2', 'Ganti profil diverifikasi di HP tanpa server sehingga ≤ 3 detik offline dan antrean tiap anak terpisah.', ['REQ-N04']],
  ['RBAC + consent gate di middleware server', 'Hak akses ditegakkan di satu titik sebelum modul mana pun, bukan disembunyikan di antarmuka.', ['REQ-N02']],
];

export const peran = ['Guru Kelas', 'Wali', 'Relawan TBM', 'Kepala Sekolah', 'Perangkat Kelas'];
export const kolomAkses = ['Rombel & data siswa', 'Persetujuan & izin TBM', 'Asesmen awal', 'Bab & soal', 'Paket & latihan', 'Token & asesmen ulang', 'Rapor/dasbor', 'Anonimisasi'];
export const isiAkses = [
  ['Ubah (rombelnya)', 'Lihat; unggah form fisik', 'Ubah', 'Ubah', 'Lihat', 'Ubah (buat token, sahkan)', 'Lihat (rombelnya)', 'Ubah status lulus/pindah'],
  ['Lihat (anaknya)', 'Ubah (anaknya)', 'Lihat hasil anak', 'Tidak boleh', 'Ubah (kirim latihan anak)', 'Lihat hasil & bab remedial', 'Lihat (anaknya)', 'Tidak boleh'],
  ['Tidak boleh', 'Lihat status binaan', 'Lihat level binaan', 'Tidak boleh', 'Ubah (kirim latihan binaan)', 'Lihat bab remedial binaan', 'Lihat (binaan, atribut minimal)', 'Tidak boleh'],
  ['Lihat', 'Lihat (audit)', 'Lihat agregat', 'Lihat', 'Tidak boleh', 'Lihat agregat', 'Lihat (sekolah)', 'Ubah (anonimkan)'],
  ['Tidak boleh', 'Tidak boleh', 'Tidak boleh', 'Tidak boleh', 'Tidak boleh', 'Ubah (kerjakan dengan token)', 'Tidak boleh', 'Tidak boleh'],
];

export const keamanan = [
  { judul: 'Autentikasi & otorisasi', keputusan: 'Akun dewasa dan Perangkat Kelas masuk dengan nama pengguna + kata sandi, lalu memakai JWT HS256 berumur pendek. Setiap endpoint diperiksa middleware RBAC (peran) dan consent gate (relasi Wali–anak, Siswa Binaan). Siswa tidak punya akun; PIN Profil hanya pemisah profil di HP Bersama, bukan pengaman data (ADR-0004). Perangkat Kelas terikat satu rombel dan hanya bisa menukar token dengan soal.', req: ['REQ-N02', 'REQ-D04', 'REQ-F07'] },
  { judul: 'Kebijakan sandi & pembatasan laju', keputusan: 'Kata sandi di-hash bcrypt cost 12, panjang minimum 8 karakter (keputusan baru G1 v2). Login dibatasi 5 kali gagal per akun per 15 menit (keputusan baru G1 v2). PIN Profil: jeda 30 detik setelah 5 kali salah. Token asesmen: Perangkat Kelas terkunci 60 detik setelah 5 kali salah; token sekali pakai dan kedaluwarsa 60 menit.', req: ['REQ-N02', 'REQ-N04', 'REQ-F07'] },
  { judul: 'Perlindungan kelas serangan umum', keputusan: 'Semua query memakai parameter (tanpa penggabungan string SQL); setiap body divalidasi skema JSON di Fastify; teks guru di-escape saat ditampilkan; hanya HTTPS (Service Worker juga mensyaratkannya); CORS dibatasi ke asal PWA; respons Perangkat Kelas tidak memuat kunci jawaban; unggahan form dibatasi JPG/PNG/PDF ≤ 2 MB dan tidak bisa diakses lewat URL publik.', req: ['REQ-N02', 'REQ-F09'] },
  { judul: 'Penyimpanan rahasia', keputusan: 'Kunci JWT, kata sandi basis data, dan konfigurasi DEMO_MODE disimpan di variabel lingkungan; repositori hanya berisi .env.example. Akun dan kata sandi demo hanya ada di seed dan README, bukan di kode aplikasi. Hash dan salt PIN yang diunduh ke HP hanya untuk profil yang berhak.', req: ['REQ-N02'] },
];

export const endpoint = [
  {
    metode: 'POST', path: '/api/v1/sinkronisasi/latihan-batch', peran: 'Wali, Relawan TBM', req: 'REQ-F05, REQ-F06, REQ-N01',
    permintaan: '{ "id_perangkat": "android-family-device-01", "antrean_percobaan": [ { "id_percobaan_lokal": "7c9e…", "id_siswa": "a111…", "id_bab": "b100…09", "skor_latihan": 90.0, "waktu_kerja_asli": "2026-10-20T19:45:00+07:00" } ] }',
    sukses: '200 { "ack_ids": ["7c9e…"], "ditolak": [], "ringkasan_siswa": [ { "id_siswa": "a111…", "persentase_progres": 90.0, "status_belajar": "SIAP_ASESMEN_ULANG" } ], "profil_dicabut": [] }',
    galat: [['401', 'JWT tidak sah'], ['200 + ditolak[ERR_TIDAK_BERHAK]', 'item bukan anak/binaan; item lain tetap diproses'], ['422 ERR_VALIDASI', 'skor di luar 0–100 atau UUID tidak sah']],
  },
  {
    metode: 'POST', path: '/api/v1/sesi-asesmen/{id_sesi}/sahkan', peran: 'Guru Kelas', req: 'REQ-F08, REQ-D04, REQ-D07',
    permintaan: '{ "skor_observasi_lisan": { "ketepatan_bunyi_huruf_suku_kata": 85, "kelancaran_dekode_kata": 80, "pemahaman_makna_lisan": 85 }, "catatan_pedagogis_guru": "Bab 2 perlu latihan suku kata tertutup." }',
    sukses: '200 { "nilai_total": 76.83, "keputusan_asesmen": "TETAP_PADA_LEVEL_REMEDIAL", "status_belajar_baru": "REMEDIAL_BAB", "daftar_bab_remedial": ["b100…02"], "perlu_pendampingan_khusus": false }',
    galat: [['403 ERR_UNAUTHORIZED_ROLE', 'bukan Guru Kelas rombel'], ['422 ERR_PREREQUISITE_NOT_MET', 'sesi belum Dikirim'], ['422 ERR_OBSERVASI_WAJIB', 'Level 1 tanpa observasi'], ['422 ERR_CLINICAL_TERM_FORBIDDEN', 'catatan memuat istilah klinis']],
  },
  {
    metode: 'GET', path: '/api/v1/level/{id_level}/paket-offline?id_siswa={uuid}', peran: 'Guru Kelas, Wali, Relawan TBM', req: 'REQ-F04, REQ-D02, REQ-D03, REQ-N05',
    permintaan: 'Tanpa body; JWT di header Authorization.',
    sukses: '200 { "id_level": "LEVEL_1", "kode_jenjang_bskap": "JENJANG_A", "bab": [ { "id_bab": "b100…01", "ukuran_paket_kb": 1180, "soal": [ … ] } ] }',
    galat: [['403 ERR_LEVEL_DI_ATAS_AKTIF', 'level diminta di atas level aktif siswa'], ['403 ERR_BUKAN_ANAK_ATAU_BINAAN', 'Wali/TBM tidak berhak atas siswa'], ['422 ERR_PREREQUISITE_NOT_MET', 'siswa Belum Asesmen Awal']],
  },
];
