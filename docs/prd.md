# PRD JeniuzKids v2 — Aplikasi Mobile TaRL Literasi & Numerasi SD (Offline-First)

- **Produk:** JeniuzKids (dulu CeRiMut). Ada dua permukaan: **JeniuzKids** (aplikasi Android Flutter) dan **JeniuzKids Sekolah** (website Flutter web untuk guru kelas & kepala sekolah). Lihat [ADR-0008](adr/0008-flutter-serverpod-semua-dart.md).
- **Tim (Kelompok CeRiMut, UG1 Teknik Informatika UDINUS):** Nadine Berliana Haty Imany (koordinator, literasi), Naylla Aura Prastica (kebutuhan & asesmen), In Sola Scriptura (desain konseptual, NFR, numerasi), Muhammad Zamil (model terstruktur, data & sinkronisasi)
- **Sumber:** dokumen G1 (Kajian Domain P05, Dokumen Kelompok G1, Arsip Diagram & DDL G1). PRD ini **memperbaiki** G1. Setiap penyimpangan dicatat di [§12 Deviasi dari G1](#12-deviasi-dari-g1). G1 v2 (`Dokumen Proyek RPL/RPL20251_UG1_Cerimut_G1_v2`) sudah diselaraskan dengan PRD ini; verifikasi rujukan regulasi ada di `Dokumen Proyek RPL/sumber-g1/sumber.md`.
- **Dokumen pendamping:** [`CONTEXT.md`](../CONTEXT.md) (glosarium, wajib dipakai untuk istilah), [`docs/adr/`](adr/) (keputusan arsitektur).

---

## 1. Tujuan & Scope

JeniuzKids menyambungkan seluruh siklus TaRL dalam satu alur: **Asesmen Awal → Level → Latihan Bab offline di HP Bersama → Sinkronisasi → Progres Level ≥ 85% → Asesmen Ulang → Naik Level atau Remedial Bab**. Penggunanya guru kelas, wali, relawan TBM, dan kepala sekolah di SD semi-rural, dengan studi kasus SD Negeri Jlarem 1.

**Scope v1 adalah prototipe untuk demo UAS dengan mesin yang benar-benar berjalan.** Latihan offline, sinkronisasi, aturan bisnis, RBAC, dan consent gate berjalan nyata. Ada juga Mode Demo bagi dosen penguji. Demo berjalan di perangkat kelompok pada jaringan lokal tanpa internet. Tidak ada hosting publik ([ADR-0012](adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)), dan aspek produksi (backup, observability, skala) belum ditargetkan.

### Non-goals (dilarang dibangun)
- Mata pelajaran selain Literasi Membaca & Numerasi Dasar; katalog perpustakaan.
- Video streaming atau aset per bab yang melebihi anggaran paket.
- Microservices, message broker (Kafka/RabbitMQ).
- Leaderboard atau peringkat kelas dalam bentuk apa pun.
- Email/no. HP pribadi siswa; NIK, slip gaji, atau foto rumah wali.
- Label diagnosis klinis/medis di status, catatan, maupun rapor.
- Kenaikan kelas/perpindahan rombel antar-tahun ajaran (di luar scope v1).
- Lebih dari satu akun wali per siswa (batasan v1).

## 2. Masalah & Metrik Dampak

Masalah lapangan (ringkas dari P05): pemetaan level manual memakan 2–3 hari (KD-01); LKS kertas tercecer (KD-15); sinyal rumah hilang dan satu HP dipakai sekeluarga (KD-16/21/27); relawan TBM tidak tahu level resmi anak (KD-17); laporan lewat grup WhatsApp membocorkan nilai dan menyita lembur guru (KD-18); deteksi kesiapan asesmen ulang tertunda 2–4 minggu, sementara bab remedial tidak tercatat (KD-19/20).

| Metrik | Target | Cara diukur di aplikasi |
| :--- | :--- | :--- |
| MD-01 Waktu asesmen awal satu rombel | ≤ 45 menit (≤ 1,5 menit/siswa) | `waktu_pengesahan − waktu_mulai` asesmen awal, dijumlah per rombel |
| MD-02 Hasil latihan hilang | 0% | Percobaan di antrean HP vs. yang diterima server (ack) |
| MD-03 Tunda rekap latihan rumah | ≤ 24 jam | `waktu_sinkron_server − waktu_kerja_asli` (median) |
| MD-04 Tunda deteksi Siap Asesmen Ulang | ≤ 1 detik setelah sinkron | Status dihitung ulang dalam transaksi sinkron yang sama |
| MD-05 Ketepatan sasaran remedial | 100% | Remedial hanya ada pada bab dengan skor asesmen < 80 |

Metrik ini diturunkan dari timestamp yang sudah ada, tanpa tabel event terpisah, dan ditampilkan di panel **Metrik Dampak** pada dasbor Kepala Sekolah.

## 3. Peran & Hak Akses

| Peran sistem | Siapa | Catatan |
| :--- | :--- | :--- |
| `GURU_KELAS` | Guru pengampu rombel | Satu-satunya pemegang wewenang pengesahan |
| `ORANG_TUA` | Wali (tepat satu per siswa) | Pemegang persetujuan; pendamping di HP keluarga |
| `RELAWAN_TBM` | Relawan Taman Bacaan | Hanya melihat siswa binaan |
| `KEPALA_SEKOLAH` | Kepala SD | Agregat & anonimisasi |
| `PERANGKAT_KELAS` | Gawai sekolah, dibuat guru, terikat 1 rombel | Hanya menjalankan asesmen ulang bertoken ([ADR-0005](adr/0005-asesmen-ulang-lewat-perangkat-kelas.md)) |

**Siswa tidak punya akun server.** Siswa hanya ada sebagai Profil Anak di HP Bersama (dipilih dengan PIN Profil) atau sebagai pemegang token di Perangkat Kelas. Semua panggilan API memakai identitas pendamping atau perangkat.

| Fitur | Guru | Wali | Relawan TBM | Kepsek | Perangkat Kelas |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Kelola rombel, daftarkan siswa, buat akun perangkat kelas | C R U | R (anaknya) | — | R | — |
| Persetujuan wali & izin TBM | C R (unggah form fisik) | C R U | R (status binaan) | R (audit) | — |
| Asesmen awal & pengesahan level | C R U | R (hasil anak) | R (level binaan) | R (agregat) | — |
| Kelola bab & soal | C R U D | — | — | R | — |
| Unduh paket offline & dampingi latihan | R | R | R | — | — |
| Sinkronisasi percobaan latihan | R (pantau) | C | C | — | — |
| Token & pengesahan asesmen ulang | C R U | R (hasil & bab remedial) | R (bab remedial) | R (agregat) | Kerjakan dengan token |
| Rapor individu / dasbor agregat | R (rombelnya) | R (anaknya) | R (binaan) | R (sekolah) | — |
| Status keanggotaan & anonimisasi | U (lulus/pindah) | — | — | U (anonimisasi) | — |

## 4. Arsitektur

Detailnya ada di [ADR-0008](adr/0008-flutter-serverpod-semua-dart.md). Prinsip rule engine murni berasal dari [ADR-0001](adr/0001-monorepo-ts-rule-engine-bersama.md).

- **Pub workspace Dart** (semua bagian ditulis dalam Dart)
  - `packages/domain`: aturan bisnis sebagai **fungsi murni** Dart (tanpa Serverpod, DB, jaringan, atau jam sistem; waktu dioper sebagai argumen). Dipanggil oleh server, JeniuzKids, dan JeniuzKids Sekolah, dan diuji dengan unit test.
  - `jeniuzkids_server`: Serverpod + PostgreSQL 16, berbentuk modular monolith dengan kelompok endpoint `rombelPdp`, `materiPaket`, `sinkronisasi`, `asesmen`, `pelaporan`. Login memakai identity provider custom (username/no. HP + kata sandi, bcrypt cost 12) dan token JWT Serverpod. Peran dipetakan ke `Scope`, ditambah pemeriksaan consent gate di endpoint.
  - `jeniuzkids_client`: klien Dart hasil generate Serverpod, dipakai kedua app.
  - `apps/mobile` (**JeniuzKids**): Flutter Android, Riverpod, drift (SQLite). Satu APK untuk wali, relawan TBM, profil anak, dan perangkat kelas. Peran setelah login menentukan layar, dan `PERANGKAT_KELAS` terkunci di layar token.
  - `apps/web` (**JeniuzKids Sekolah**): Flutter web responsif + Riverpod untuk guru kelas dan kepala sekolah. Selalu online.
  - `packages/tampilan`: design system sebagai paket Dart (ThemeData + ThemeExtension register Anak/Pendamping, ikon Phosphor dengan nama domain (huruf dibundel, [ADR-0010](adr/0010-ikon-phosphor-dibundel-tanpa-phosphor-flutter.md)), huruf Nunito, avatar profil anak). Satu-satunya sumber nilai visual untuk kedua app ([ADR-0007](adr/0007-design-system-dan-packages-tampilan.md), [ADR-0008](adr/0008-flutter-serverpod-semua-dart.md)).
  - Semua antarmuka berbahasa Indonesia.
- **Lingkungan:** `docker compose` (Postgres + Serverpod + JeniuzKids Sekolah) untuk pengembangan dan demo UAS ([ADR-0012](adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)). Saat demo, compose berjalan di laptop kelompok, dan laptop serta HP Android tersambung ke hotspot HP tanpa data seluler. APK menjangkau server lewat HTTP polos. Alamat bawaannya dari `--dart-define=ALAMAT_SERVER`, dan bisa diganti lewat tautan "Ganti alamat server" di layar login. Tidak ada hosting publik.
- **Mode Demo** (`DEMO_MODE=true`), ada di tiap app sesuai perannya. Server membaca `DEMO_MODE` dari lingkungannya dan menolak `demo.resetDataDemo` (`ERR_MODE_DEMO_MATI`) bila bukan `true`. Kedua app menampilkan kontrolnya hanya bila dibangun dengan `--dart-define=DEMO_MODE=true` (tiket 45; APK CI dan build web demo memakainya, lihat README). Pengalih peran selalu **login sungguhan** ke akun seed, sehingga RBAC server tetap teruji. Semua kontrol ini tidak tampil bila flag mati. Reset memulihkan seed: semua id dan token berganti, HP yang me-reset dikosongkan lalu kembali ke login, dan perangkat lain perlu masuk lagi.
  - **JeniuzKids:** pengalih Wali / Relawan TBM / Perangkat Kelas, toggle **Offline** yang memutus semua panggilan server dari aplikasi untuk menyimulasikan Airplane Mode, dan tombol **Reset Data Demo**.
  - **JeniuzKids Sekolah:** pengalih Guru Kelas / Kepala Sekolah dan tombol **Reset Data Demo**.

### 4.1 Penyimpanan lokal (drift `jeniuzkids_offline_db`)
- `profil_anak`: id_pendamping, id_siswa, nama_panggilan, nama_rombel, level_aktif, status_belajar, persentase_progres, pin_hash, pin_salt, status_persetujuan, izin_berbagi_tbm, status_bab[] (salinan dari server), ukuran_paket_kb, last_synced_at, dicabut_pada. Profil terpisah per akun pendamping, karena satu HP Bersama bisa dipakai akun wali dan akun TBM.
  - Saat HP memperbarui profil, profil yang tidak lagi dikembalikan server dihapus beserta antreannya. Bila masih ada antrean tertunda, profil itu hanya disembunyikan (`dicabut_pada` terisi), lalu dihapus setelah antreannya dikirim (§5.8).
- `paket_level`: per level, berisi bab, soal, ilustrasi, dan file audio soal. Dipakai bersama oleh semua profil di level yang sama. Paket baru menggantikan paket lama hanya setelah semua berkasnya lengkap.
- `antrean_latihan`: id_percobaan_lokal (UUID v4), id_siswa, id_bab, id_pendamping, skor, waktu_kerja_asli, status (`TERTUNDA` | `DITERIMA` | `DITOLAK`), kode_tolak. Item `DITOLAK` (dari `ditolak[]`, §8.1) tetap disimpan, tetapi tidak dikirim ulang dan tidak dihitung di banner.
- `pin_gagal`: id_siswa, waktu. Menjaga jeda PIN (§5.10) tetap berlaku setelah aplikasi ditutup.
- Progres yang tampil di HP dihitung oleh `packages/domain` dari salinan status bab ditambah antrean tertunda. Angka di HP adalah **perkiraan**, sedangkan angka resmi berasal dari server.

## 5. Aturan Bisnis

Semua ambang dibandingkan setelah dibulatkan ke 2 desimal (half-up).

### 5.1 Pendaftaran & kuota (REQ-F01, REQ-D05)
- Rombel memuat paling banyak **28 siswa berstatus keanggotaan `AKTIF`** (Permendikbudristek 47/2023 Ps. 8 ayat (2) huruf d). Pendaftaran siswa aktif ke-29 ditolak `422`. Pengecualian Ps. 8 ayat (4) untuk wilayah dengan akses atau jumlah pendidik terbatas belum didukung v1 (§13).
- Data siswa: nama lengkap, nama panggilan, NISN lokal (unik), tanggal lahir, wali, PIN Profil. **Tidak ada** email atau no. HP siswa.
- Siswa baru berstatus `BELUM_ASESMEN_AWAL`, tanpa level, dengan persetujuan wali `MENUNGGU`.
- Satu guru kelas boleh mengampu beberapa rombel; setiap rombel diampu tepat satu guru.
- **Akun wali** ikut dibuat saat pendaftaran. Guru mengisi username/no. HP wali, nama wali, dan kata sandi awal (§5.14). Bila username itu sudah milik akun wali, siswa ditautkan ke akun tersebut dan kata sandinya tidak berubah; bila milik peran lain → 422. Kata sandi awal akun Perangkat Kelas juga diketik guru.

### 5.2 Asesmen Awal (REQ-F02, REQ-D02)
- `skor_awal = 0,4 × rata-rata(3 indikator Observasi Lisan) + 0,6 × skor soal diagnostik`.
- Soal diagnostik (`ASESMEN_AWAL`) tidak terikat bab.
- **Rekomendasi** sistem: `< 55` → Level 1; `55–79,99` → Level 2; `≥ 80` → Level 3.
- Guru mengesahkan level. Guru **boleh memilih level selain rekomendasi**, asalkan mengisi catatan pedagogis.
- Setelah disahkan: level aktif terisi, status menjadi `BERLATIH`.
- Selama `BELUM_ASESMEN_AWAL`, siswa tidak bisa mengunduh paket maupun berlatih (`422`).
- *Contoh:* observasi 70/60/65 (rata-rata 65) dan diagnostik 50 → `26 + 30 = 56` → rekomendasi Level 2.

### 5.3 Latihan (REQ-F04)
- Setiap bab punya **10 soal latihan** pilihan ganda A/B/C. Skor percobaan = % jawaban benar.
- Semua bab di level aktif **terbuka tanpa urutan wajib**. Peta bab menyorot bab belum tuntas dengan nomor terendah.
- Percobaan **boleh diulang tanpa batas**. Setiap percobaan disimpan sebagai riwayat yang tidak pernah diubah.
- Siswa tidak bisa membuka bab di atas level aktifnya (`403`).

### 5.4 Status Bab & Progres Level (REQ-F05) — [ADR-0002](adr/0002-status-bab-siswa-dan-riwayat-append-only.md)
Per siswa per bab:
- **Skor Bab** = skor tertinggi dari semua percobaan latihan (*high-water mark*).
- **Bab Tuntas** jika tidak sedang remedial **dan** salah satu kondisi berikut terpenuhi:
  - Skor Bab ≥ ambang lulus bab (default 80), atau
  - skor bab tersebut di asesmen ulang terakhir ≥ 80. Ketuntasan dari asesmen ini berlaku walaupun bab belum tuntas di latihan.
- Sumber tuntas `ASESMEN` bila skor asesmen ulang terakhir ≥ 80 (§5.7), selain itu `LATIHAN`.
- **Progres Level** = jumlah Bab Tuntas ÷ jumlah bab di level aktif × 100.

### 5.5 Status belajar siswa
```
BELUM_ASESMEN_AWAL --(pengesahan asesmen awal)--> BERLATIH
BERLATIH / SIAP_ASESMEN_ULANG / REMEDIAL_BAB dihitung ulang setiap kali status bab berubah:
  ada bab remedial            -> REMEDIAL_BAB
  progres >= 85,00            -> SIAP_ASESMEN_ULANG
  selain itu                  -> BERLATIH
SIAP_ASESMEN_ULANG --(asesmen ulang lulus, Level 1/2)--> BERLATIH di level berikutnya (progres 0)
SIAP_ASESMEN_ULANG --(asesmen ulang lulus, Level 3)----> LULUS_FASE (terminal)
SIAP_ASESMEN_ULANG --(asesmen ulang gagal)-------------> REMEDIAL_BAB (dihitung ulang; tanpa bab remedial tetap SIAP_ASESMEN_ULANG, §13 no. 7)
```
*Contoh:* 8/10 bab tuntas = 80,00% → `BERLATIH`. Bab ke-9 tuntas = 90,00% → `SIAP_ASESMEN_ULANG`.

### 5.6 Asesmen Ulang (REQ-F07, REQ-F08) — [ADR-0005](adr/0005-asesmen-ulang-lewat-perangkat-kelas.md)
1. Guru membuat **Token Sesi Asesmen** untuk satu siswa berstatus `SIAP_ASESMEN_ULANG`.
   - Token terdiri dari 4 digit dan unik di antara token aktif rombel itu.
   - Berlaku 60 menit dan hanya bisa dipakai sekali. Batas 60 menit hanya berlaku untuk memasukkan token; jawaban sesi yang sudah dibuka tetap diterima walau dikirim sesudahnya. Token yang tidak dipakai sampai batasnya menjadi `KEDALUWARSA`.
2. Siswa mengetik token di **Perangkat Kelas** milik rombelnya.
   - Perangkat menampilkan nama panggilan siswa, lalu soal asesmen ulang untuk **semua bab di level aktif** (2–3 soal per bab).
   - Soal `PEMAHAMAN_ISI` tampil bersama teks bacaan babnya. Soal lain tampil tanpa bacaan, karena bacaan itu bisa memuat jawabannya.
   - Setelah 5 kali salah token, perangkat terkunci selama 60 detik.
3. Jawaban dikirim ke server (perangkat kelas harus online).
4. Guru meninjau di JeniuzKids Sekolah (bisa dibuka di peramban HP guru):
   - Skor per bab = % benar soal bab tersebut.
   - Khusus Level 1, guru mengisi 3 indikator Observasi Lisan.
   - Guru menulis catatan pedagogis (opsional).
5. **Nilai Total:**
   - Level 2/3: `rata-rata skor per bab` (setiap bab berbobot sama).
   - Level 1: `0,4 × rata-rata Observasi Lisan + 0,6 × rata-rata skor per bab`.
6. Guru mengesahkan.
   - **Lulus (≥ 80,00):** naik satu level (Level 3 → `LULUS_FASE`), progres level baru 0, hitungan gagal beruntun direset ke 0, dan penanda Perlu Pendampingan Khusus dimatikan.
   - **Gagal (< 80,00):** lihat §5.7.
- Data yang masih tertunda di HP lain **tidak** memblokir asesmen ulang ([ADR-0003](adr/0003-aturan-sinkronisasi.md)). Dasbor guru menampilkan waktu sinkron terakhir per perangkat sebagai bahan pertimbangan.

### 5.7 Remedial Bab & Pendampingan (REQ-F08, REQ-D07)
Jika asesmen ulang gagal:
- Setiap bab dengan skor asesmen **< 80** → `wajib_ulang_remedial = TRUE`, dan waktu pemasangan penanda dicatat.
- Setiap bab dengan skor asesmen **≥ 80** → Bab Tuntas (sumber: asesmen).
- Status siswa → `REMEDIAL_BAB`, gagal beruntun +1. Jika gagal beruntun ≥ 3 → **Perlu Pendampingan Khusus** dengan teks "Perlu Pendampingan Khusus Guru & Orang Tua".
- Penanda remedial **hanya hilang** oleh percobaan latihan tuntas yang `waktu_kerja_asli`-nya **setelah** penanda dipasang ([ADR-0003](adr/0003-aturan-sinkronisasi.md)).

*Contoh (fixture uji dengan level 2 bab, Level 2):* Bab 1 = 90, Bab 2 = 55 → nilai total **72,50** → hanya Bab 2 remedial. Bab 1 tuntas.
*Contoh Level 1 (2 bab):* observasi 85/80/85 (rata-rata 83,33) dan skor bab 90 & 55 (rata-rata 72,50) → `33,33 + 43,50 = 76,83` → gagal.
*Contoh latihan lama:* remedial Bab 4 dipasang Selasa. Latihan Bab 4 skor 90 dikerjakan Senin dan baru tersinkron Rabu. Latihan itu tersimpan sebagai riwayat, tetapi **tidak** menghapus remedial.

### 5.8 Sinkronisasi (REQ-F06) — [ADR-0003](adr/0003-aturan-sinkronisasi.md)
- HP mengirim antrean tertunda per batch saat online, otomatis maupun lewat tombol "Sinkronkan Sekarang".
- Server memproses setiap item sebagai berikut:
  1. **Otorisasi item:**
     - Wali hanya boleh mengirim percobaan anaknya sendiri.
     - Relawan TBM hanya boleh mengirim percobaan siswa binaan, **atau** percobaan dengan `waktu_kerja_asli` sebelum waktu izin TBM dicabut.
     - Item yang tidak berhak ditolak per item, tanpa menggagalkan satu batch.
     - Juga ditolak per item: siswa atau bab tidak dikenal, dan bab di atas level aktif (`ERR_TIDAK_BERHAK`); siswa belum asesmen awal (`ERR_PREREQUISITE_NOT_MET`); skor di luar 0–100 (`ERR_MASUKAN_TIDAK_SAH`). Bab level yang sudah dilewati tetap diterima, tetapi progres dan status belajar hanya dihitung dari bab level aktif.
  2. **Idempoten:** `id_percobaan_lokal` yang sudah ada tidak disisipkan ulang, tetapi tetap di-ack. Kiriman ulang dari pendamping yang sama di-ack sebelum otorisasi, karena haknya bisa dicabut setelah respons pertama hilang. UUID yang sudah dipakai siswa lain ditolak (`ERR_TIDAK_BERHAK`).
  3. Riwayat disisipkan (append-only) beserta `id_perangkat`, lalu status bab dan status belajar siswa dihitung ulang dalam **transaksi yang sama**. Setiap item punya transaksinya sendiri dengan baris siswa dikunci, sehingga batch serentak dari beberapa HP tidak saling menimpa.
- Respons berisi `ack_ids`, ringkasan status per siswa, dan `profil_dicabut[]`. HP **menghapus** profil dan antrean milik siswa di `profil_dicabut` setelah item yang di-ack selesai, lalu menampilkan pemberitahuan netral ("Profil Budi tidak lagi tersedia di perangkat ini").
- HP menampilkan banner selama ada antrean tertunda.

### 5.9 Persetujuan Wali & TBM (REQ-F09, REQ-D06)
- Selama persetujuan `MENUNGGU`, guru tetap bisa mengasesmen dan anak tetap bisa berlatih. Hanya **akses TBM yang terkunci**. Dasbor wali menampilkan ajakan memberi persetujuan. *(Asumsi hukum, lihat §13.)*
- Siswa menjadi Siswa Binaan jika persetujuan `DISETUJUI` **dan** izin berbagi TBM aktif.
- Relawan TBM hanya menerima: id siswa, nama panggilan, nama rombel, level aktif, status belajar, progres, dan bab belum tuntas.
- Pencabutan izin langsung berlaku di server (query berikutnya), dan berlaku di HP relawan pada sinkronisasi/refresh berikutnya.
- Guru dapat mengunggah **form persetujuan fisik** (JPG/PNG/PDF ≤ 2 MB). Berkas disimpan di volume server lewat antarmuka storage yang bisa diganti ke S3, dan hanya guru serta kepsek yang bisa membukanya.

### 5.10 PIN Profil (REQ-N04) — [ADR-0004](adr/0004-pin-sebagai-pemisah-profil.md)
- PIN di-hash dengan PBKDF2-SHA256 memakai salt per siswa. Fungsi hash yang sama dari paket kriptografi Dart dipakai server dan JeniuzKids. Hash dan salt diunduh ke HP pendamping yang berhak, lalu diverifikasi offline.
- Setelah 5 kali salah, ada jeda 30 detik.
- PIN dinyatakan sebagai **pemisah profil**, bukan pengaman data.

### 5.11 Status Keanggotaan & Anonimisasi (REQ-D06)
- Guru menandai siswa `LULUS` atau `PINDAH`. Siswa itu keluar dari kuota rombel dan tidak bisa berlatih lagi.
- Guru boleh mengembalikan siswa ke `AKTIF` selama siswa itu belum dianonimkan. Pengembalian tunduk pada kuota 28 yang sama dengan pendaftaran (→ 422).
- Setiap perubahan status keanggotaan dan setiap anonimisasi dicatat sebagai **Jejak Perubahan** (`jejak_perubahan`: siapa, kapan, jenis) dalam transaksi yang sama. Alasan perubahan tidak dicatat. Jejak hanya untuk audit; sinkronisasi tetap menilai status keanggotaan saat sinkron ([ADR-0011](adr/0011-jejak-perubahan-tabel-ke-12.md)).
- Kepala Sekolah menjalankan **Anonimisasi** untuk siswa lulus/pindah:
  - Nama lengkap dan nama panggilan diganti pseudonim (mis. `Siswa-7F3A`).
  - Tanggal lahir dikosongkan, NISN diganti pseudonim, PIN dihapus.
  - Persetujuan wali dan berkas form fisik dihapus. Wali siswa dilepas (`id_wali` NULL).
  - Catatan pedagogis guru di riwayat asesmen siswa itu dikosongkan, karena bisa memuat nama anak.
  - Riwayat skor (latihan dan asesmen) dipertahankan untuk statistik.
- Anonimisasi **tidak dapat dibatalkan**, sehingga butuh konfirmasi dengan mengetik nama siswa.

### 5.12 Larangan istilah klinis (REQ-D07)
- Daftar blokir: disleksia, diskalkulia, autisme, retardasi, idiot, cacat mental, gangguan jiwa.
- Pencocokan substring tanpa membedakan huruf besar/kecil, pada catatan pedagogis dan semua teks bebas guru. Pelanggaran ditolak `422`, dan UI memblokir tombol pengesahan secara langsung.

### 5.13 Validasi materi (REQ-F03)
- Bab Literasi: minimal 40% soal latihannya berjenis `PEMAHAMAN_ISI`.
- Soal Level 1 wajib punya **file audio** prompt (Opus/MP3 ≤ 50 KB), dibuat lebih dulu dari teks audio (TTS saat seed atau rekaman). Seed v1 memakai MP3 mono 32 kbps dari MMS-TTS `facebook/mms-tts-ind` (CC-BY-NC-4.0), karena MP3 pasti bisa diputar di Android 8. JeniuzKids memutar file ini offline dan tidak memakai TTS bawaan HP ([ADR-0008](adr/0008-flutter-serverpod-semua-dart.md)).
- Ukuran paket per bab **dihitung server** saat pengemasan (JSON + WebP ≤ 30 KB/gambar + audio). Paket di atas 1.536 KB ditolak.
- Bab yang sudah dikerjakan siswa tidak bisa dipindah ke level lain (`ERR_MASUKAN_TIDAK_SAH`), karena status bab dan Progres Level siswa terikat ke level itu. Bab tidak bisa dihapus lewat aplikasi.

### 5.14 Kata sandi & pembatasan login (REQ-N02)
- Kata sandi akun dewasa dan Perangkat Kelas minimal 8 karakter, di-hash bcrypt cost 12.
- Login dibatasi 5 kali gagal per akun per 15 menit; percobaan berikutnya ditolak `429` sampai jendela berakhir.

## 6. Kebutuhan

MoSCoW: 13 Must, 6 Should, 3 Could (Must 59,09%). Ringkasan G1 v1 menulis 12/7/3, padahal penjumlahan per kebutuhan menghasilkan 13/6/3 (§12 #25). ID mengikuti format petunjuk RPL (`REQ-F01`, bukan `REQ-F-01`). Kolom "Perubahan" merujuk ke §12.

### 6.1 Fungsional
| ID | Prio | Kebutuhan | Kriteria penerimaan | Perubahan |
| :--- | :--- | :--- | :--- | :--- |
| REQ-F01 | Must | Pendaftaran siswa tanpa email & rombel ≤ 28 | Siswa ke-1..28 terdaftar ≤ 2 dtk tanpa email; siswa aktif ke-29 → 422; siswa baru `BELUM_ASESMEN_AWAL`, tanpa level | Kuota menghitung status keanggotaan `AKTIF` |
| REQ-F02 | Must | Asesmen awal & penetapan level | Siswa `BELUM_ASESMEN_AWAL` diblokir latihan (422); pengesahan mengisi level dan status `BERLATIH` ≤ 1 dtk; level ≠ rekomendasi tanpa catatan → 422 | Rumus 40/60, rekomendasi + override |
| REQ-F03 | Must | Kelola bab & soal berjenjang | Literasi < 40% `PEMAHAMAN_ISI` ditolak; soal L1 tanpa audio ditolak; paket > 1.536 KB ditolak | Ukuran paket dihitung server |
| REQ-F04 | Must | Unduh paket & latihan offline | Dalam Airplane Mode latihan terbuka, audio berbunyi, skor dihitung ≤ 1,5 dtk; menghasilkan UUID v4 & `waktu_kerja_asli` | 10 soal/bab, ulang tanpa batas |
| REQ-F05 | Must | Progres level & deteksi Siap Asesmen Ulang | 8/10 → `BERLATIH`; bab ke-9 tersinkron → `SIAP_ASESMEN_ULANG` ≤ 1 dtk | Dihitung dari status bab |
| REQ-F06 | Must | Sinkronisasi batch & konflik multi-perangkat | Kirim ulang UUID sama tidak duplikat; HP wali 80 + HP TBM 90 → skor bab 90, kedua riwayat tersimpan | Otorisasi per item; `profil_dicabut` |
| REQ-F07 | Should | Token & sesi asesmen ulang terverifikasi | Siswa tidak `SIAP_ASESMEN_ULANG` → token ditolak 422; wali/TBM → 403; token kedaluwarsa/terpakai → 422; perangkat rombel lain → 403 | Lewat `PERANGKAT_KELAS`; data tertunda bukan gerbang |
| REQ-F08 | Must | Evaluasi asesmen ulang, naik level, remedial bab | Nilai 85,00 → naik level +1; Bab 1 = 90 & Bab 2 = 55 → 72,50, hanya Bab 2 remedial | Rata-rata per bab; semua bab diuji |
| REQ-F09 | Should | Persetujuan wali & izin TBM | Izin TBM mati → siswa tidak muncul di akun TBM; pencabutan berlaku pada request berikutnya (≤ 1 dtk) | Revokasi offline (§5.8) |
| REQ-F10 | Could | Rapor anak & dasbor kepsek | Rapor angka + deskripsi tanpa istilah medis & tanpa peringkat; dasbor semua rombel ≤ 2 dtk; panel Metrik Dampak | + Metrik Dampak |

### 6.2 Non-fungsional
| ID | Prio | Kebutuhan |
| :--- | :--- | :--- |
| REQ-N01 | Must | Latihan, audio, dan penilaian berjalan ≥ 7 hari tanpa internet; layar soal ≤ 1,5 dtk dari penyimpanan lokal; 0% kehilangan percobaan saat jaringan putus-nyambung. |
| REQ-N02 | Must | Wali mengakses siswa lain → 403 (100%); TBM hanya menerima atribut minimal; perangkat kelas tidak bisa membaca daftar siswa/skor; tidak ada leaderboard; kata sandi bcrypt cost 12; PIN sesuai §5.10. |
| REQ-N03 | Must | Target sentuh layar anak ≥ 64×64 dp; kontras ≥ 4,5:1; ≤ 3 ketukan dari pilih profil sampai audio soal berbunyi; 100% soal L1 punya tombol audio; tanpa animasi berkedip. |
| REQ-N04 | Should | Ganti profil via PIN ≤ 3 dtk dalam kondisi 100% offline; isolasi antrean & riwayat untuk ≥ 10 profil di satu HP. |
| REQ-N05 | Could | Paket ≤ 1.536 KB/bab; lancar di Android 8+ RAM 2 GB; ≤ 50 MB penyimpanan per level. |

### 6.3 Domain & regulasi
| ID | Prio | Kebutuhan |
| :--- | :--- | :--- |
| REQ-D01 | Must | Tingkat kelas (rombel) terpisah dari level TaRL. Contoh: siswa Kelas III di Level 1. |
| REQ-D02 | Must | Asesmen awal wajib sebelum latihan (DB constraint + guard endpoint, 422). |
| REQ-D03 | Must | Level 1 ↔ Jenjang A, Level 2 ↔ B1–B3, Level 3 ↔ C; akses ke materi di atas level aktif → 403. |
| REQ-D04 | Should | Hanya `GURU_KELAS` yang boleh mengubah level; setiap asesmen mencatat guru penguji. |
| REQ-D05 | Should | Kuota rombel ≤ 28 siswa aktif (CHECK + validasi aplikasi). |
| REQ-D06 | Should | Minimalisasi data, consent gate TBM, status keanggotaan & anonimisasi (UU PDP Ps. 25 & 43). |
| REQ-D07 | Could | Gagal ≥ 3 kali berturut-turut → penanda non-klinis; blokir istilah klinis. |

## 7. Skema Data (PostgreSQL 16 — 12 tabel)

Perubahan dari G1 ditandai `-- [DEV]`.

DDL di bawah adalah **skema target**. Tabel dibangun dari model Serverpod (`.spy.yaml`, id `UuidValue`), sedangkan CHECK, constraint lintas kolom, dan partial unique index yang tidak dihasilkan Serverpod ditambahkan dengan SQL tangan (satu sumber: `jeniuzkids_server/migrations/sql_tangan.sql`, disalin ke `migration.sql` dan `definition.sql` migrasi). Aturan yang sama juga divalidasi di `packages/domain` sebelum data disimpan ([ADR-0008](adr/0008-flutter-serverpod-semua-dart.md)). Tabel akun milik modul auth Serverpod dan tabel `login_gagal` (pembatas login §5.14) boleh ada di samping tabel-tabel ini, tetapi peran dan data akun tetap mengikuti tabel `pengguna`, yang `id`-nya sama dengan id AuthUser ([ADR-0014](adr/0014-auth-jwt-modul-serverpod-dan-tabel-login-gagal.md)). Penyesuaian untuk Serverpod (PK selalu kolom `id` UUID, kode level dijaga CHECK alih-alih FK, tipe kolom Serverpod) dicatat di [ADR-0013](adr/0013-skema-serverpod-id-uuid-dan-kode-level.md).

```sql
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

CREATE TABLE pengguna (
    id_pengguna UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_lengkap VARCHAR(100) NOT NULL,
    no_hp_atau_username VARCHAR(30) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    peran VARCHAR(20) NOT NULL CHECK (peran IN
        ('GURU_KELAS','ORANG_TUA','RELAWAN_TBM','KEPALA_SEKOLAH','PERANGKAT_KELAS')),   -- [DEV] + PERANGKAT_KELAS
    id_rombel_perangkat UUID NULL,                                                    -- [DEV] FK ditambah setelah rombel dibuat
    status_aktif BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE rombel (
    id_rombel UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nama_rombel VARCHAR(30) NOT NULL,
    tingkat_kelas SMALLINT NOT NULL CHECK (tingkat_kelas BETWEEN 1 AND 6),
    tahun_ajaran VARCHAR(9) NOT NULL,
    kuota_maksimal SMALLINT NOT NULL DEFAULT 28 CHECK (kuota_maksimal BETWEEN 1 AND 28),
    id_guru_wali UUID NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT
);

ALTER TABLE pengguna
    ADD CONSTRAINT fk_rombel_perangkat FOREIGN KEY (id_rombel_perangkat) REFERENCES rombel(id_rombel),
    ADD CONSTRAINT chk_perangkat_rombel CHECK ((peran = 'PERANGKAT_KELAS') = (id_rombel_perangkat IS NOT NULL));

CREATE TABLE level_pembelajaran (
    id_level VARCHAR(15) PRIMARY KEY CHECK (id_level IN ('LEVEL_1','LEVEL_2','LEVEL_3')),
    kode_jenjang_bskap VARCHAR(20) NOT NULL CHECK (kode_jenjang_bskap IN ('JENJANG_A','JENJANG_B1_B3','JENJANG_C')),
    nama_level_lapangan VARCHAR(60) NOT NULL,
    urutan_level SMALLINT NOT NULL UNIQUE CHECK (urutan_level BETWEEN 1 AND 3),
    syarat_progres_latihan NUMERIC(5,2) NOT NULL DEFAULT 85.00 CHECK (syarat_progres_latihan = 85.00),
    syarat_nilai_asesmen NUMERIC(5,2) NOT NULL DEFAULT 80.00 CHECK (syarat_nilai_asesmen = 80.00)
);

CREATE TABLE siswa (
    id_siswa UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    nisn_lokal VARCHAR(20) NOT NULL UNIQUE,                 -- pseudonim setelah anonimisasi
    nama_lengkap VARCHAR(100) NOT NULL,
    nama_panggilan VARCHAR(30) NOT NULL,
    tanggal_lahir DATE NULL,                                -- [DEV] NULL setelah anonimisasi
    pin_hash VARCHAR(128) NULL,                             -- [DEV] PBKDF2, NULL setelah anonimisasi
    pin_salt VARCHAR(64) NULL,                              -- [DEV]
    id_rombel UUID NOT NULL REFERENCES rombel(id_rombel) ON DELETE RESTRICT,
    id_wali UUID NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT,   -- [DEV] NULL setelah anonimisasi
    id_level_aktif VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),
    status_belajar VARCHAR(25) NOT NULL DEFAULT 'BELUM_ASESMEN_AWAL'
        CHECK (status_belajar IN ('BELUM_ASESMEN_AWAL','BERLATIH','SIAP_ASESMEN_ULANG','REMEDIAL_BAB','LULUS_FASE')),
    persentase_progres NUMERIC(5,2) NOT NULL DEFAULT 0.00 CHECK (persentase_progres BETWEEN 0 AND 100), -- cache, dihitung dari status_bab_siswa
    jumlah_gagal_asesmen_beruntun SMALLINT NOT NULL DEFAULT 0 CHECK (jumlah_gagal_asesmen_beruntun >= 0),
    perlu_pendampingan_khusus BOOLEAN NOT NULL DEFAULT FALSE,
    status_keanggotaan VARCHAR(10) NOT NULL DEFAULT 'AKTIF'
        CHECK (status_keanggotaan IN ('AKTIF','LULUS','PINDAH')),                -- [DEV] ganti status_aktif
    dianonimkan_pada TIMESTAMPTZ NULL,                                           -- [DEV]
    CONSTRAINT chk_asesmen_awal_level CHECK (
        (status_belajar = 'BELUM_ASESMEN_AWAL' AND id_level_aktif IS NULL) OR
        (status_belajar <> 'BELUM_ASESMEN_AWAL' AND id_level_aktif IS NOT NULL)),
    CONSTRAINT chk_anonim CHECK (dianonimkan_pada IS NULL OR status_keanggotaan <> 'AKTIF')
);
-- [DEV] kolom disahkan_oleh_id_guru dihapus: guru pengesah sudah tercatat di riwayat_asesmen.

CREATE TABLE persetujuan_wali (
    id_persetujuan UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL UNIQUE REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    -- [DEV] id_wali dihapus (duplikat siswa.id_wali)
    status_persetujuan VARCHAR(20) NOT NULL DEFAULT 'MENUNGGU'
        CHECK (status_persetujuan IN ('MENUNGGU','DISETUJUI','DICABUT')),
    izin_berbagi_tbm BOOLEAN NOT NULL DEFAULT FALSE,
    metode_persetujuan VARCHAR(25) NULL
        CHECK (metode_persetujuan IN ('CONSENT_DIGITAL_WALI','UNGGAHAN_FORM_FISIK')),  -- [DEV] NULL selama MENUNGGU
    path_bukti_form VARCHAR(255) NULL,                                              -- [DEV] kunci storage, bukan URL publik
    waktu_persetujuan TIMESTAMPTZ NULL,
    waktu_izin_tbm_dicabut TIMESTAMPTZ NULL                                         -- [DEV] aturan revokasi offline
);

CREATE TABLE materi_bab (
    id_bab UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_level VARCHAR(15) NOT NULL REFERENCES level_pembelajaran(id_level) ON DELETE RESTRICT,
    kategori_kompetensi VARCHAR(15) NOT NULL CHECK (kategori_kompetensi IN ('LITERASI','NUMERASI')),
    nomor_urut_bab SMALLINT NOT NULL CHECK (nomor_urut_bab >= 1),
    judul_bab VARCHAR(120) NOT NULL,
    teks_bacaan TEXT NULL,
    ambang_lulus_bab NUMERIC(5,2) NOT NULL DEFAULT 80.00 CHECK (ambang_lulus_bab BETWEEN 0 AND 100),
    ukuran_paket_kb INTEGER NOT NULL CHECK (ukuran_paket_kb > 0 AND ukuran_paket_kb <= 1536),  -- dihitung server
    UNIQUE (id_level, kategori_kompetensi, nomor_urut_bab)
);

CREATE TABLE soal (
    id_soal UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_bab UUID NULL REFERENCES materi_bab(id_bab) ON DELETE CASCADE,          -- [DEV] NULL untuk ASESMEN_AWAL
    -- [DEV] id_level dihapus (duplikat materi_bab.id_level)
    peruntukan_soal VARCHAR(20) NOT NULL CHECK (peruntukan_soal IN ('ASESMEN_AWAL','LATIHAN_BAB','ASESMEN_ULANG')),
    jenis_kompetensi_soal VARCHAR(25) NOT NULL
        CHECK (jenis_kompetensi_soal IN ('DEKODE_KATA','PEMAHAMAN_ISI','HITUNG_DASAR','CERITA_KONTEKSTUAL')),
    pertanyaan_teks TEXT NOT NULL,
    teks_audio_prompt TEXT NULL,                                                  -- [DEV] sumber pembuatan file audio
    url_audio_prompt VARCHAR(255) NULL,                                           -- file Opus/MP3 <= 50 KB; wajib untuk Level 1. [DEV] kunci storage private, bukan URL publik
    url_ilustrasi VARCHAR(255) NULL,
    opsi_a VARCHAR(150) NOT NULL,
    opsi_b VARCHAR(150) NOT NULL,
    opsi_c VARCHAR(150) NOT NULL,
    kunci_jawaban CHAR(1) NOT NULL CHECK (kunci_jawaban IN ('A','B','C')),
    CONSTRAINT chk_bab_peruntukan CHECK ((peruntukan_soal = 'ASESMEN_AWAL') = (id_bab IS NULL))
);
-- Kewajiban file audio untuk soal Level 1 divalidasi di endpoint materiPaket (level tidak lagi tersimpan di tabel soal).

CREATE TABLE riwayat_latihan (                                                    -- append-only
    id_riwayat_latihan UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_percobaan_lokal UUID NOT NULL UNIQUE,
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_bab UUID NOT NULL REFERENCES materi_bab(id_bab) ON DELETE RESTRICT,
    id_pendamping UUID NULL REFERENCES pengguna(id_pengguna) ON DELETE SET NULL,
    id_perangkat VARCHAR(64) NOT NULL,                                            -- [DEV] "terakhir sinkron per perangkat"
    skor_latihan NUMERIC(5,2) NOT NULL CHECK (skor_latihan BETWEEN 0 AND 100),
    is_tuntas BOOLEAN NOT NULL,
    waktu_kerja_asli TIMESTAMPTZ NOT NULL,
    waktu_sinkron_server TIMESTAMPTZ NOT NULL DEFAULT NOW()
    -- [DEV] wajib_ulang_remedial & status_sinkron dihapus
);

CREATE TABLE status_bab_siswa (                                                   -- [DEV] tabel baru (ADR-0002)
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_bab UUID NOT NULL REFERENCES materi_bab(id_bab) ON DELETE RESTRICT,
    skor_bab NUMERIC(5,2) NULL CHECK (skor_bab BETWEEN 0 AND 100),                -- high-water mark latihan
    skor_asesmen_terakhir NUMERIC(5,2) NULL,
    is_tuntas BOOLEAN NOT NULL DEFAULT FALSE,
    sumber_tuntas VARCHAR(10) NULL CHECK (sumber_tuntas IN ('LATIHAN','ASESMEN')),
    wajib_ulang_remedial BOOLEAN NOT NULL DEFAULT FALSE,
    waktu_remedial_ditetapkan TIMESTAMPTZ NULL,
    diperbarui_pada TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (id_siswa, id_bab),
    CONSTRAINT chk_remedial CHECK (NOT (wajib_ulang_remedial AND is_tuntas)),
    CONSTRAINT chk_remedial_waktu CHECK (wajib_ulang_remedial = (waktu_remedial_ditetapkan IS NOT NULL))
);

CREATE TABLE sesi_asesmen_ulang (                                                 -- [DEV] tabel baru (ADR-0005)
    id_sesi UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    id_rombel UUID NOT NULL REFERENCES rombel(id_rombel),
    id_level_diuji VARCHAR(15) NOT NULL REFERENCES level_pembelajaran(id_level),
    id_guru_pembuat UUID NOT NULL REFERENCES pengguna(id_pengguna),
    token CHAR(4) NOT NULL CHECK (token ~ '^[0-9]{4}$'),
    kedaluwarsa_pada TIMESTAMPTZ NOT NULL,
    status_sesi VARCHAR(15) NOT NULL DEFAULT 'MENUNGGU'
        CHECK (status_sesi IN ('MENUNGGU','DIKERJAKAN','DIKIRIM','DISAHKAN','KEDALUWARSA')),
    id_perangkat_pengguna UUID NULL REFERENCES pengguna(id_pengguna),
    jawaban JSONB NULL,                                                           -- [{id_soal, jawaban}]
    waktu_mulai TIMESTAMPTZ NULL,
    waktu_dikirim TIMESTAMPTZ NULL
);
CREATE UNIQUE INDEX uq_token_aktif ON sesi_asesmen_ulang (id_rombel, token)
    WHERE status_sesi IN ('MENUNGGU','DIKERJAKAN');

CREATE TABLE riwayat_asesmen (
    id_asesmen UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    jenis_asesmen VARCHAR(20) NOT NULL CHECK (jenis_asesmen IN ('ASESMEN_AWAL','ASESMEN_ULANG')),
    id_sesi UUID NULL REFERENCES sesi_asesmen_ulang(id_sesi),                     -- [DEV] wajib untuk ASESMEN_ULANG
    id_level_diuji VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),      -- [DEV] NULL untuk ASESMEN_AWAL
    id_level_rekomendasi VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),-- [DEV] ASESMEN_AWAL
    id_level_hasil VARCHAR(15) NULL REFERENCES level_pembelajaran(id_level),      -- [DEV] NULL bila LULUS_FASE
    id_guru_penguji UUID NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT,
    skor_observasi_lisan JSONB NULL,
    skor_diagnostik NUMERIC(5,2) NULL,                                             -- [DEV] ASESMEN_AWAL
    rincian_skor_per_bab JSONB NULL,                                              -- [DEV] NULL untuk ASESMEN_AWAL
    nilai_total NUMERIC(5,2) NOT NULL CHECK (nilai_total BETWEEN 0 AND 100),
    keputusan_asesmen VARCHAR(30) NOT NULL
        CHECK (keputusan_asesmen IN ('PENETAPAN_LEVEL_AWAL','NAIK_LEVEL','LULUS_FASE','TETAP_PADA_LEVEL_REMEDIAL')),
    catatan_pedagogis_guru TEXT NULL,
    waktu_mulai TIMESTAMPTZ NOT NULL,                                             -- [DEV] MD-01
    waktu_pengesahan TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT chk_jenis CHECK (
        (jenis_asesmen = 'ASESMEN_AWAL'  AND id_sesi IS NULL AND id_level_diuji IS NULL AND id_level_rekomendasi IS NOT NULL
            AND id_level_hasil IS NOT NULL) OR
        (jenis_asesmen = 'ASESMEN_ULANG' AND id_sesi IS NOT NULL AND id_level_diuji IS NOT NULL AND rincian_skor_per_bab IS NOT NULL)),
    CONSTRAINT chk_override_bercatatan CHECK (
        jenis_asesmen <> 'ASESMEN_AWAL' OR id_level_hasil IS NOT DISTINCT FROM id_level_rekomendasi OR catatan_pedagogis_guru IS NOT NULL)
);

CREATE TABLE jejak_perubahan (                                                    -- [DEV] tabel baru (ADR-0011), hanya INSERT
    id_jejak UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    id_siswa UUID NOT NULL REFERENCES siswa(id_siswa) ON DELETE CASCADE,
    jenis_perubahan VARCHAR(12) NOT NULL
        CHECK (jenis_perubahan IN ('AKTIF','LULUS','PINDAH','ANONIMISASI')),
    id_pengguna_pelaku UUID NOT NULL REFERENCES pengguna(id_pengguna) ON DELETE RESTRICT,
    waktu TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
-- Peran pelaku (ANONIMISASI → KEPALA_SEKOLAH, jenis lain → GURU_KELAS) divalidasi di packages/domain, bukan CHECK SQL.
```

## 8. Kontrak API (endpoint Serverpod, ringkas)

API berbentuk **endpoint Serverpod** (RPC), dipanggil lewat `jeniuzkids_client` hasil generate ([ADR-0008](adr/0008-flutter-serverpod-semua-dart.md)). Setiap baris di bawah adalah `endpoint.method`. Peran diperiksa lewat `Scope` endpoint, ditambah pemeriksaan kepemilikan dan consent di dalam method.

**Galat.** Semua galat bisnis dilempar sebagai exception terserialisasi `GalatJeniuzKids { kode, kategori, pesan }`. `kategori` memakai angka yang sama dengan PRD: `403` (tidak berhak), `422` (aturan bisnis/prasyarat), `429` (terlalu banyak percobaan). Jadi setiap "→ 403/422/429" di PRD ini berarti exception dengan kategori itu. Kode `ERR_*` (mis. `ERR_UNAUTHORIZED_ROLE`, `ERR_PREREQUISITE_NOT_MET`, `ERR_CLINICAL_TERM_FORBIDDEN`, `ERR_OBSERVASI_WAJIB`, `ERR_CATATAN_PEDAGOGIS_WAJIB`, `ERR_TIDAK_BERHAK`) tetap dipakai. Kategori `429` memakai `ERR_TERLALU_BANYAK_PERCOBAAN`. Login gagal (username/no. HP atau kata sandi salah, atau akun nonaktif) memakai `ERR_LOGIN_GAGAL` (403) tanpa membedakan penyebabnya. Penolakan data pendaftaran memakai `ERR_USERNAME_TERPAKAI` dan `ERR_NISN_GANDA` (422); konfirmasi nama yang salah saat anonimisasi `ERR_KONFIRMASI_NAMA_TIDAK_COCOK` (422); isian lain yang kosong, terlalu panjang, atau salah bentuk `ERR_MASUKAN_TIDAK_SAH` (422); endpoint Mode Demo saat `DEMO_MODE` mati `ERR_MODE_DEMO_MATI` (403). Daftar kode dan kategorinya ada di `KodeGalat` (`packages/domain`).

Contoh di §8.1–§8.2 memakai nama field PRD (snake_case). Di model Serverpod nama yang sama ditulis camelCase (mis. `idPercobaanLokal`).

| Endpoint.method | Dipakai di | Peran | Inti |
| :--- | :--- | :--- | :--- |
| `akun.login(username, kataSandi)` | kedua app | semua akun | IdP custom → token JWT + peran; 5 gagal/15 menit → 429 (§5.14) |
| `rombelPdp.buatRombel`, `rombelPdp.daftarkanSiswa`, `rombelPdp.ubahStatusKeanggotaan` | Sekolah | guru | Kuota 28 → 422 (termasuk kembali ke `AKTIF`); status keanggotaan → 422 bila sudah dianonimkan; catat Jejak Perubahan |
| `rombelPdp.daftarRombel()` | Sekolah | guru | Rombel yang diampunya beserta jumlah siswa aktif |
| `rombelPdp.daftarSiswa(idRombel)` | Sekolah | guru | Semua siswa rombel itu (termasuk lulus/pindah) tanpa data PIN; memuat id, status, dan waktu kedaluwarsa sesi asesmen ulang terakhir, tanpa token; nomor bab level aktif yang sedang Remedial Bab; dan "terakhir sinkron" per perangkat (MAX `waktu_sinkron_server` per `id_perangkat` dari `riwayat_latihan`, terbaru dulu) |
| `rombelPdp.buatPerangkatKelas(idRombel, username, kataSandi)` | Sekolah | guru | Buat akun perangkat kelas |
| `rombelPdp.simpanPersetujuanWali(idSiswa, status, izinBerbagiTbm)` | JeniuzKids | wali | Persetujuan & izin TBM anaknya sendiri (anak lain → 403). `status` `DISETUJUI` atau `DICABUT`; `MENUNGGU`, atau izin TBM tanpa `DISETUJUI` → 422. Status yang berubah mencatat `waktu_persetujuan`; setiap kali siswa berhenti menjadi Siswa Binaan, `waktu_izin_tbm_dicabut` diisi |
| `rombelPdp.unggahFormFisik(idSiswa)` | Sekolah | guru | Unggahan file Serverpod, JPG/PNG/PDF ≤ 2 MB |
| `rombelPdp.siswaBinaanTbm()` | JeniuzKids | TBM | Siswa Binaan `AKTIF` dengan atribut minimal (§5.9); bab belum tuntas berisi id, kompetensi, nomor, judul, dan penanda Wajib Ulang |
| `rombelPdp.anonimkanSiswa(idSiswa, konfirmasiNama)` | Sekolah | kepsek | Tidak bisa dibatalkan; urutan galat: bukan kepsek 403, sudah dianonimkan 422, masih `AKTIF` 422, nama tidak cocok 422 (huruf besar dan spasi berlebih diabaikan); catat Jejak Perubahan `ANONIMISASI`; mengembalikan pseudonim |
| `materiPaket.daftarBab()`, `materiPaket.detailBab(idBab)` | Sekolah | guru | Daftar semua bab; satu bab dengan semua soal dan kuncinya |
| `materiPaket.simpanBab(bab, soal)` | Sekolah | guru | Membuat atau mengganti satu bab bersama semua soalnya dalam satu transaksi; validasi §5.13; ukuran paket dihitung server |
| `materiPaket.simpanSoal(soal)` | Sekolah | guru | Mengubah satu soal yang sudah ada, lalu memvalidasi ulang seluruh bab dan menghitung ulang ukuran paket |
| `materiPaket.unggahBerkasSoal(jenis, isi)`, `materiPaket.berkasSoal(kunci)` | Sekolah | guru | Unggah satu audio (MP3/Opus ≤ 50 KB) atau gambar (WebP ≤ 30 KB) → kunci storage untuk dipasang di soal; baca lagi isinya |
| `materiPaket.profilAnakPerangkat()` | JeniuzKids | wali, TBM | Profil siswa `AKTIF` yang berhak di HP ini (termasuk `pin_hash`, `pin_salt`, status persetujuan, progres, status bab level aktif, dan perkiraan ukuran paket) |
| `materiPaket.paketOffline(idLevel, idSiswa)` | JeniuzKids | wali, TBM | Bab dan soal latihan (dengan kunci, tanpa soal asesmen ulang) serta nama berkasnya; 422 bila belum asesmen awal; 403 bila level di atas level aktif |
| `materiPaket.audioSoal(idSiswa, idSoal)`, `materiPaket.ilustrasiSoal(idSiswa, idSoal)` | JeniuzKids | wali, TBM | Isi satu berkas paket. Syaratnya sama dengan `paketOffline`; soal selain soal latihan → 403 |
| `sinkronisasi.kirimLatihanBatch(batch)` | JeniuzKids | wali, TBM | Lihat §8.1 |
| `asesmen.soalDiagnostik()`, `asesmen.audioDiagnostik(idSoal)` | Sekolah | guru | Semua soal `ASESMEN_AWAL` beserta kuncinya (rekomendasi tampil langsung di layar); rekaman suara satu soal diagnostik |
| `asesmen.sahkanAsesmenAwal(idSiswa, …)` | Sekolah | guru pengampu | Observasi (3 indikator §8.2), jawaban diagnostik (tanpa jawaban = salah), level dipilih, catatan, waktu_mulai; 422 bila siswa tidak `AKTIF` atau tidak `BELUM_ASESMEN_AWAL`. Menulis `riwayat_asesmen` `PENETAPAN_LEVEL_AWAL`, `status_bab_siswa` semua bab level itu, lalu `BERLATIH` |
| `asesmen.buatToken(idSiswa)` | Sekolah | guru | → `{id_sesi, token, kedaluwarsa_pada}`; 422 bila tidak `SIAP_ASESMEN_ULANG` |
| `asesmen.masukSesi(token)` | JeniuzKids (Perangkat Kelas) | perangkat kelas | → `{id_sesi, nama_panggilan, soal[]}` tanpa kunci jawaban |
| `asesmen.audioSoal(idSesi, idSoal)` | JeniuzKids (Perangkat Kelas) | perangkat kelas | Berkas audio satu soal; 403 bila bukan soal sesi itu, soal tanpa audio, atau sesi dibuka perangkat lain; 422 bila sesi tidak `DIKERJAKAN` |
| `asesmen.kirimJawaban(idSesi, jawaban)` | JeniuzKids (Perangkat Kelas) | perangkat kelas | Status → `DIKIRIM`; kiriman ulang dengan jawaban yang sama diterima tanpa mengubah sesi |
| `asesmen.tinjauanSesi(idSesi)` | Sekolah | guru | Rincian skor per bab sementara |
| `asesmen.sahkanAsesmenUlang(idSesi, …)` | Sekolah | guru | Lihat §8.2 |
| `pelaporan.raporSiswa(idSiswa)` | kedua app | guru, wali, TBM (terbatas) | `RaporSiswa`: level aktif, status belajar, progres, bab level aktif (Skor Bab, tuntas, Wajib Ulang), dan riwayat asesmen terbaru dulu (jenis, keputusan, level, Nilai Total, catatan; catatan kosong tidak dikirim). Guru: siswa rombelnya; wali: anaknya, apa pun status keanggotaannya; TBM: Siswa Binaan `AKTIF` dengan `terbatas = true`, hanya bab belum tuntas tanpa Skor Bab dan tanpa riwayat (§5.9). Wali anak lain, siswa lain, atau id tak dikenal → 403 `ERR_TIDAK_BERHAK`; kepsek dan perangkat kelas → 403 `ERR_UNAUTHORIZED_ROLE`. Tanpa peringkat |
| `pelaporan.dasborSekolah()` | Sekolah | kepsek | `DasborSekolah`: per rombel kuota, persetujuan wali, dan sebaran level siswa aktif; Metrik Dampak MVP (MD-02: percobaan diterima, jumlah HP, sinkron terakhir; MD-04: siswa Siap Asesmen Ulang); siswa Lulus/Pindah dengan Jejak Perubahan terakhir. Tanpa skor atau urutan per siswa |
| `demo.resetDataDemo()` | kedua app | semua (hanya bila `DEMO_MODE`) | Pulihkan seed |

### 8.1 `sinkronisasi.kirimLatihanBatch`
```json
// request
{ "id_perangkat": "android-family-device-01",
  "antrean_percobaan": [
    { "id_percobaan_lokal": "7c9e6679-7425-40de-944b-e07fc1f90ae7",
      "id_siswa": "a1111111-2222-3333-4444-555555555555",
      "id_bab": "b1000000-0000-0000-0000-000000000009",
      "skor_latihan": 90.0,
      "waktu_kerja_asli": "2026-10-20T19:45:00+07:00" } ] }
// 200
{ "ack_ids": ["7c9e6679-7425-40de-944b-e07fc1f90ae7"],
  "ditolak": [],                                   // [{id_percobaan_lokal, kode: "ERR_TIDAK_BERHAK"}]
  "ringkasan_siswa": [
    { "id_siswa": "a1111111-2222-3333-4444-555555555555",
      "id_level_aktif": "LEVEL_1",
      "persentase_progres": 90.0, "status_belajar": "SIAP_ASESMEN_ULANG",
      "status_bab": [ { "id_bab": "b1000000-0000-0000-0000-000000000009", "skor_bab": 90.0, "skor_asesmen_terakhir": null,
                        "is_tuntas": true, "sumber_tuntas": "LATIHAN",
                        "wajib_ulang_remedial": false, "waktu_remedial_ditetapkan": null } ] } ],
  "profil_dicabut": [] }                           // [id_siswa]
```
`ringkasan_siswa` dan `profil_dicabut` hanya menyangkut siswa di batch itu, dan setiap siswa muncul di tepat satu dari keduanya: siswa yang profilnya dicabut tidak punya ringkasan, agar datanya tidak terkirim ke pendamping yang tidak lagi berhak. `id_perangkat` kosong atau lebih dari 64 karakter → 422 `ERR_MASUKAN_TIDAK_SAH` untuk seluruh batch.

Setiap isi `status_bab` memakai satu bentuk (`StatusBabProfil`) dan hanya memuat bab di level aktif siswa, sama dengan status bab di `materiPaket.profilAnakPerangkat()`. Bentuk ini memuat semua field `StatusBab` di `packages/domain`, sehingga HP menghitung progres perkiraan dengan fungsi yang sama seperti server. Bab level aktif yang tidak ada di daftar berarti belum pernah dilatih maupun diases.

### 8.2 `asesmen.sahkanAsesmenUlang`
```json
// request (Level 1)
{ "skor_observasi_lisan": { "ketepatan_bunyi_huruf_suku_kata": 85, "kelancaran_dekode_kata": 80, "pemahaman_makna_lisan": 85 },
  "catatan_pedagogis_guru": "Budi lancar membaca kalimat pendek; Bab 2 perlu latihan suku kata tertutup." }
// 200 (ilustrasi level 2 bab)
{ "nilai_total": 76.83,
  "keputusan_asesmen": "TETAP_PADA_LEVEL_REMEDIAL",
  "id_level_aktif_baru": "LEVEL_1",
  "status_belajar_baru": "REMEDIAL_BAB",
  "rincian_skor_per_bab": { "b1000000-0000-0000-0000-000000000001": 90.0, "b1000000-0000-0000-0000-000000000002": 55.0 },
  "daftar_bab_remedial": ["b1000000-0000-0000-0000-000000000002"],
  "perlu_pendampingan_khusus": false }
```
Galat (`GalatJeniuzKids`): 403 `ERR_UNAUTHORIZED_ROLE`; 422 `ERR_PREREQUISITE_NOT_MET` (sesi belum `DIKIRIM` atau sudah `DISAHKAN`, siswa tidak `AKTIF`, atau siswa tidak `SIAP_ASESMEN_ULANG`); 422 `ERR_CLINICAL_TERM_FORBIDDEN`; 422 `ERR_OBSERVASI_WAJIB` (Level 1 tanpa observasi).

## 9. Layar

Bahasa Indonesia ramah desa. Layar anak memakai target sentuh ≥ 64 dp, font bulat 20–24 px, dan tanpa animasi berkedip.

Layar 0–2 dan 6 ada di **JeniuzKids** (aplikasi Android). Layar 3–5 ada di **JeniuzKids Sekolah** (website responsif, bisa dibuka di peramban HP guru).

Semua warna, ukuran, ikon, dan avatar berasal dari design system JeniuzKids (`packages/tampilan`, [ADR-0007](adr/0007-design-system-dan-packages-tampilan.md), [ADR-0008](adr/0008-flutter-serverpod-semua-dart.md)). Layar anak memakai register Anak, layar lain memakai register Pendamping. Setiap status tampil sebagai warna + ikon + label. Merah hanya untuk galat sistem dan tombol Anonimkan. UI tidak memakai emoji. Ikon berasal dari Phosphor.

- **Layar 0: Login & Ganti Profil Anak** (JeniuzKids; JeniuzKids Sekolah punya layar login yang sama tanpa Ganti Profil Anak).
  - Login dewasa (username/no. HP + kata sandi).
  - Bottom sheet "Ganti Profil Anak" yang bisa dibuka 100% offline. Isinya kartu avatar besar (avatar hewan desa + inisial, tidak pernah foto; mis. *Budi — Kelas I-A — Level 1*) dan numpad PIN besar dengan jeda setelah 5 kali salah.
- **Layar 1: Latihan Anak** (JeniuzKids).
  - Sapaan "Halo, Budi!", lencana level/jenjang, indikator Online/Offline, tombol Ganti Teman.
  - Bar progres, mis. "8 dari 10 bab tuntas — 1 bab lagi menuju Siap Asesmen Ulang".
  - Peta bab bebas urutan:
    - Hijau + ikon centang = Tuntas (skor terbaik)
    - Amber + ikon putar-ulang statis = Wajib Ulang
    - Nila + ikon putar = Siap Dikerjakan
    - Bab yang disarankan disorot dengan bingkai biru aksi dan tombol "Mulai"
  - Area soal: tombol audio "Dengarkan" besar (memutar file audio dari paket, offline), teks bacaan, tiga kartu jawaban A/B/C.
  - Setelah selesai: bintang, skor, dan percobaan masuk antrean.
- **Layar 2: Dasbor Wali & Relawan TBM** (JeniuzKids).
  - Banner antrean tertunda dengan tombol "Sinkronkan Sekarang".
  - Pemilih anak/binaan.
  - Panel persetujuan (khusus wali): checkbox persetujuan dan toggle izin TBM.
  - Kartu paket offline (ukuran & status unduh).
  - Daftar bab (kompetensi, skor bab, tertunda/diterima, lencana Wajib Ulang, tombol "Dampingi Latihan").
  - Tab rapor (khusus wali, tanpa peringkat).
  - Pemberitahuan netral bila profil dicabut.
- **Layar 3: Dasbor Guru** (JeniuzKids Sekolah).
  - Header rombel "26 / 28 siswa aktif", tombol Daftarkan Siswa, Kelola Bab & Soal, dan Perangkat Kelas.
  - Tab filter: Semua | Belum Asesmen Awal | Level 1 | Level 2 | Level 3.
  - Lencana per siswa:
    - Uji Asesmen Awal
    - Siap Asesmen Ulang (ikon lonceng) → tombol Buat Token
    - Remedial Bab (nomor bab)
    - Perlu Pendampingan Khusus Guru & Orang Tua
  - Kolom "terakhir sinkron" per perangkat pendamping.
- **Layar 4: Panel Asesmen** (JeniuzKids Sekolah, dirancang agar nyaman dibuka di HP guru).
  - Asesmen awal: 3 slider observasi lisan, soal diagnostik, rekomendasi level, dan pilihan level (wajib catatan bila berbeda).
  - Asesmen ulang: token besar beserta hitung mundur 60 menit dan status sesi (Menunggu → Dikerjakan → Dikirim), observasi lisan (Level 1), rincian skor per bab, nilai total.
  - Catatan pedagogis dengan validator anti-klinis langsung.
  - Tombol pengesahan sesuai hasil.
- **Layar 5: Dasbor Kepala Sekolah** (JeniuzKids Sekolah).
  - Kepatuhan kuota, persentase persetujuan wali, kenaikan level bulanan, dan sebaran level per rombel.
  - Panel Metrik Dampak (MD-01..05).
  - Panel siswa lulus/pindah dengan tombol Anonimkan (konfirmasi ketik nama). Setiap siswa menampilkan satu baris dari Jejak Perubahan terakhir, mis. "Ditandai Pindah oleh Ibu Siti Aminah, 3 Des 2026".
- **Layar 6: Perangkat Kelas** (JeniuzKids, akun `PERANGKAT_KELAS` hanya bisa membuka layar ini).
  - Numpad token → "Halo, Budi! Siap mulai?" → soal satu per satu dengan audio → "Jawaban terkirim, kembalikan ke Bu Guru".
  - Tidak ada daftar siswa atau skor.

## 10. Seed Demo (SD Negeri Jlarem 1)

Konten bab dan soal adalah **DRAF buatan AI**. Setiap item ditandai `draf: true` sampai direview Nadine (literasi) dan In Sola (numerasi). Audio berupa file yang dibuat dari TTS saat seed, dan ikut ditandai `draf: true`.

| Akun | Peran | Username / sandi demo |
| :--- | :--- | :--- |
| Ibu Siti Aminah, S.Pd. | Guru Kelas | `guru_jlarem1` / `Guru123!` |
| Pak Slamet Raharjo | Wali (Budi & Siti) | `wali_slamet` / `Wali123!` |
| Kak Dimas Pratama | Relawan TBM | `relawan_tbm` / `Tbm1234!` |
| Bapak H. Bambang Sutrisno, M.Pd. | Kepala Sekolah | `kepsek_jlarem1` / `Kepsek123!` |
| Tablet Kelas III-A | Perangkat Kelas | `perangkat_3a` / `Kelas3A!` |

- **Rombel:** Kelas I-A (27 siswa aktif), Kelas III-A (26 siswa aktif, lintas Level 1–3). Masing-masing dengan 1 siswa contoh berstatus `LULUS` di Kelas III-A untuk demo anonimisasi. Siswa contoh itu punya satu Jejak Perubahan `LULUS` oleh Ibu Siti Aminah.
- **Level:** 3 level × 10 bab (5 Literasi + 5 Numerasi). Setiap bab punya 10 soal latihan + 3 soal asesmen ulang. Ditambah 15 soal diagnostik asesmen awal.
- **Siswa demo:**
  - **Andi** (PIN 1111, I-A): `BELUM_ASESMEN_AWAL`.
  - **Budi** (PIN 1234, I-A, anak Pak Slamet): Level 1, 8/10 bab tuntas (80%). Di HP demo ada 1 percobaan Bab 9 skor 90 yang masih tertunda. Setelah sinkron → 90% → `SIAP_ASESMEN_ULANG`. Persetujuan disetujui, izin TBM aktif.
  - **Siti** (PIN 5678, III-A, anak Pak Slamet): Level 2 (bukti rombel ≠ level), dipakai untuk demo ganti profil. Persetujuan disetujui, izin TBM **mati**, sehingga tidak muncul di akun Kak Dimas.
  - **Citra** (PIN 9999, III-A): Level 1, `REMEDIAL_BAB` pada Bab 4 dan Bab 10 (skor asesmen ulang ketiga < 80). 8 bab lain tuntas (progres 80%). Gagal beruntun 3 → Perlu Pendampingan Khusus. Siswa binaan TBM. *(Satu bab remedial saja tidak mungkin berprogres 80%: setelah asesmen ulang gagal, setiap bab tuntas atau remedial, §5.7.)*
  - **Siswa lain** (fiktif): tanpa akun wali, persetujuan `MENUNGGU`, berstatus `BELUM_ASESMEN_AWAL` atau `BERLATIH` dengan progres 0. Siswa contoh `LULUS` (Rina) berstatus `LULUS_FASE` di Level 3.
- Seed belum memuat `riwayat_asesmen` maupun `sesi_asesmen_ulang`; gagal beruntun Citra hanya tercatat di kolom siswa.

## 11. Acceptance Test (`jeniuzkids_server/test/acceptance/*_test.dart`)

1. **REQ-F01/D-05:** daftar siswa tanpa email → `BELUM_ASESMEN_AWAL`; siswa aktif ke-29 → 422; siswa `LULUS` tidak dihitung kuota; mengembalikan siswa `PINDAH` ke `AKTIF` saat rombel berisi 28 siswa aktif → 422. Setiap perubahan status keanggotaan menambah satu Jejak Perubahan berisi guru dan waktunya.
2. **REQ-F02/D-02:** unduh paket saat `BELUM_ASESMEN_AWAL` → 422. Observasi 70/60/65 + diagnostik 50 → rekomendasi Level 2. Pengesahan → `BERLATIH`. Memilih Level 1 tanpa catatan → 422.
3. **REQ-F03/D-03:** bab literasi dengan < 40% `PEMAHAMAN_ISI` ditolak; soal L1 tanpa audio ditolak; paket > 1.536 KB ditolak; wali meminta paket di atas level aktif → 403.
4. **REQ-F04/N-01:** latihan offline menghasilkan UUID v4 + `waktu_kerja_asli` di antrean tertunda (test domain + test drift).
5. **REQ-F06:** kirim ulang UUID yang sama tidak menduplikasi. HP wali 80 + HP TBM 90 → skor bab 90 dan 2 baris riwayat. Item tak berhak ditolak per item tanpa menggagalkan batch.
6. **REQ-F05:** 8/10 → `BERLATIH` (80,00); bab ke-9 tersinkron → `SIAP_ASESMEN_ULANG` (90,00) dalam respons sinkron yang sama.
7. **REQ-F08 naik level:** nilai 85,00 → Level 1 → Level 2, progres 0, gagal beruntun 0. Lulus di Level 3 → `LULUS_FASE`.
8. **REQ-F08 remedial (fixture level 2 bab, Level 2):** Bab 1 = 90, Bab 2 = 55 → nilai total **72,50**. Hanya Bab 2 remedial, Bab 1 tuntas. Progres turun.
9. **REQ-F09/N-02/D-06:** TBM mendapat 0 siswa dengan izin TBM mati; wali meminta rapor anak lain → 403; perangkat kelas memanggil endpoint rapor/daftar siswa → 403.
10. **REQ-D07:** catatan berisi "Disleksia" → 422. Gagal ke-3 berturut → Perlu Pendampingan Khusus, tanpa label medis.
11. **Bab tuntas via asesmen (D26):** siswa 9/10 (Bab 10 belum pernah dilatih) gagal asesmen, tetapi skor Bab 10 = 85 → Bab 10 tuntas (sumber `ASESMEN`).
12. **Remedial vs latihan lama (D28):** percobaan Bab 4 skor 90 dengan `waktu_kerja_asli` sebelum remedial → riwayat tersimpan, remedial tetap. Percobaan sesudahnya → remedial hilang, status dihitung ulang.
13. **Revokasi TBM offline (D14):** izin dicabut pukul 10.00. Batch TBM dengan percobaan 09.30 dan 10.30 → 09.30 diterima, 10.30 ditolak, `profil_dicabut` berisi siswa itu.
14. **Token (REQ-F07):** token kedaluwarsa/terpakai → 422; token dari perangkat rombel lain → 403; respons `masuk` tidak memuat kunci jawaban.
15. **Anonimisasi (D15):** siswa `AKTIF` → 422. Siswa `LULUS` → identitas jadi pseudonim, PIN & persetujuan terhapus, riwayat skor tetap terhitung di agregat. Satu Jejak Perubahan `ANONIMISASI` berisi kepala sekolah dan waktunya tercatat; siswa itu tidak bisa lagi diubah status keanggotaannya (422).
16. **Domain murni (ADR-0001, ADR-0008):** fungsi progres, status, dan nilai total di `packages/domain` lulus test tabel (termasuk pembulatan 79,995 → 80,00 = lulus).

## 12. Deviasi dari G1

| # | Temuan di G1 | Keputusan v2 | Ref |
| :--- | :--- | :--- | :--- |
| 1 | Nilai 90 & 55: 72,00 (Test 8) vs 72,5 (API) | Rata-rata per bab → 72,50 | D5 |
| 2 | `riwayat_latihan` "append-only" tapi di-UPDATE; remedial hilang bila bab belum pernah dilatih | Tabel `status_bab_siswa` | D12, ADR-0002 |
| 3 | `status_sinkron` di tabel server | Dihapus; konsep klien saja | D12 |
| 4 | Server diminta tahu data belum sinkron di HP lain | Jadi peringatan, bukan gerbang | D8, ADR-0003 |
| 5 | "5 peran aktif" tapi siswa tak punya akun | Siswa = profil anak; + peran `PERANGKAT_KELAS` | D18 |
| 6 | PSPEC mencampur logika & query DB | Rule engine murni di `packages/domain` | D4, ADR-0001 |
| 7 | Stack klien ambigu (PWA vs Expo) | Semula PWA React + Vite + Dexie (G1 v2). Kini Flutter (JeniuzKids) + Flutter web (JeniuzKids Sekolah) + Serverpod, semuanya Dart; offline lewat drift | D3, ADR-0008 |
| 8 | Rumus asesmen awal tidak ada; soal diagnostik dipaksa terikat bab | 40/60, `id_bab` nullable, override bercatatan | D17 |
| 9 | Klaim 3NF dilanggar (`soal.id_level`, `persetujuan_wali.id_wali`) | Kolom duplikat dihapus | D29 |
| 10 | Alur token tidak jelas | Token per siswa di perangkat kelas, tabel `sesi_asesmen_ulang` | D7, ADR-0005 |
| 11 | Cakupan bab asesmen ulang tidak jelas | Semua bab di level aktif | D6 |
| 12 | bcrypt cost 12 untuk PIN vs ≤ 3 dtk | PBKDF2, PIN = pemisah profil | D13, ADR-0004 |
| 13 | Pencabutan TBM tidak menjangkau HP offline | Aturan waktu + `profil_dicabut` | D14 |
| 14 | Tidak ada status lulus/pindah | `status_keanggotaan` + anonimisasi | D15 |
| 15 | MD-01..05 tanpa sumber data | Diturunkan dari timestamp (+ `waktu_mulai`) | D16 |
| 16 | Satu level untuk dua kompetensi | Dipertahankan sebagai batasan sadar | D11, ADR-0006 |
| 17 | Penyimpanan form fisik tak ditentukan | Volume server, antarmuka storage | D22 |
| 18 | Konten tidak ada | Draf AI + review tim, audio TTS | D10 |
| 19 | Satu wali; `LULUS_FASE` & tahun ajaran tak dibahas | Satu wali dipertahankan; `LULUS_FASE` terminal; tahun ajaran di luar scope | D23, D29 |
| 20 | PRD bercampur prompt AI ("identik 100%") | Dipisah: PRD, `CONTEXT.md`, ADR, `CLAUDE.md` | D20 |
| 21 | Urutan bab & jumlah soal latihan tak ditentukan | Bebas urutan; 10 soal; ulang tanpa batas | D25, D27 |
| 22 | Bab yang dikuasai di asesmen tapi belum dilatih | Skor asesmen ≥ 80 menuntaskan bab | D26 |
| 23 | Lencana remedial "kuning berkedip" | Warna + ikon statis (aksesibilitas) | D29 |
| 24 | Warna & ikon UI tidak ditentukan; PRD v2 awal memakai oranye untuk Wajib Ulang dan emoji 🔊/🔔 | Design system dua register; Wajib Ulang/Remedial Bab amber; merah hanya untuk galat; ikon Phosphor tanpa emoji; avatar hewan desa, bukan foto | ADR-0007 |
| 25 | Ringkasan MoSCoW 12/7/3 | Dihitung ulang per kebutuhan: 13/6/3 (59,09%, tetap ≤ 60%) | G1 v2 REV-08 |
| 26 | Kuota rombel dirujuk ke Permendikbudristek 47/2023 Ps. 18 | Rujukan benar Ps. 8 ayat (2) huruf d; pengecualian ayat (4) dicatat di §13 | `sumber.md` S1 |
| 27 | Rujukan "PPA 2024 non-klinis" untuk REQ-D07 dan "Permendikbudristek 21/2022 Ps. 7" untuk high-water mark | Tidak ada di sumber; REQ-D07 bersandar pada Permendikbudristek 21/2022 Ps. 2 ayat (2) + etika proyek; high-water mark = keputusan rekayasa (ADR-0003) | `sumber.md` S6, S9, S21 |
| 28 | Kebijakan sandi & pembatasan login tidak ditentukan | Minimal 8 karakter; 5 gagal per 15 menit (§5.14) | G1 v2 Tabel 5.3 |
| 29 | G1 v2 memakai nama produk CeRiMut | Produk berganti nama menjadi **JeniuzKids**; CeRiMut tetap nama kelompok | ADR-0008 |
| 30 | G1 v2: satu aplikasi PWA untuk semua peran | Dua permukaan: JeniuzKids (Android, butuh offline) dan JeniuzKids Sekolah (web, guru & kepsek) | ADR-0008 |
| 31 | G1 v2: API REST Fastify (`/api/v1/...`), validasi skema JSON di Fastify | Endpoint Serverpod (RPC) dengan kode galat `ERR_*` yang sama; validasi di model Serverpod + `packages/domain` | ADR-0008 |
| 32 | G1 v2: audio soal dibacakan Web Speech TTS | File audio dibuat lebih dulu dan masuk paket bab | ADR-0008 |
| 33 | Palet hangat (krem/terakota) tidak serasi dengan logo dan maskot JeniuzKids | Palet sejuk turunan logo: aksi biru, Bab Tuntas hijau, Bab Siap nila; aturan semantik ADR-0007 tetap | ADR-0009 |
| 34 | Tidak ada catatan siapa/kapan untuk status keanggotaan dan anonimisasi | Tabel ke-12 `jejak_perubahan` (hanya INSERT); siswa boleh kembali ke `AKTIF` sebelum dianonimkan | K-2, ADR-0011 |
| 35 | PRD awal: demo G2 lewat satu instance HTTPS | Demo UAS di laptop kelompok dengan `docker compose`, jaringan lokal tanpa internet, HTTP polos dari APK | ADR-0012 |
| 36 | `url_audio_prompt` dianggap URL berkas audio | Kunci storage `private` server (`konten/audio/tts/<hash>.mp3`); audio sampai ke HP lewat Paket Offline (latihan) atau `asesmen.audioSoal` (Perangkat Kelas), bukan URL publik | Tiket 26, 41 |

## 13. Asumsi yang perlu dikonfirmasi dosen
1. **Dasar hukum consent:** pemrosesan data belajar oleh sekolah untuk tugas pembelajaran tidak menunggu persetujuan wali. Persetujuan (UU PDP Ps. 25) hanya menjadi gerbang untuk berbagi ke pihak di luar sekolah (Relawan TBM).
2. Pseudonimisasi plus penghapusan identitas dianggap memenuhi kewajiban UU PDP Ps. 43 untuk siswa lulus/pindah, sambil mempertahankan statistik.
3. Satu level gabungan Literasi+Numerasi diterima sebagai penyederhanaan prototipe.
4. Deviasi skema G1 (9 → 12 tabel) dapat diterima selama tercatat di §12.
5. Batas 28 siswa aktif per rombel diberlakukan kaku, walaupun Permendikbudristek 47/2023 Ps. 8 ayat (4) membolehkan pengecualian di wilayah dengan akses atau jumlah pendidik terbatas. Bila dosen menganggap pengecualian ini penting untuk konteks 3T, `kuota_maksimal` perlu dibuat bisa diatur di atas 28.
6. ~~Hosting demo belum diputuskan.~~ **Sudah diputuskan** ([ADR-0012](adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md)): demo UAS di laptop kelompok dengan `docker compose` di jaringan lokal tanpa internet, tanpa hosting publik.
7. **Gagal Level 1 tanpa bab remedial:** di Level 1, siswa bisa gagal asesmen ulang karena Observasi Lisan walaupun semua skor bab ≥ 80. Setelah §5.7 diterapkan, semua bab tuntas (sumber `ASESMEN`) dan tidak ada bab remedial. Status belajar lalu dihitung ulang dengan aturan §5.5, jadi siswa tetap `SIAP_ASESMEN_ULANG` (progres 100%), bukan `REMEDIAL_BAB`. Gagal beruntun tetap +1. Alasannya, `REMEDIAL_BAB` tanpa bab remedial tidak bisa ditinggalkan karena tidak ada penanda yang bisa dihapus lewat latihan. Guru bisa langsung membuat token asesmen ulang berikutnya.
