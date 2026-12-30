// Satu-satunya sumber kasus uji G3. Tabel Bab 7, kolom Bab 9, dan Lampiran A dibangkitkan dari sini.
// - `uji`: kasus otomatis. Statusnya dibaca dari hasil-uji.json (jangan diketik).
// - tanpa `uji`: kasus manual. Hasilnya diisi di hasil-manual.json.
// `gagal: true` = jalur gagal (uji negatif).

const t = (id, req, level, teknik, judul, isi) => ({ id, req, level, teknik, judul, ...isi });
const u = (suite, nama) => ({ suite, nama });

const PRA_WEB = 'Data demo baru di-reset; masuk ke JeniuzKids Sekolah sebagai Guru Kelas (`guru_jlarem1`).';
const PRA_WALI = 'Data demo baru di-reset; HP masuk sebagai Wali (`wali_slamet`); Paket Offline Level 1 sudah diunduh.';
const dt = (n, kondisi, data, harapan) => t(`TC-00${n}`, n === 5 || n === 7 ? ['REQ-F08', 'REQ-D07'] : ['REQ-F08'], 'unit', `decision table (baris ${n})`,
  `Hasil asesmen ulang: ${kondisi}`, { prasyarat: 'Siswa Level 1, dua bab, berstatus Siap Asesmen Ulang.', data, harapan, uji: u('domain', `TC-00${n} `) });

export const kasus = [
  dt(1, 'lulus, ada bab < 80, sudah gagal 2 kali', 'Bab 100 dan 70; observasi 90; gagal beruntun 2', 'Nilai Total 87,00; naik ke Level 2; tanpa Remedial Bab; gagal beruntun 0; pendampingan mati.'),
  dt(2, 'lulus, ada bab < 80, belum pernah gagal', 'Bab 100 dan 70; observasi 90; gagal beruntun 0', 'Nilai Total 87,00; naik ke Level 2; tanpa Remedial Bab; gagal beruntun 0.'),
  dt(3, 'lulus, semua bab ≥ 80, sudah gagal 2 kali', 'Bab 90 dan 80; observasi 85; gagal beruntun 2', 'Nilai Total 85,00; naik ke Level 2; gagal beruntun 0; pendampingan mati.'),
  dt(4, 'lulus, semua bab ≥ 80, belum pernah gagal', 'Bab 90 dan 80; observasi 85; gagal beruntun 0', 'Nilai Total 85,00; naik ke Level 2; gagal beruntun 0.'),
  dt(5, 'gagal, ada bab < 80, sudah gagal 2 kali', 'Bab 90 dan 50; observasi 80; gagal beruntun 2', 'Nilai Total 74,00; Remedial Bab hanya Bab 2; gagal beruntun 3; Perlu Pendampingan Khusus.'),
  dt(6, 'gagal, ada bab < 80, belum pernah gagal', 'Bab 90 dan 50; observasi 80; gagal beruntun 0', 'Nilai Total 74,00; Remedial Bab hanya Bab 2; gagal beruntun 1; tanpa pendampingan khusus.'),
  dt(7, 'gagal, semua bab ≥ 80, sudah gagal 2 kali', 'Bab 90 dan 80; observasi 50; gagal beruntun 2', 'Nilai Total 71,00; tanpa Remedial Bab; tetap Siap Asesmen Ulang; gagal beruntun 3; Perlu Pendampingan Khusus.'),
  dt(8, 'gagal, semua bab ≥ 80, belum pernah gagal', 'Bab 90 dan 80; observasi 50; gagal beruntun 0', 'Nilai Total 71,00; tanpa Remedial Bab; tetap Siap Asesmen Ulang; gagal beruntun 1.'),

  t('TC-009', ['REQ-F08'], 'unit', 'BVA (Nilai Total)', 'Batas lulus Nilai Total 80,00', {
    prasyarat: '—', data: 'Nilai Total 79,99; 79,995; 80,00', harapan: '79,99 gagal; 79,995 dibulatkan menjadi 80,00 dan lulus; 80,00 lulus.',
    uji: u('domain', 'Nilai Total lulus mulai 80,00 setelah dibulatkan') }),
  t('TC-010', ['REQ-F08'], 'integrasi', 'transisi status', 'Lulus asesmen ulang di Level 3', {
    prasyarat: 'Siswa Level 3 berstatus Siap Asesmen Ulang; sesi sudah Dikirim.', data: 'Semua bab ≥ 80', harapan: 'Status menjadi Lulus Fase; level aktif tetap Level 3.',
    uji: u('server', 'lulus di Level 3 → LULUS_FASE, level aktif tetap Level 3') }),

  t('TC-011', ['REQ-F01', 'REQ-D05'], 'sistem', 'BVA (kuota 27 → 28)', 'Mendaftarkan siswa aktif ke-28', {
    prasyarat: `${PRA_WEB} Kelas I-A berisi 27 siswa aktif.`,
    langkah: ['Buka rombel Kelas I-A, tekan "Daftarkan Siswa".', 'Isi data siswa fiktif, akun wali baru, dan PIN 4 angka.', 'Tekan "Daftarkan" dan ukur waktu sampai siswa tampil.'],
    data: 'Siswa fiktif "Uji Dua Delapan", NISN UJI-28', harapan: 'Siswa ke-28 tampil ≤ 2 detik, berstatus Belum Asesmen Awal, tanpa level; formulir tidak meminta email atau nomor HP siswa.' }),
  t('TC-012', ['REQ-F01', 'REQ-D05'], 'sistem', 'BVA (kuota 28 → 29)', 'Mencoba mendaftarkan siswa aktif ke-29', {
    gagal: true, prasyarat: 'Lanjutan TC-011: Kelas I-A berisi 28 siswa aktif.',
    langkah: ['Buka rombel Kelas I-A.', 'Coba tekan "Daftarkan Siswa".'],
    data: 'Kelas I-A, 28 siswa aktif', harapan: 'Tombol "Daftarkan Siswa" mati dan layar menerangkan bahwa rombel sudah penuh; jumlah siswa aktif tetap 28.' }),
  t('TC-013', ['REQ-F01', 'REQ-D05'], 'integrasi', 'BVA (kuota 28 → 29)', 'Server menolak siswa aktif ke-29', {
    gagal: true, prasyarat: 'Kelas I-A berisi 28 siswa aktif.', data: 'Panggilan `daftarkanSiswa` untuk siswa ke-29', harapan: 'Ditolak 422 `ERR_KUOTA_ROMBEL_PENUH`; jumlah siswa aktif tetap 28.',
    uji: u('server', 'siswa baru BELUM_ASESMEN_AWAL, tanpa level, persetujuan MENUNGGU; siswa aktif ke-29 ditolak') }),
  t('TC-014', ['REQ-F01', 'REQ-D05'], 'integrasi', 'EP (status keanggotaan)', 'Mengaktifkan kembali siswa Pindah saat rombel penuh', {
    gagal: true, prasyarat: 'Rombel berisi 28 siswa aktif dan satu siswa Pindah.', data: 'Ubah status Pindah → Aktif', harapan: 'Ditolak 422; tidak ada Jejak Perubahan baru.',
    uji: u('server', 'kembali ke AKTIF saat rombel berisi 28 siswa aktif → 422, tanpa jejak') }),

  t('TC-015', ['REQ-F07'], 'unit', 'BVA (umur token)', 'Token satu detik sebelum 60 menit', {
    prasyarat: 'Token berstatus Menunggu.', data: 'Umur token 59 menit 59 detik', harapan: 'Token masih berlaku (Menunggu).',
    uji: u('domain', 'MENUNGGU sebelum batas tetap MENUNGGU') }),
  t('TC-016', ['REQ-F07'], 'unit', 'BVA (umur token)', 'Token tepat 60 menit', {
    gagal: true, prasyarat: 'Token berstatus Menunggu.', data: 'Umur token 60 menit 0 detik', harapan: 'Token menjadi Kedaluwarsa.',
    uji: u('domain', 'MENUNGGU tepat pada batas → KEDALUWARSA') }),
  t('TC-017', ['REQ-F07'], 'integrasi', 'EP (pemilik token)', 'Token dipakai di Perangkat Kelas rombel lain', {
    gagal: true, prasyarat: 'Token aktif milik siswa Kelas I-A.', data: 'Token itu diketik di Perangkat Kelas III-A', harapan: 'Ditolak 403; sesi tidak terbuka.',
    uji: u('server', 'masukSesi Perangkat Kelas dari rombel lain → 403') }),
  t('TC-018', ['REQ-F07'], 'sistem', 'skenario use case (UC-07)', 'Token sampai jawaban terkirim', {
    prasyarat: 'Lanjutan TC-029: Budi berstatus Siap Asesmen Ulang. Guru sudah membuat akun Perangkat Kelas untuk Kelas I-A, dan HP kedua masuk dengan akun itu.',
    langkah: ['Di JeniuzKids Sekolah, buka asesmen ulang Budi dan tekan "Buat Token".', 'Ketik token itu di Perangkat Kelas I-A, lalu tekan "Mulai".', 'Jawab semua soal, lalu tekan "Kirim jawaban".', 'Amati status di layar guru.'],
    data: 'Budi, 10 bab Level 1', harapan: 'Perangkat menyapa "Budi"; tidak ada skor di Perangkat Kelas; status di layar guru berubah Menunggu → Dikerjakan → Dikirim.' }),
  t('TC-019', ['REQ-F07'], 'sistem', 'EP (token salah)', 'Lima kali salah mengetik token', {
    gagal: true, prasyarat: 'HP masuk sebagai Perangkat Kelas III-A (`perangkat_3a`) dan tersambung ke server.',
    langkah: ['Ketik lima token yang salah berturut-turut.', 'Coba mengetik lagi.', 'Tunggu 60 detik.'],
    data: 'Lima angka acak yang bukan token aktif', harapan: 'Setelah salah kelima, tombol angka mati dan hitung mundur 60 detik tampil; sesudahnya bisa mengetik lagi.' }),

  t('TC-020', ['REQ-F02', 'REQ-D02', 'REQ-D04'], 'sistem', 'skenario use case (UC-02)', 'Asesmen awal Andi sampai level disahkan', {
    prasyarat: `${PRA_WEB} Andi berstatus Belum Asesmen Awal.`,
    langkah: ['Buka asesmen awal Andi.', 'Geser penanda membaca lisan ke 70, 60, dan 65.', 'Jawab 8 dari 15 soal diagnostik dengan benar.', 'Tekan "Sahkan" dan ukur waktunya.'],
    data: 'Observasi 70/60/65; diagnostik 8/15 (53,33)', harapan: 'Skor awal 58,00 dan saran Level 2 tampil; setelah disahkan (≤ 1 detik) Andi berlevel 2 dan berstatus Berlatih.' }),
  t('TC-021', ['REQ-F02', 'REQ-D04'], 'integrasi', 'EP (pilihan level)', 'Level berbeda dari saran tanpa catatan', {
    gagal: true, prasyarat: 'Skor awal siswa menghasilkan saran Level 2.', data: 'Memilih Level 1; catatan kosong atau hanya spasi', harapan: 'Ditolak 422; siswa tetap Belum Asesmen Awal. Dengan catatan, pilihan yang sama sah.',
    uji: u('server', 'memilih Level 1 tanpa catatan → 422; dengan catatan → sah') }),
  t('TC-022', ['REQ-D02', 'REQ-F02', 'REQ-F04'], 'integrasi', 'transisi terlarang', 'Mengunduh paket sebelum asesmen awal', {
    gagal: true, prasyarat: 'Siswa berstatus Belum Asesmen Awal.', data: 'Panggilan `paketOffline` untuk siswa itu', harapan: 'Ditolak 422.',
    uji: u('server', 'AT-2: siswa BELUM_ASESMEN_AWAL → 422') }),

  t('TC-023', ['REQ-F03'], 'sistem', 'EP + BVA (4 → 3 soal)', 'Bab Literasi dengan soal Pemahaman Isi kurang dari 40%', {
    gagal: true, prasyarat: `${PRA_WEB} Pilih satu bab Literasi Level 2.`,
    langkah: ['Buka "Kelola Bab & Soal" dan pilih bab itu.', 'Ubah jenis soal latihan dari Pemahaman Isi ke Membaca Kata satu per satu; tekan "Simpan Soal" tiap kali.', 'Lanjutkan sampai penyimpanan yang akan menyisakan 3 soal Pemahaman Isi.'],
    data: '10 soal latihan; Pemahaman Isi 4 lalu 3', harapan: 'Dengan 4 soal masih tersimpan; perubahan yang menyisakan 3 soal ditolak dengan pesan "Bab Literasi butuh paling sedikit 4 dari 10 soal pemahaman isi."' }),
  t('TC-024', ['REQ-F03', 'REQ-N05'], 'integrasi', 'BVA (ukuran paket)', 'Paket bab lebih dari 1.536 KB', {
    gagal: true, prasyarat: 'Guru menyimpan bab beraudio dan bergambar.', data: 'Paket di bawah dan di atas 1.536 KB, audio ikut dihitung', harapan: 'Paket di atas batas ditolak; bab lama tidak berubah.',
    uji: u('server', 'paket lebih dari 1.536 KB ditolak; audio ikut dihitung') }),
  t('TC-025', ['REQ-F03', 'REQ-N03'], 'integrasi', 'EP (audio ada/tidak)', 'Soal Level 1 tanpa audio', {
    gagal: true, prasyarat: 'Guru menyimpan bab Level 1.', data: 'Satu soal tanpa rekaman suara', harapan: 'Ditolak dan pesan menyebut soalnya; setelah audio diisi, bab tersimpan.',
    uji: u('server', 'soal Level 1 tanpa audio ditolak dan pesannya menyebut soalnya; dengan audio diterima') }),

  t('TC-026', ['REQ-N01', 'REQ-F04'], 'sistem', 'uji NFR (tanpa jaringan)', 'Latihan penuh dalam mode pesawat', {
    prasyarat: `${PRA_WALI}`,
    langkah: ['Nyalakan mode pesawat, lalu mulai rekaman layar.', 'Buka Ganti Profil Anak, pilih Budi, ketik PIN 1234.', 'Kerjakan Bab 9 dengan minimal 8 jawaban benar; tekan "Dengarkan" di tiap soal.', 'Ukur jeda sampai layar soal tampil dan jeda dari jawaban terakhir sampai skor tampil. Ulangi 5 kali.', 'Kembali ke Dasbor Pendamping dan baca jumlah latihan yang belum terkirim.'],
    data: 'Budi, Bab 9; 5 percobaan', harapan: 'Audio berbunyi di semua soal; kedua jeda ≤ 1,5 detik pada kelima ulangan; kelima percobaan tercatat sebagai belum terkirim.' }),
  t('TC-027', ['REQ-N01', 'REQ-F06'], 'sistem', 'uji NFR (7 hari tanpa internet)', 'Tujuh hari berlatih tanpa internet lalu sinkron', {
    prasyarat: 'HP khusus uji ini masuk sebagai Wali dan paket sudah diunduh. Setelah itu, basis data server dicadangkan (urutannya penting: cadangan harus memuat sesi masuk HP ini).',
    langkah: ['26 Des: nyalakan mode pesawat dan catat jamnya.', 'Setiap hari, kerjakan minimal satu latihan Budi; catat bab, skor, dan jam.', '2 Jan, setelah genap 7 × 24 jam: pulihkan cadangan basis data dan matikan mode pesawat.', 'Tekan "Sinkronkan Sekarang". Bandingkan riwayat di server dengan catatan.'],
    data: 'Minimal 7 percobaan Budi', harapan: 'Latihan dan audio tetap jalan setiap hari; jumlah percobaan di server = jumlah di catatan (0% hilang); tidak ada percobaan ganda.' }),
  t('TC-028', ['REQ-N01', 'REQ-F06'], 'integrasi', 'uji NFR (jaringan putus)', 'Jaringan putus di tengah pengiriman', {
    gagal: true, prasyarat: 'HP menyimpan beberapa percobaan yang belum terkirim.', data: 'Sambungan diputus setelah sebagian batch sampai, lalu kirim ulang', harapan: '0 percobaan hilang dan 0 percobaan ganda.',
    uji: u('mobile', 'jaringan putus di tengah batch, lalu dikirim ulang: 0 percobaan hilang dan 0 duplikat') }),

  t('TC-029', ['REQ-F05', 'REQ-F06'], 'sistem', 'skenario use case (UC-05)', 'Bab ke-9 tersinkron membuat Budi Siap Asesmen Ulang', {
    prasyarat: 'Lanjutan TC-026: percobaan Bab 9 skor ≥ 80 masih di HP. Dasbor Guru menampilkan Budi Berlatih, progres 80%.',
    langkah: ['Matikan mode pesawat dan sambungkan HP ke server.', 'Tekan "Sinkronkan Sekarang" bila belum terkirim otomatis; ukur waktu sampai status di HP berubah.', 'Muat ulang Dasbor Guru.'],
    data: 'Budi: 8 bab tuntas + Bab 9', harapan: 'Progres 90% dan status Siap Asesmen Ulang dalam ≤ 1 detik setelah jawaban server; Dasbor Guru menampilkan status yang sama.' }),
  t('TC-030', ['REQ-F05'], 'integrasi', 'BVA (progres 80 → 90, ambang 85)', 'Progres di bawah dan di atas ambang', {
    prasyarat: 'Siswa Level 1 dengan 8 dari 10 bab tuntas.', data: '8/10 (80,00) lalu 9/10 (90,00)', harapan: '80,00 tetap Berlatih; 90,00 menjadi Siap Asesmen Ulang dalam respons sinkron yang sama.',
    uji: u('server', '8/10 tetap BERLATIH 80,00; Bab 9 tuntas → SIAP_ASESMEN_ULANG 90,00 dalam respons yang sama') }),
  t('TC-031', ['REQ-F06'], 'integrasi', 'skenario konflik', 'Bab yang sama dari HP Wali dan HP Relawan TBM', {
    prasyarat: 'Siswa Binaan yang dilatih di dua HP.', data: 'HP Wali skor 80; HP Relawan TBM skor 90', harapan: 'Skor Bab 90; dua baris riwayat tersimpan.',
    uji: u('server', 'HP wali 80 + HP TBM 90 → Skor Bab 90 dan 2 baris riwayat') }),
  t('TC-032', ['REQ-F06', 'REQ-N01'], 'integrasi', 'EP (UUID baru/lama)', 'Percobaan yang sama dikirim ulang', {
    prasyarat: 'Satu percobaan sudah diterima server.', data: 'UUID yang sama dikirim lagi', harapan: 'Dijawab diterima; riwayat tetap satu baris.',
    uji: u('server', 'UUID yang sama dikirim ulang → di-ack lagi, tanpa duplikat') }),
  t('TC-033', ['REQ-F06', 'REQ-F08'], 'integrasi', 'EP (waktu kerja)', 'Latihan lama tidak menghapus Remedial Bab', {
    gagal: true, prasyarat: 'Remedial Bab 4 baru dipasang.', data: 'Percobaan Bab 4 skor 90 yang dikerjakan sebelum remedial', harapan: 'Riwayat tersimpan, tetapi Remedial Bab 4 tetap ada.',
    uji: u('server', 'latihan sebelum remedial: riwayat tersimpan, remedial tetap') }),

  t('TC-034', ['REQ-F08', 'REQ-D04'], 'sistem', 'skenario use case (UC-08)', 'Guru meninjau dan mengesahkan asesmen ulang Budi', {
    prasyarat: 'Lanjutan TC-018: jawaban Budi berstatus Dikirim.',
    langkah: ['Buka "Tinjau Asesmen Ulang".', 'Isi tiga penilaian membaca lisan.', 'Hitung Nilai Total dengan tangan dan cocokkan dengan layar.', 'Tekan tombol Sahkan.'],
    data: 'Skor per bab dari TC-018; observasi 85/80/85', harapan: 'Nilai Total = 0,4 × rata-rata observasi + 0,6 × rata-rata skor bab; keputusan sesuai baris Tabel 7.4 yang cocok; sesi tidak bisa disahkan dua kali.' }),
  t('TC-035', ['REQ-F08', 'REQ-F06'], 'sistem', 'transisi status', 'Citra menuntaskan satu dari dua Remedial Bab', {
    prasyarat: 'Data demo baru di-reset; HP masuk sebagai Relawan TBM (`relawan_tbm`); paket Level 1 sudah diunduh. Citra remedial di Bab 4 dan Bab 10.',
    langkah: ['Buka profil Citra (PIN 9999) dan kerjakan Bab 4 dengan minimal 8 jawaban benar.', 'Sinkronkan.', 'Buka Dasbor Guru, Kelas III-A.'],
    data: 'Citra, Bab 4 skor ≥ 80', harapan: 'Penanda Bab 4 hilang; Bab 10 tetap remedial; status Citra tetap Remedial Bab.' }),

  t('TC-036', ['REQ-N02', 'REQ-F09', 'REQ-D06'], 'sistem', 'EP (izin TBM)', 'Relawan TBM hanya melihat Siswa Binaan', {
    gagal: true, prasyarat: 'Data demo baru di-reset. HP A masuk sebagai Wali; HP B masuk sebagai Relawan TBM.',
    langkah: ['Di HP B, baca daftar Siswa Binaan.', 'Di HP A, buka persetujuan Budi dan matikan "Izinkan Relawan TBM mendampingi".', 'Di HP B, tekan "Perbarui data anak" dan ukur waktunya.'],
    data: 'Siti (izin mati); Budi (izin dimatikan saat uji)', harapan: 'Awalnya hanya Budi dan Citra yang tampil, tanpa Siti; ≤ 1 detik setelah diperbarui, Budi hilang dengan pemberitahuan netral.' }),
  t('TC-037', ['REQ-F09', 'REQ-F06'], 'integrasi', 'BVA (waktu pencabutan)', 'Percobaan Relawan TBM sebelum dan sesudah izin dicabut', {
    gagal: true, prasyarat: 'Izin TBM dicabut pukul 10.00; HP Relawan TBM masih offline.', data: 'Percobaan pukul 09.30 dan 10.30', harapan: '09.30 diterima; 10.30 ditolak tanpa menggagalkan batch; profil dicabut dari HP.',
    uji: u('server', '09.30 diterima, 10.30 ditolak, profil dicabut') }),
  t('TC-038', ['REQ-N02'], 'integrasi', 'EP (pemilik data)', 'Wali meminta rapor anak orang lain', {
    gagal: true, prasyarat: 'Masuk sebagai Wali Budi.', data: 'Permintaan rapor Citra', harapan: 'Ditolak 403.',
    uji: u('server', 'wali meminta rapor anak lain → 403') }),
  t('TC-039', ['REQ-N02'], 'integrasi', 'BVA (5 → 6 percobaan)', 'Percobaan masuk ke-6 dalam 15 menit', {
    gagal: true, prasyarat: 'Lima kali salah sandi dalam 15 menit.', data: 'Percobaan ke-6 dengan sandi benar', harapan: 'Ditolak 429; pengguna diminta menunggu.',
    uji: u('server', 'salah ke-6 dalam 15 menit → 429, walau kata sandinya benar') }),
  t('TC-040', ['REQ-N03'], 'sistem', 'uji NFR (kegunaan)', 'Dari pilih profil sampai audio soal berbunyi', {
    prasyarat: `${PRA_WALI} HP sudah menampilkan Ganti Profil Anak.`,
    langkah: ['Rekam layar dengan penanda sentuhan menyala.', 'Pilih Budi, ketik PIN, buka bab, tekan "Dengarkan".', 'Hitung ketukan tanpa menghitung angka PIN.', 'Amati seluruh layar anak.'],
    data: 'Budi, PIN 1234', harapan: '≤ 3 ketukan sampai audio berbunyi; setiap soal punya tombol "Dengarkan"; tidak ada animasi berkedip.' }),
  t('TC-041', ['REQ-N03'], 'unit', 'BVA (kontras 4,5 : 1)', 'Kontras teks di design system', {
    prasyarat: '—', data: 'Semua pasangan warna teks dan latar di `packages/tampilan`', harapan: 'Semua rasio kontras ≥ 4,5 : 1.',
    uji: u('tampilan', 'teks ≥ 4,5:1') }),
  t('TC-042', ['REQ-N04'], 'sistem', 'uji NFR (tanpa jaringan)', 'Ganti profil Budi ke Siti tanpa internet', {
    prasyarat: `${PRA_WALI} Paket Level 2 juga sudah diunduh. Mode pesawat menyala.`,
    langkah: ['Buka profil Budi dan kerjakan satu bab.', 'Buka Ganti Profil Anak dan pilih Siti.', 'Ketik PIN salah satu kali, lalu PIN benar (5678).', 'Ukur waktu dari angka PIN terakhir sampai peta bab Siti tampil. Ulangi 5 kali.'],
    data: 'Budi (1234), Siti (5678)', harapan: 'PIN salah ditolak; profil Siti terbuka ≤ 3 detik pada kelima ulangan; latihan Budi tidak tampil di profil Siti.' }),

  t('TC-043', ['REQ-D01', 'REQ-D03'], 'sistem', 'EP (level siswa)', 'Siswa Kelas III memakai materi sesuai level', {
    prasyarat: `${PRA_WEB} HP masuk sebagai Wali.`,
    langkah: ['Di Dasbor Guru Kelas III-A, pakai saringan Level 1, Level 2, lalu Level 3.', 'Di HP, unduh paket, lalu buka peta bab Budi dan Siti bergantian.'],
    data: 'Citra (III-A, Level 1), Siti (III-A, Level 2), Budi (I-A, Level 1)', harapan: 'Satu rombel memuat siswa dari beberapa level; Budi hanya mendapat bab Level 1 dan Siti hanya bab Level 2.' }),
  t('TC-044', ['REQ-D03', 'REQ-F04'], 'integrasi', 'EP (level diminta)', 'Meminta paket di atas level aktif', {
    gagal: true, prasyarat: 'Budi berada di Level 1.', data: 'Permintaan paket Level 2 untuk Budi', harapan: 'Ditolak 403.',
    uji: u('server', 'AT-3: wali meminta paket di atas level aktif → 403') }),
  t('TC-045', ['REQ-D06'], 'sistem', 'skenario use case (UC-10)', 'Anonimisasi siswa yang sudah lulus', {
    prasyarat: 'Data demo baru di-reset; masuk ke JeniuzKids Sekolah sebagai Kepala Sekolah (`kepsek_jlarem1`).',
    langkah: ['Di panel "Siswa Lulus dan Pindah", tekan Anonimkan pada Rina Kartika.', 'Ketik nama yang salah dan amati tombolnya.', 'Ketik "Rina Kartika", lalu tekan "Anonimkan selamanya".'],
    data: 'Rina Kartika (Lulus)', harapan: 'Tombol mati selama nama belum cocok; sesudahnya nama berganti pseudonim dan layar menampilkan siapa yang menganonimkan serta tanggalnya.' }),
  t('TC-046', ['REQ-D07', 'REQ-F08'], 'sistem', 'EP (istilah klinis)', 'Catatan guru memuat istilah diagnosis', {
    gagal: true, prasyarat: 'Lanjutan TC-018, sebelum TC-034: jawaban Budi berstatus Dikirim.',
    langkah: ['Buka "Tinjau Asesmen Ulang" dan isi penilaian membaca lisan.', 'Tulis "Sepertinya DISLEKSIA" di catatan pedagogis.', 'Coba sahkan, lalu ganti catatannya.'],
    data: 'Catatan "Sepertinya DISLEKSIA"', harapan: 'Layar meminta istilah itu dihapus dan tombol Sahkan mati; setelah diganti, tombol aktif lagi.' }),
  t('TC-047', ['REQ-F10'], 'sistem', 'uji NFR (waktu tampil)', 'Rapor wali dan Dasbor Kepala Sekolah', {
    prasyarat: 'Data demo baru di-reset; HP masuk sebagai Wali; peramban masuk sebagai Kepala Sekolah.',
    langkah: ['Di HP, buka "Lihat rapor" untuk Budi.', 'Di peramban, muat ulang Dasbor Kepala Sekolah dan ukur waktu sampai semua rombel tampil. Ulangi 5 kali.'],
    data: 'Rapor Budi; 2 rombel', harapan: 'Rapor memuat angka dan keterangan tanpa peringkat atau istilah klinis; dasbor lengkap ≤ 2 detik pada kelima ulangan dan memuat Metrik Dampak.' }),
  t('TC-048', ['REQ-D01'], 'integrasi', 'EP (tingkat kelas dan level)', 'Siswa Kelas III di Level 1, 2, dan 3', {
    prasyarat: 'Rombel III-A.', data: 'Siswa Kelas III di ketiga level', harapan: 'Tingkat kelas tidak membatasi level; ketiganya diterima.',
    uji: u('server', 'siswa Kelas III bisa berada di Level 1, 2, dan 3 (REQ-D01)') }),
  t('TC-049', ['REQ-D06'], 'integrasi', 'transisi terlarang', 'Anonimisasi siswa yang masih aktif', {
    gagal: true, prasyarat: 'Masuk sebagai Kepala Sekolah; siswa berstatus Aktif.', data: 'Permintaan anonimisasi dengan nama yang benar', harapan: 'Ditolak 422; tidak ada data yang berubah.',
    uji: u('server', 'siswa AKTIF → 422, tidak ada yang berubah') }),
  t('TC-050', ['REQ-N04'], 'integrasi', 'EP (pemilik antrean)', 'Antrean latihan Siti tidak terlihat dari profil Budi', {
    prasyarat: 'Dua profil anak di satu HP Bersama.', data: 'Percobaan milik Siti; profil Budi dibuka', harapan: 'Antrean Siti tidak tampil di profil Budi.',
    uji: u('mobile', 'antrean Siti tidak terlihat dari profil Budi') }),
  t('TC-051', ['REQ-F10'], 'integrasi', 'EP (isi dasbor)', 'Dasbor sekolah tanpa peringkat', {
    prasyarat: 'Masuk sebagai Kepala Sekolah.', data: 'Permintaan dasbor sekolah', harapan: 'Jawaban server tidak memuat peringkat maupun skor per siswa.',
    uji: u('server', 'dasbor tidak memuat peringkat maupun skor per siswa') }),
  t('TC-052', ['REQ-N03'], 'integrasi', 'BVA (64 dp)', 'Ukuran tombol di layar latihan anak', {
    prasyarat: 'Layar latihan anak tampil.', data: 'Semua tombol di layar', harapan: 'Setiap target sentuh ≥ 64 dp dan tidak ada animasi berulang.',
    uji: u('mobile', 'target sentuh ≥ 64 dp dan tanpa animasi berulang') }),
];

// Kriteria penerimaan yang tidak dicakup kasus uji mana pun. REQ di sini tidak pernah ditulis "jalan".
export const belumTercakup = {
  'REQ-N04': 'isolasi ≥ 10 profil di satu HP belum diuji (data demo hanya punya 2 profil per wali)',
  'REQ-N05': 'kelancaran di Android 8 RAM 2 GB dan batas 50 MB per level belum diukur',
};
