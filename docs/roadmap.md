# Roadmap JeniuzKids — dari repo kosong sampai UAS

Dokumen ini menyusun urutan kerja seluruh sistem JeniuzKids, dari kondisi repo hari ini (21 Nov 2026) sampai demo UAS. Aturan bisnis, skema, dan API tetap mengacu ke [`prd.md`](prd.md). Istilah mengikuti [`CONTEXT.md`](../CONTEXT.md). Roadmap ini hanya mengatur **urutan, dependensi, pembagian kerja, dan garis potong**.

## 1. Patokan waktu dari brief mata kuliah

Sumber: `Dokumen Proyek RPL/Instructions/Dokumen-Proyek-RPL.pdf`.

| Gate | Waktu | Isi yang dinilai |
| :--- | :--- | :--- |
| **G2** — Model Berorientasi Objek | akhir **P13** (tanggal pasti: cek Kulino) | UML struktural & behavioral + validasi konsistensi, maks. 20 halaman. State machine G2 wajib ditegakkan aplikasi. |
| **G3** — Rencana Uji & SQA | akhir **P15**, tenggat **3 Jan 2027** | Rencana & kasus uji, rencana SQA, inspeksi formal, traceability final. Kasus uji bertanda "lulus" harus benar-benar lulus di aplikasi. |
| **APP** — Aplikasi (bukti feasibility) | tenggat pengumpulan tidak tertulis di brief (cek Kulino, K-4); roadmap ini **mengasumsikan** bersama G3. Diuji saat **UAS (P16)** | Repo GitHub publik, README, `docs/`, `diagram/`, `.env.example`, riwayat commit per anggota, video ≤ 3 menit. |
| **UAS** | P16, setelah 5 Jan 2027 | Demo **lokal** di perangkat kelompok, harus jalan tanpa internet. Dosen memilih kasus uji G3 untuk dijalankan langsung. |

Temuan brief yang bertentangan dengan PRD dan ADR-0008 (perlu ADR baru + pembaruan PRD §1, §4, §13 #6, lihat K-1):

- Aplikasi dinilai saat **UAS**, bukan saat G2. G2 hanya dokumen model OO. Sebutan "demo G2" di PRD dan ADR-0008 sudah diganti menjadi "demo UAS" (ADR-0012).
- **Hosting publik tidak wajib.** Usulan: server dan JeniuzKids Sekolah jalan dengan `docker compose` di laptop kelompok, dan HP Android tersambung ke laptop lewat hotspot atau Wi-Fi lokal tanpa internet. ADR-0008 menyebut tautan HTTPS, jadi perubahan ini butuh ADR baru. Bila tanpa HTTPS, APK perlu mengizinkan cleartext HTTP ke alamat LAN (Android 9+ menolaknya secara default) atau memakai sertifikat lokal.
- Brief mewajibkan **jejak perubahan**: perubahan status penting harus tercatat (siapa, kapan). PRD §7 sudah mencatat asesmen (`riwayat_asesmen`), latihan (`riwayat_latihan`), `waktu_persetujuan`, `waktu_izin_tbm_dicabut`, dan `dianonimkan_pada`. Yang belum ada: **siapa** yang menjalankan anonimisasi, serta **siapa dan kapan** status keanggotaan diubah (Lulus/Pindah). Keputusan K-2: tabel ke-12 `jejak_perubahan` ([ADR-0011](adr/0011-jejak-perubahan-tabel-ke-12.md)).

Sisa waktu kira-kira 7 minggu, termasuk libur Natal dan Tahun Baru. Kalender kerja di bawah memakai minggu **M1–M7**:

| Minggu | Tanggal |
| :--- | :--- |
| M1 | 23–29 Nov |
| M2 | 30 Nov–6 Des |
| M3 | 7–13 Des |
| M4 | 14–20 Des (perkiraan P13 / G2) |
| M5 | 21–27 Des (libur Natal, kapasitas rendah) |
| M6 | 28 Des–3 Jan (tenggat G3 + APP) |
| M7 | 4–10 Jan (gladi + UAS) |

## 2. Titik awal

| Bagian | Kondisi sekarang |
| :--- | :--- |
| Dokumen | PRD v2, `CONTEXT.md`, ADR-0001..0009, G1 v2 selesai |
| `packages/tampilan` | Ada (token, tema, ikon, avatar, uji kontras). **Rusak:** `Nunito-VariableFont_wght.ttf` belum ada, jadi `flutter test` belum bisa jalan |
| Git | Repo **belum** diinisialisasi |
| Pub workspace | Belum ada `pubspec.yaml` root |
| `packages/domain` | Belum ada |
| `jeniuzkids_server`, `jeniuzkids_client` | Belum ada |
| `apps/mobile`, `apps/web` | Belum ada |
| Konten seed (bab, soal, audio) | Belum ada |
| Sumber diagram | Ada di `Dokumen Proyek RPL/sumber-g1/diagram/`, padahal brief meminta folder `diagram/` di root repo |

## 3. Peta dependensi

```
F0 Fondasi repo
 └─ F1 packages/domain ─────────────┬──────────────┐
     └─ F2 Server inti (model, auth, seed)          │
         └─ F3 Endpoint per kelompok                 │
             ├─ F4 JeniuzKids (apps/mobile) ◄────────┤ (domain dipakai offline)
             └─ F5 JeniuzKids Sekolah (apps/web) ◄───┘
F6 Konten seed (paralel sejak M1)  ──► dipakai F2 seed, F4 paket offline
F7 Integrasi, Mode Demo, gladi UAS ◄── F3 + F4 + F5 + F6
Jalur dokumen G2 / G3 (paralel)    ◄── model dari F1–F3, kasus uji dari AT PRD §11
```

Aturannya: **tidak ada layar yang ditulis sebelum fungsi domain yang dipakainya lulus test**. Server dan kedua app memanggil fungsi yang sama dari `packages/domain`.

## 4. Fase

### F0 — Fondasi repo (M1, 2–3 hari)

- `git init`, repo GitHub **publik**, `.gitignore` Dart/Flutter, branch `main` terlindungi, PR wajib satu reviewer.
- Pub workspace root: `jeniuzkids_server`, `jeniuzkids_client`, `apps/mobile`, `apps/web`, `packages/domain`, `packages/tampilan`.
- Perbaiki `packages/tampilan`: tambahkan TTF Nunito variable (SIL OFL), pastikan `flutter test` hijau.
- CI GitHub Actions: `dart analyze`, `dart test` (domain), `flutter test` (tampilan, app). Belum perlu build APK di CI.
- Sediakan sumber diagram di `diagram/` root repo, sesuai brief. Skrip `sumber-g1` (`gen-dfd.mjs`, `build.mjs`, `bangun.sh`, `periksa.mjs`) menulis ke `diagram/` relatif, jadi path skrip disesuaikan dalam perubahan yang sama. PDF tiap gate ditaruh di `docs/`.
- `Dokumen Proyek RPL/` diperiksa dulu sebelum push publik: tidak boleh ada data pribadi orang nyata atau catatan individu.
- `README.md` kerangka (deskripsi, stack, cara jalan dari nol, akun demo), `.env.example`, `docker-compose.yml` (Postgres 16 dulu).

**Selesai bila:** CI hijau di `main`, setiap anggota sudah punya commit pertama.

### F1 — `packages/domain` (M1–M2)

Fungsi murni Dart, waktu dioper sebagai argumen, diuji dengan test tabel. Urutan pengerjaan mengikuti seberapa banyak bagian lain bergantung padanya:

1. Pembulatan 2 desimal half-up (79,995 → 80,00).
2. Skor percobaan, Skor Bab (*high-water mark*), Bab Tuntas (latihan atau asesmen, bukan remedial).
3. Progres Level dan status belajar (§5.5) sebagai state machine murni. Transisi terlarang mengembalikan galat. Ini juga sumber state machine di G2.
4. Rekomendasi level dan skor asesmen awal (40/60), aturan override bercatatan.
5. Nilai Total asesmen ulang (Level 1 vs Level 2/3), keputusan lulus/gagal, daftar Remedial Bab, gagal beruntun, Perlu Pendampingan Khusus.
6. Penghapusan Remedial Bab berdasarkan `waktu_kerja_asli` sesudah penanda dipasang (ADR-0003).
7. Otorisasi item sinkronisasi (wali/TBM/waktu pencabutan izin TBM) sebagai keputusan murni.
8. Validasi: istilah klinis (§5.12), materi (40% `PEMAHAMAN_ISI`, audio Level 1, batas paket 1.536 KB), kuota rombel 28 siswa aktif, kata sandi ≥ 8 karakter.
9. Hash PIN Profil PBKDF2-SHA256 (dipakai server dan HP).

**Selesai bila:** AT-16 lulus dan semua contoh angka di PRD §5 (56 → Level 2, 72,50, 76,83, 80/90 progres) menjadi test.

### F2 — Server inti (M2)

- Proyek Serverpod `jeniuzkids_server` + `jeniuzkids_client`, masuk `docker compose`.
- Model `.spy.yaml` untuk 12 tabel PRD §7 (id `UuidValue`). CHECK, constraint lintas kolom, dan partial unique index `uq_token_aktif` ditulis tangan di `migration.sql`.
- `GalatJeniuzKids { kode, kategori, pesan }` dan pemetaan kode `ERR_*`.
- Auth: IdP custom username/no. HP + kata sandi bcrypt cost 12, JWT Serverpod, pembatasan 5 gagal per 15 menit (429), `Scope` per lima peran.
- Seed SD Negeri Jlarem 1 (PRD §10) yang bisa dipulihkan berulang. Brief meminta ≥ 20 baris pada entitas utama, dan seed PRD sudah memenuhi (53 siswa, 30 bab, 300+ soal). Nama dan data seed fiktif.
- Tabel `jejak_perubahan` (K-2, ADR-0011), hanya INSERT.

**Selesai bila:** kelima akun demo bisa login, seed bisa di-reset, constraint DB menolak data ilegal (uji langsung ke DB).

### F3 — Endpoint per kelompok (M2–M4)

Urutan mengikuti alur demo inti. Setiap endpoint selesai bila acceptance test PRD §11 yang terkait lulus.

| Urutan | Kelompok endpoint | Method | Acceptance test |
| :--- | :--- | :--- | :--- |
| 1 | `rombelPdp` (inti) | `buatRombel`, `daftarkanSiswa`, `ubahStatusKeanggotaan`, `buatPerangkatKelas` | AT-1 |
| 2 | `asesmen` (awal) | `sahkanAsesmenAwal` | AT-2, AT-10 (istilah klinis) |
| 3 | `materiPaket` | `simpanBab`, `simpanSoal`, `profilAnakPerangkat`, `paketOffline` | AT-3 |
| 4 | `sinkronisasi` | `kirimLatihanBatch` | AT-5, AT-6, AT-12, AT-13 |
| 5 | `asesmen` (ulang) | `buatToken`, `masukSesi`, `kirimJawaban`, `tinjauanSesi`, `sahkanAsesmenUlang` | AT-7, AT-8, AT-10, AT-11, AT-14 |
| 6 | `rombelPdp` (privasi) | `simpanPersetujuanWali`, `siswaBinaanTbm`, `unggahFormFisik`, `anonimkanSiswa` | AT-9, AT-15 |
| 7 | `pelaporan` | `raporSiswa`, `dasborSekolah` (+ Metrik Dampak) | AT-9 |
| 8 | `demo` | `resetDataDemo` (hanya bila `DEMO_MODE=true`) | — |

`sinkronisasi` paling berisiko, jadi dikerjakan sedini mungkin oleh pemegang domain.

### F4 — JeniuzKids, `apps/mobile` (M3–M5)

- Fondasi: Riverpod, `jeniuzkids_client`, drift `jeniuzkids_offline_db` (`profil_anak`, `paket_level`, `antrean_latihan`), tema dari `packages/tampilan`.
- **Layar 0:** login pendamping, Ganti Profil Anak offline dengan PIN (jeda 30 detik setelah 5 kali salah).
- Unduh Paket Offline + audio. Pemutar audio berjalan tanpa internet.
- **Layar 1:** Latihan Anak, peta bab bebas urutan, area soal, skor masuk antrean tertunda (UUID v4 + `waktu_kerja_asli`). Progres perkiraan dihitung dengan `packages/domain`.
- Sinkronisasi: otomatis saat online + tombol "Sinkronkan Sekarang", ack, hapus profil di `profil_dicabut`.
- **Layar 2:** Dasbor Wali & Relawan TBM, panel persetujuan, rapor (wali).
- **Layar 6:** Perangkat Kelas, numpad token, terkunci di layar ini.
- Mode Demo: pengalih peran (login sungguhan), toggle Offline, Reset Data Demo.

**Selesai bila:** AT-4 lulus (test domain + test drift), dan alur Budi berjalan di HP sungguhan dalam Airplane Mode.

### F5 — JeniuzKids Sekolah, `apps/web` (M3–M5)

- Login (tanpa Ganti Profil Anak), tema register Pendamping.
- **Layar 3:** Dasbor Guru, daftarkan siswa, kolom terakhir sinkron per perangkat, Buat Token.
- **Layar 4:** Panel Asesmen (awal dan ulang), validator istilah klinis langsung, pengesahan. Harus nyaman di peramban HP guru.
- Kelola Bab & Soal, termasuk unggah audio dan validasi ukuran paket.
- **Layar 5:** Dasbor Kepala Sekolah, Metrik Dampak, Anonimisasi dengan konfirmasi ketik nama.
- Mode Demo: pengalih Guru Kelas / Kepala Sekolah, Reset Data Demo.

### F6 — Konten seed (paralel M1–M5)

- 3 level × 10 bab (5 Literasi + 5 Numerasi), 10 soal latihan + 3 soal asesmen ulang per bab, 15 soal diagnostik. Semua `draf: true`.
- Audio soal Level 1 dibuat dari `teks_audio_prompt` lewat TTS saat seed, Opus/MP3 ≤ 50 KB, ditandai `draf: true`. Alat TTS perlu dipilih di M1.
- Review: Nadine (Literasi), In Sola (Numerasi). Tanda `draf: true` baru dilepas setelah item direview (PRD §10). Item yang belum direview tetap boleh tampil di demo dengan tanda draf.
- Gunakan `packages/domain` untuk memvalidasi konten sebelum masuk seed (40% `PEMAHAMAN_ISI`, ukuran paket).

### F7 — Integrasi, gladi, dan penyerahan (M5–M7)

- Skenario uji UAS di perangkat kelompok: laptop (docker compose) + HP Android lewat hotspot tanpa internet. Catat cara menyambungkannya di README.
- Build APK rilis, pasang di HP demo.
- Gladi alur utama PRD §1 dengan akun seed: Andi asesmen awal → Budi latihan offline dan sinkron → Siap Asesmen Ulang → token di Perangkat Kelas → pengesahan → naik level; Citra remedial; Siti tidak tampil di akun TBM; anonimisasi siswa lulus.
- Rekam video ≤ 3 menit dari sudut pandang pengguna, tautannya di README.
- Bekukan fitur di akhir M5. M6–M7 hanya perbaikan cacat dan dokumen.

### Jalur dokumen (paralel)

| Gate | Dikerjakan | Bahan dari kode |
| :--- | :--- | :--- |
| **G2** (M2–M4) | Class diagram dari model Serverpod + domain; sequence diagram sinkronisasi batch dan asesmen ulang bertoken; state machine status belajar dan `status_sesi`; validasi konsistensi dengan DFD/ERD G1 | F1 state machine, F2 model |
| **G3** (M4–M6) | Rencana uji (unit/integrasi/sistem). ≥ 1 kasus uji per REQ Must (turunkan dari AT PRD §11). EP + BVA pada kuota 28, ambang 80/85, token 60 menit. Decision table hasil asesmen ulang → Remedial Bab. Uji NFR 3T (jaringan putus saat sinkron). ≥ 20% uji negatif. Rencana SQA dengan ≥ 1 inspeksi formal (≥ 5 temuan, mis. terhadap `sinkronisasi`). Traceability final. | F3 acceptance test, F4/F5 uji sistem |
| Tiap gate | Deklarasi AI (mulai G2 wajib memuat ≥ 1 keluaran AI yang ditolak/dikoreksi beserta alasannya), peer assessment ≤ gate + 2 hari | — |

## 5. Milestone

| ID | Target | Bukti |
| :--- | :--- | :--- |
| MS-1 | Akhir M1 | CI hijau, `tampilan` test lulus, domain butir 1–3 lulus test |
| MS-2 | Akhir M2 | Login 5 akun, seed, `kirimLatihanBatch` lulus AT-5/6 |
| MS-3 | Akhir M3 | **Irisan vertikal Budi:** latihan Bab 9 offline di HP → sinkron → dasbor guru di web menampilkan Siap Asesmen Ulang |
| MS-4 | P13 | G2 dikumpulkan; asesmen ulang bertoken berjalan dari Perangkat Kelas sampai pengesahan |
| MS-5 | Akhir M5 | Semua REQ Must berjalan; bekukan fitur |
| MS-6 | 3 Jan 2027 | G3 + APP (repo publik, README, video) dikumpulkan |
| MS-7 | UAS | Gladi offline lulus; kasus uji G3 bertanda "lulus" sudah dicek ulang |

## 6. Pembagian kerja yang diusulkan

Usulan mengikuti peran di PRD dan saran ADR-0008 (domain dan sinkronisasi dipegang anggota yang paling siap). Tim yang memutuskan.

| Anggota | Pegangan utama | Pendamping di |
| :--- | :--- | :--- |
| Muhammad Zamil (data & sinkronisasi) | F1 domain, F2 server inti, `sinkronisasi`, drift + antrean di F4 | G2 class & sequence diagram |
| Naylla Aura Prastica (kebutuhan & asesmen) | `asesmen` (awal & ulang), Layar 4, Layar 6 | G3 rencana & kasus uji, traceability |
| In Sola Scriptura (desain, NFR, numerasi) | `packages/tampilan`, Layar 1 dan 0, konten Numerasi | Uji NFR, G2 state machine |
| Nadine Berliana Haty Imany (koordinator, literasi) | Layar 2, 3, 5, `rombelPdp`, `pelaporan`, konten Literasi | Rencana SQA, inspeksi formal, video demo |

Setiap anggota wajib punya commit di kode, karena brief menilai riwayat commit per anggota.

## 7. Keputusan terbuka (gerbang)

Kolom pemilik adalah usulan, sama seperti §6.

| ID | Keputusan | Batas | Pemilik (usulan) |
| :--- | :--- | :--- | :--- |
| K-1 | ~~ADR baru + pembaruan PRD §1/§4/§13 #6: demo di UAS, tanpa hosting publik, jaringan lokal tanpa internet, cara APK menjangkau server di LAN~~ **Diputuskan:** compose di laptop, hotspot HP tanpa data, HTTP polos, alamat server bisa diganti di layar login (ADR-0012) | M1 | Zamil |
| K-2 | ~~Jejak perubahan untuk status keanggotaan dan pelaku anonimisasi~~ **Diputuskan:** tabel ke-12 `jejak_perubahan`, siswa boleh kembali ke Aktif sebelum dianonimkan (ADR-0011) | Sebelum F2 selesai (M2) | Tim |
| K-3 | Konfirmasi asumsi PRD §13 #1–#5 ke dosen | Sebelum G2 | Nadine |
| K-4 | Tanggal pasti P13 dan tenggat APP dari Kulino | M1 | Nadine |
| K-5 | ~~Alat TTS untuk audio Level 1 yang bisa dipakai offline/sekali jalan saat seed~~ **Diputuskan:** MMS-TTS `facebook/mms-tts-ind` (CC-BY-NC-4.0) → MP3 mono 32 kbps (tiket 12) | M1 | In Sola |
| K-6 | Konten Dokumen Proyek RPL yang boleh masuk repo publik | Sebelum push pertama | Zamil |

## 8. Garis potong bila waktu habis

Brief hanya mewajibkan semua REQ **Must** berjalan. REQ yang tidak dibangun wajib dicatat di traceability sebagai "belum" atau "di luar lingkup" beserta alasannya. Urutan pemotongan, dari yang pertama dikorbankan:

1. **REQ-F10 (Could):** rapor anak dan dasbor kepala sekolah disederhanakan menjadi tabel; panel Metrik Dampak cukup MD-02 dan MD-04.
2. **REQ-N05 (Could):** uji di Android 8 RAM 2 GB tidak diukur; cukup batas paket 1.536 KB yang sudah ditegakkan server.
3. **REQ-D07 (Could):** penanda Perlu Pendampingan Khusus tetap, validator istilah klinis di UI ditunda (server tetap menolak 422).
4. **REQ-D06 sebagian (Should):** unggah form fisik ditunda; anonimisasi tetap karena murah dan ada di seed.
5. **REQ-N04 (Should):** isolasi ≥ 10 profil tidak diuji beban; PIN tetap.

**Tidak boleh dipotong:**

- REQ-F01..F06, F08, N01..N03, D01..D03 (Must).
- REQ-F07 token, karena REQ-F08 bergantung pada sesi asesmen ulang.
- REQ-F09 persetujuan & izin TBM, karena seed demo (Siti tidak tampil di akun TBM) dan otorisasi item sinkronisasi REQ-F06 bergantung padanya.
- REQ-D04 dan REQ-D05, karena keduanya hanya `Scope` guru dan CHECK kuota yang sudah dibangun untuk REQ-F01/F02.

## 9. Risiko

| ID | Risiko | Dampak | Mitigasi |
| :--- | :--- | :--- | :--- |
| RSK-01 | Tim belajar Flutter, Riverpod, drift, dan Serverpod sekaligus (ADR-0008) | Jadwal M3–M5 meleset | Irisan vertikal Budi di MS-3 sebagai pembuktian dini; domain murni bisa dikerjakan tanpa framework |
| RSK-02 | Bug sinkronisasi (duplikat, remedial hilang, profil dicabut) | Melanggar MD-02 dan AT-12/13 | Domain dulu dengan test tabel, AT-5/6/12/13 di CI, inspeksi formal G3 diarahkan ke modul ini |
| RSK-03 | HP tidak bisa menjangkau server di laptop saat UAS | Demo gagal | Gladi di jaringan hotspot tanpa internet sejak M5; Mode Demo toggle Offline tetap bisa mendemokan latihan |
| RSK-04 | Konten 300+ soal dan audio tidak selesai | Paket kosong | Seed bertahap: Level 1 lengkap dulu (dipakai Budi, Andi, Citra), Level 2–3 minimal 10 bab dengan soal draf |
| RSK-05 | Libur Natal–Tahun Baru di M5–M6 | Kapasitas turun tepat sebelum tenggat G3 | Bekukan fitur di akhir M5; M6 untuk dokumen |
| RSK-06 | Repo publik membocorkan data pribadi atau kredensial | Melanggar brief dan UU PDP | `.env.example`, seed fiktif, cek K-6 sebelum push |
| RSK-07 | Kasus uji G3 ditandai "lulus" padahal tidak | Dicek dosen di UAS | Kasus uji sistem dipetakan ke acceptance test otomatis; status hanya diisi dari hasil run |

## 10. Keterlacakan ke fase

Setiap kebutuhan PRD §6 jatuh ke fase tempat ia pertama kali berjalan penuh.

| REQ | Prio | Domain (F1) | Server (F3) | App (F4/F5) | AT |
| :--- | :--- | :--- | :--- | :--- | :--- |
| REQ-F01 | Must | kuota | `rombelPdp` | Layar 3 | 1 |
| REQ-F02 | Must | rekomendasi, override | `asesmen` awal | Layar 4 | 2 |
| REQ-F03 | Must | validasi materi | `materiPaket` | Kelola Bab & Soal | 3 |
| REQ-F04 | Must | skor percobaan | `materiPaket.paketOffline` | Layar 1 | 4 |
| REQ-F05 | Must | progres, status | `sinkronisasi` | Layar 1, 3 | 6 |
| REQ-F06 | Must | otorisasi item | `sinkronisasi` | Layar 2 | 5, 12, 13 |
| REQ-F07 | Should | — | `asesmen` token | Layar 4, 6 | 14 |
| REQ-F08 | Must | nilai total, remedial | `asesmen` ulang | Layar 4 | 7, 8, 11 |
| REQ-F09 | Should | otorisasi TBM | `rombelPdp` privasi | Layar 2 | 9, 13 |
| REQ-F10 | Could | — | `pelaporan` | Layar 2, 5 | 9 |
| REQ-N01 | Must | — | — | F4 drift + audio | 4 |
| REQ-N02 | Must | — | auth, `Scope` | semua | 9 |
| REQ-N03 | Must | — | — | `tampilan`, Layar 1 | uji sistem G3 |
| REQ-N04 | Should | hash PIN | — | Layar 0 | uji sistem G3 |
| REQ-N05 | Could | batas paket | `materiPaket` | — | 3 |
| REQ-D01 | Must | — | model `rombel`/`siswa` | Layar 3 | seed Siti |
| REQ-D02 | Must | status belajar | constraint + guard | Layar 4 | 2 |
| REQ-D03 | Must | — | `paketOffline` 403 | Layar 1 | 3 |
| REQ-D04 | Should | — | `Scope` guru | Layar 4 | 2, 7 |
| REQ-D05 | Should | kuota | CHECK + endpoint | Layar 3 | 1 |
| REQ-D06 | Should | — | `anonimkanSiswa`, consent gate | Layar 2, 5 | 9, 15 |
| REQ-D07 | Could | istilah klinis, gagal beruntun | `asesmen` | Layar 4 | 10 |

## 11. Sesudah UAS (belum dikomitmenkan)

Hanya hal yang memang ditunda oleh PRD atau ADR, bukan non-goals:

- Level per kompetensi (Literasi dan Numerasi terpisah), mengubah `level_aktif` dan progres menjadi per kompetensi (ADR-0006).
- Kenaikan kelas dan perpindahan rombel antar-tahun ajaran (PRD §1).
- `kuota_maksimal` di atas 28 untuk wilayah dengan pengecualian Permendikbudristek 47/2023 Ps. 8 ayat (4) (PRD §13 #5).
- Lebih dari satu akun wali per siswa.
- Aspek produksi: hosting HTTPS publik, backup, observability, storage form fisik di S3.
