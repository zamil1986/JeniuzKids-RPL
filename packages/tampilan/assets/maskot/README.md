# Maskot dan logo JeniuzKids (referensi desain)

Sumber: folder Google Drive tim "referensi design, maskot aplikasi" (diunduh 2026-11-19). Semua berkas di `referensi/` adalah **rujukan visual, bukan aset siap pakai**. Statusnya `draf: true` (lihat `indeks.json`) sampai tim menyetujui versi final.

> Catatan untuk agen: baca berkas ini sebelum membuat layar, splash, ikon aplikasi, layar kosong, atau umpan balik latihan. Jangan memakai gambar di `referensi/` langsung di aplikasi; minta aset final (PNG transparan / SVG) lebih dulu.

## Identitas

- **Maskot:** kapibara cokelat bergaya stiker kawaii. Garis luar cokelat tua, pipi merah muda, badan bulat, ekspresi sederhana. Setiap pose memakai bingkai stiker putih tebal.
- **Benda khas:** buku biru tua, tablet biru, lembar kerja/ceklis, pensil. Semua merujuk ke kegiatan belajar.
- **Nama maskot:** belum ditentukan.
- **Logo teks:** "Jeniuz" biru + "Kids" hijau, huruf sans membulat (mirip Nunito/Fredoka tebal).
- **Logo maskot (`logo-maskot.jpg`):** kapibara membaca buku sambil duduk di atas huruf "JK" 3D biru muda bertepi hijau.

Kapibara bukan bagian dari 12 avatar profil anak (`assets/avatar/`, hewan desa). Maskot adalah tokoh aplikasi. Avatar mewakili anak. Jangan mencampur keduanya.

## Berkas

| Berkas | Isi | Usulan pemakaian (belum diputuskan tim) |
|---|---|---|
| `logo-teks.jpg` | Wordmark JeniuzKids | Kop JeniuzKids Sekolah, layar masuk |
| `logo-maskot.jpg` | Kapibara di atas "JK" | Ikon aplikasi, splash |
| `lembar-stiker.jpg` | 8 pose + wordmark dalam satu lembar | Rujukan gaya keseluruhan |
| `pose-ide.jpg` | Gembira, tangan terangkat, pegang tablet, bohlam menyala | Sambutan / mulai latihan |
| `pose-bingung.jpg` | Dagu bertopang di depan buku, tanda tanya | Petunjuk, "coba lagi" |
| `pose-fokus.jpg` | Ikat kepala, menulis, stopwatch | Sedang mengerjakan latihan atau asesmen |
| `pose-gembira.jpg` | Mata tertutup senang, pegang lembar ceklis | Latihan selesai / Bab Tuntas |
| `pose-pusing.jpg` | Menutup wajah, keringat, lembar tes, spiral pusing | Lihat catatan di bawah |
| `pose-membaca.jpg` | Duduk membaca buku biru, hati-hati kecil | Layar kosong, materi bacaan |
| `pose-kaget.jpg` | Kaget di depan tablet, "!!" merah | Galat sistem / koneksi |
| `pose-lelah.jpg` | Tengkurap, baterai merah lemah | Istirahat, baterai/sinkron |

Pose kecil (`pose-*.jpg`) hanya sekitar 200 px dan berlatar putih (versi JPEG dari PNG di Drive). Untuk aplikasi diperlukan versi resolusi tinggi dengan latar transparan, atau SVG.

## Warna logo dan bentrok dengan aturan yang ada

Sampel dari `logo-teks.jpg`:

| Warna | Hex (perkiraan) | Kontras vs putih |
|---|---|---|
| Biru "Jeniuz" | `#3CA8D2` | 2,7 : 1 |
| Hijau "Kids" | `#7EB454` | 2,5 : 1 |

Aturan pemakaian maskot dan logo:

1. **Kontras.** Kedua warna logo gagal ambang teks 4,5:1 dan ambang ikon/tepi 3:1. Biru dan hijau asli ini hanya untuk logo/ilustrasi. Untuk UI, pakai token turunannya (`aksi` `#1F6B88`, `babTuntas` `#3E6B2A`).
2. **Palet.** Sudah diputuskan di [ADR-0009](../../../../docs/adr/0009-palet-dan-logo-maskot.md): palet UI diganti ke nuansa sejuk turunan logo. Kapibara cokelat menjadi aksen hangat dan tidak masuk palet UI.
3. **Merah.** Merah hanya untuk galat sistem dan tombol Anonimkan. `pose-kaget` ("!!" merah) dan `pose-lelah` (baterai merah) cocok untuk galat/sistem, tetapi jangan dipakai untuk status siswa.
4. **Status siswa tidak menghakimi.** `pose-pusing` (menutup wajah dengan lembar tes) berisiko terbaca sebagai "gagal". Jangan dipasang pada Wajib Ulang/Remedial Bab tanpa persetujuan tim. Status tetap warna + ikon Phosphor + label. Maskot hanya pelengkap.
5. **Gerak.** Bila maskot dianimasikan: tanpa kedip/berkedip cepat, dan hormati `prefers-reduced-motion` / pengaturan kurangi gerak.
6. **Konten AI.** Bila aset maskot dibuat dengan AI, aset itu tetap `draf: true` sampai disetujui tim.
