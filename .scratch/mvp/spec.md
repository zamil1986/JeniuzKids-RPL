# Spec: MVP JeniuzKids (sampai demo UAS)

Status: ready-for-agent

## Problem Statement

Tim CeRiMut harus menunjukkan di UAS bahwa siklus TaRL berjalan sungguhan. Alurnya: Asesmen Awal → Level → latihan offline di HP Bersama → Sinkronisasi → Progres Level ≥ 85% → Asesmen Ulang bertoken → naik level atau Remedial Bab. Demo dijalankan di perangkat kelompok tanpa internet, dan dosen akan memilih kasus uji G3 untuk dijalankan langsung. Saat ini repo baru berisi `packages/tampilan`.

## Solution

Ada dua permukaan:
- **JeniuzKids** (Android, offline) untuk Wali, Relawan TBM, Profil Anak, dan Perangkat Kelas.
- **JeniuzKids Sekolah** (web) untuk Guru Kelas dan Kepala Sekolah.

Keduanya terhubung ke server Serverpod + PostgreSQL 16 yang berjalan di laptop kelompok. Semua aturan bisnis berasal dari `packages/domain`. Seed SD Negeri Jlarem 1 (PRD §10) bisa dipulihkan lewat Mode Demo.

## Batas MVP

**Masuk:**
- semua REQ Must: F01–F06, F08, N01–N03, D01–D03;
- REQ yang tidak boleh dipotong (roadmap §8): F07, F09, D04, D05;
- dari REQ yang boleh dipotong, versi minimal berikut:
  - D06 anonimisasi saja;
  - D07 penanda Perlu Pendampingan Khusus dan tolakan 422 istilah klinis di server;
  - N04 PIN dan isolasi profil;
  - F10 berupa rapor wali dalam bentuk tabel dan dasbor kepala sekolah dengan Metrik Dampak MD-02 dan MD-04.

**Di luar MVP** (dicatat "belum" di traceability G3):
- unggah form persetujuan fisik;
- uji beban ≥ 10 profil;
- pengukuran REQ-N05 di Android 8 / RAM 2 GB;
- Metrik Dampak MD-01, MD-03, MD-05;
- grafik di dasbor kepala sekolah;
- semua butir di roadmap §11.

## Definisi selesai

- Semua acceptance test PRD §11 (AT-1..16) lulus otomatis lewat `./periksa` di CI.
- Gladi alur utama PRD §1 (tiket 47) lulus di laptop dan HP Android tanpa internet.

## Seam uji

1. **API publik `jeniuzkids_domain`:** test tabel dengan contoh angka PRD.
2. **Endpoint Serverpod:** acceptance test di server dengan PostgreSQL sungguhan.
3. **Uji widget atau integrasi Flutter:** hanya bila perilakunya tidak bisa dibuktikan di (1) atau (2), mis. drift, antrean, atau PIN offline.

## Keputusan

- Aturan bisnis hanya ditulis di `packages/domain`. Tidak ada layar yang ditulis sebelum fungsi domain yang dipakainya lulus test (roadmap §3).
- Keputusan K-1, K-2, dan K-5 menjadi tiket `ready-for-human` (10–12). Tiket yang bergantung padanya baru bisa dikerjakan setelah keputusan itu tercatat.
- Pemilik di setiap tiket adalah usulan dari roadmap §6. Tim yang memutuskan.

## Rujukan

`docs/prd.md` (sumber kebenaran), `CONTEXT.md`, `docs/adr/`, `docs/roadmap.md`. Bagian F0 rinci ada di tiket 01–09.

## Peta tiket

Semua tiket ada di `issues/`. Gelombang dihitung dari `Blocked by`. Tiket dalam gelombang yang sama bisa dikerjakan paralel. Tiket bertanda † adalah keputusan atau kerja manusia (`ready-for-human`).

| Gelombang | Tiket |
| :-- | :-- |
| 1 | 01 git · 10† K-1 · 11† K-2 · 12† K-5 |
| 2 | 02 workspace · 05 compose · 07 diagram |
| 3 | 03 huruf |
| 4 | 04 `periksa` |
| 5 | 06 CI · 08 README · 13 domain tipe dasar · 21 kerangka Serverpod |
| 6 | 09† repo publik · 14 status bab · 16 asesmen awal · 18 otorisasi sinkron · 19 validasi · 20 PIN/pembatas · 22 model DB |
| 7 | 15 progres/status · 23 auth · 25 konten L1 |
| 8 | 17 asesmen ulang · 24 seed · 26 audio · 27 konten L2/L3 · 28 kerangka web · 29 kerangka HP |
| 9 | 30 rombel · 32 bab & soal · 33 paket offline · 36 sinkron server · 38 persetujuan · 40 token · 44 kepsek & anonimisasi |
| 10 | 31 asesmen awal · 34 ganti profil · 39 dasbor guru · 41 perangkat kelas · 43 rapor |
| 11 | 35 latihan anak · 42 pengesahan asesmen ulang |
| 12 | 37 sinkron HP |
| 13 | 45 Mode Demo · 46 APK & LAN |
| 14 | 47† gladi UAS & video |

Patokan milestone roadmap:
- **MS-1:** tiket 01–09 dan 13–15.
- **MS-2:** 23, 24, 36.
- **MS-3** (irisan Budi): 33–37 dan 39.
- **MS-4:** 40–42.
- **MS-5** (MVP, bekukan fitur): semua tiket sampai 46.
- **MS-7:** 47.
