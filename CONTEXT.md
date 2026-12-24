# JeniuzKids

JeniuzKids (dulu CeRiMut) menjalankan siklus *Teaching at the Right Level* (TaRL) untuk Literasi Membaca dan Numerasi Dasar siswa SD di wilayah semi-rural. Siklusnya: asesmen awal, latihan offline di HP keluarga yang dipakai bersama, sampai kenaikan level atau remedial. Berkas ini hanya glosarium. Aturan dan angka ambang ada di `docs/prd.md`.

## Produk

**JeniuzKids**:
Nama produk, sekaligus nama aplikasi HP yang dipakai pendamping, profil anak, dan perangkat kelas. Bisa dipakai tanpa internet.
_Hindari_: CeRiMut (sebagai nama produk; CeRiMut adalah nama kelompok), aplikasi siswa

**JeniuzKids Sekolah**:
Website untuk guru kelas dan kepala sekolah: mengelola rombel, bab & soal, asesmen, dan melihat dasbor. Selalu online.
_Hindari_: admin, panel admin, dashboard admin, web guru

**Maskot**:
Tokoh kapibara JeniuzKids yang muncul di logo dan ilustrasi layar (pose ide, bingung, fokus, gembira, pusing, membaca, kaget, lelah). Maskot berbeda dari avatar profil anak. Rujukan ada di `packages/tampilan/assets/maskot/`.
_Hindari_: avatar (untuk maskot), karakter

## Pengelompokan siswa

**Rombel**:
Rombongan belajar administratif sekolah (mis. Kelas III-A) pada satu tahun ajaran, dengan guru kelas sebagai pengampunya.
_Hindari_: kelas (ambigu dengan tingkat kelas), grup

**Tingkat Kelas**:
Kelas administratif siswa (1–6). Tingkat kelas tidak menentukan materi latihan.
_Hindari_: level, kelas

**Level**:
Tingkat kemampuan TaRL siswa (Level 1, 2, 3). Satu level berlaku untuk Literasi dan Numerasi sekaligus, dan tidak bergantung pada tingkat kelas.
_Hindari_: kelas, tingkat, fase

**Jenjang BSKAP**:
Penjenjangan buku bacaan resmi (A, B1–B3, C) yang dipetakan satu-satu ke level: Level 1 = Jenjang A, Level 2 = Jenjang B1–B3, Level 3 = Jenjang C.

**Kompetensi**:
Salah satu dari dua ranah latihan, yaitu Literasi atau Numerasi. Setiap bab termasuk tepat satu kompetensi.

## Materi dan latihan

**Bab**:
Satuan materi di dalam satu level: teks bacaan atau konteks hitung, beserta soalnya, yang dikemas agar bisa dikerjakan offline.
_Hindari_: modul, unit, materi, sub-bab (kecuali saat mengutip G1)

**Paket Offline**:
Bundel seluruh bab dalam satu level yang diunduh ke HP saat ada sinyal. Paket dipakai bersama oleh semua profil anak di level yang sama pada HP itu.

**Percobaan Latihan**:
Satu kali seorang anak mengerjakan satu bab sampai selesai. Hasilnya berupa skor dan waktu pengerjaan menurut jam HP. Percobaan tidak pernah diubah atau dihapus.
_Hindari_: attempt, tugas, LKS

**Skor**:
Persentase jawaban benar (0–100) dalam satu percobaan, satu bab, atau satu asesmen.
_Hindari_: nilai (kecuali "Nilai Total" asesmen)

**Skor Bab**:
Skor tertinggi dari seluruh percobaan latihan siswa pada satu bab (*high-water mark*).
_Hindari_: skor efektif, skor rata-rata

**Bab Tuntas**:
Bab yang skor bab-nya mencapai ambang lulus bab, atau yang skornya ≥80 di asesmen ulang, dan tidak sedang berstatus remedial.

**Bab Disarankan**:
Bab belum tuntas dengan nomor terendah di level aktif. Peta bab menyorotnya dengan tombol "Mulai", tetapi semua bab tetap boleh dikerjakan tanpa urutan.

**Bintang**:
Tanda hasil satu percobaan di layar anak: 3 bila percobaan tuntas, 2 bila skornya ≥50, selain itu 1. Bintang hanya tampilan dan tidak mengubah skor atau status bab.

**Progres Level**:
Persentase bab tuntas terhadap seluruh bab di level aktif siswa.
_Hindari_: progres latihan, persentase progres (dalam percakapan)

## Asesmen dan keputusan guru

**Asesmen Awal**:
Asesmen diagnostik pertama yang dipandu guru kelas untuk menetapkan level awal siswa. Selama asesmen awal belum disahkan, siswa belum bisa berlatih.
_Hindari_: pre-test, tes awal, ujian awal

**Asesmen Ulang**:
Asesmen bertoken di gawai sekolah yang menguji seluruh bab di level aktif. Hasilnya menentukan siswa naik level atau menjalani remedial bab.
_Hindari_: ujian, ujian kenaikan, post-test

**Observasi Lisan**:
Penilaian guru atas tiga indikator membaca lisan anak, dipakai pada asesmen awal dan asesmen ulang Level 1.

**Skor Awal**:
Skor gabungan asesmen awal: 0,4 × rata-rata tiga indikator Observasi Lisan + 0,6 × skor soal diagnostik, dibulatkan dua desimal. Skor awal menentukan rekomendasi level (di bawah 55 → Level 1, 55–79,99 → Level 2, 80 ke atas → Level 3).
_Hindari_: nilai awal, nilai pre-test

**Catatan Pedagogis**:
Alasan tertulis guru kelas saat mengesahkan level yang berbeda dari rekomendasi sistem pada asesmen awal. Wajib diisi bila levelnya berbeda (`ERR_CATATAN_PEDAGOGIS_WAJIB`) dan tidak boleh memuat istilah diagnosis klinis.
_Hindari_: catatan medis, diagnosis

**Nilai Total**:
Skor gabungan satu asesmen yang menjadi dasar keputusan guru.

**Pengesahan**:
Tindakan guru kelas yang membuat hasil asesmen berlaku (menetapkan level, menaikkan level, atau menetapkan remedial). Hanya guru kelas yang bisa melakukan pengesahan.

**Siap Asesmen Ulang**:
Status siswa ketika progres level sudah mencapai syarat dan tidak ada bab yang sedang remedial.

**Remedial Bab**:
Penanda pada bab tertentu yang skornya di bawah 80 pada asesmen ulang yang gagal. Penanda baru hilang setelah anak menuntaskan latihan bab itu sesudah penanda dipasang.
_Hindari_: mengulang level, tinggal kelas

**Gagal Beruntun**:
Jumlah asesmen ulang yang gagal berturut-turut. Bertambah satu setiap kali gagal dan kembali ke 0 saat lulus.

**Perlu Pendampingan Khusus**:
Penanda non-klinis untuk siswa yang gagal asesmen ulang tiga kali berturut-turut. Penanda mati saat siswa lulus asesmen ulang.
_Hindari_: istilah diagnosis medis apa pun (disleksia, diskalkulia, autisme, dll.)

**Lulus Fase**:
Status siswa yang sudah lulus asesmen ulang Level 3.

**Token Sesi Asesmen**:
Kode 4 digit yang dibuat guru untuk satu siswa dan satu asesmen ulang. Token berlaku 60 menit dan diketik di perangkat kelas.
_Hindari_: token kelas, kode ujian

**Status Sesi**:
Tahap satu sesi asesmen ulang bertoken: Menunggu (token dibuat), Dikerjakan (token sudah diketik di perangkat kelas), Dikirim (jawaban masuk), Disahkan (guru mengesahkan), atau Kedaluwarsa (60 menit lewat sebelum jawaban dikirim). Token hanya bisa dipakai saat Menunggu.
_Hindari_: status ujian

## Perangkat dan pendampingan

**HP Bersama**:
Satu HP milik keluarga atau relawan yang dipakai bergantian oleh beberapa anak.

**Profil Anak**:
Representasi seorang siswa di HP bersama. Setiap profil memisahkan antrean latihan dan riwayatnya dari anak lain.

**PIN Profil**:
Kode 4 digit untuk berpindah ke profil anak di HP bersama. PIN ini pemisah antarprofil, bukan pengaman data.
_Hindari_: kata sandi siswa, PIN login

**Pendamping**:
Orang dewasa (orang tua/wali atau relawan TBM) yang akunnya sedang aktif di HP bersama saat anak berlatih.

**Perangkat Kelas**:
Gawai milik sekolah yang terikat ke satu rombel dan hanya dipakai untuk mengerjakan asesmen ulang bertoken.
_Hindari_: HP sekolah, kiosk

**Antrean Tertunda**:
Percobaan latihan yang sudah tersimpan di HP tetapi belum diterima server.
_Hindari_: pending, data offline

## Peran

Hanya ada lima peran: Guru Kelas, Wali, Relawan TBM, Kepala Sekolah, dan Perangkat Kelas. Tidak ada peran admin. Pekerjaan "kontrol dan admin" adalah wewenang guru kelas dan kepala sekolah di JeniuzKids Sekolah.
_Hindari_: admin, operator, superuser

**Akun**:
Identitas login di server milik orang dewasa (guru kelas, wali, relawan TBM, kepala sekolah) atau perangkat kelas, berupa username/no. HP dan kata sandi. Siswa tidak punya akun.
_Hindari_: user, pengguna (dalam teks UI; `pengguna` hanya nama tabel)

**Guru Kelas**:
Guru yang mengampu satu rombel atau lebih, mendaftarkan siswa, dan memegang satu-satunya wewenang pengesahan. Setiap rombel diampu tepat satu guru kelas.

**Siswa**:
Anak SD usia 6–12 tahun. Siswa tidak punya akun sendiri dan hanya muncul sebagai profil anak di bawah pendamping atau di perangkat kelas.

**Wali**:
Orang tua atau wali siswa yang memegang persetujuan atas data anak. Setiap siswa punya tepat satu akun wali.
_Hindari_: orang tua (sebagai nama peran sistem)

**Relawan TBM**:
Pendamping di Taman Bacaan Masyarakat desa yang hanya dapat melihat siswa binaan.

**Siswa Binaan**:
Siswa yang walinya sudah memberi persetujuan dan mengizinkan berbagi ke TBM.

**Kepala Sekolah**:
Pimpinan sekolah yang melihat data agregat dan menjalankan anonimisasi.

**Metrik Dampak**:
Ukuran keberhasilan JeniuzKids MD-01 sampai MD-05 (PRD §2), diturunkan dari data yang sudah tersimpan tanpa tabel event terpisah. Tampil sebagai panel agregat di dasbor Kepala Sekolah, tanpa skor atau urutan per siswa. MVP hanya menampilkan MD-02 (hasil latihan tidak hilang: percobaan diterima server, jumlah HP, sinkron terakhir) dan MD-04 (jumlah siswa Siap Asesmen Ulang), dari data yang benar-benar ada di server.
_Hindari_: KPI, statistik (bila maksudnya metrik dampak)

**Rapor**:
Tabel kemajuan satu siswa: level, status belajar, progres level, skor bab dan status tiap bab level aktif, serta riwayat asesmen dengan nilai total dan catatan pedagogis. Dibuka guru (rombelnya) dan wali (anaknya); relawan TBM hanya mendapat atribut siswa binaan. Rapor tidak memuat peringkat atau perbandingan dengan siswa lain.
_Hindari_: nilai rapor, ranking

## Privasi dan retensi

**Persetujuan Wali**:
Persetujuan wali atas pemrosesan data belajar anak, dengan status Menunggu, Disetujui, atau Dicabut.
_Hindari_: consent (dalam teks UI)

**Izin Berbagi TBM**:
Izin terpisah dari wali agar relawan TBM boleh melihat level dan bab belum tuntas milik anak. Hanya bisa menyala selama persetujuan Disetujui; mencabut persetujuan ikut mematikannya.

**Status Keanggotaan**:
Keadaan siswa terhadap sekolah: Aktif, Lulus, atau Pindah. Hanya siswa aktif yang dihitung dalam kuota rombel. Guru boleh mengembalikan siswa ke Aktif selama siswa itu belum dianonimkan.

**Jejak Perubahan**:
Catatan siapa dan kapan sebuah status penting diubah, yaitu perubahan status keanggotaan dan anonimisasi.
_Hindari_: log, audit trail

**Anonimisasi**:
Penggantian identitas pribadi siswa yang sudah lulus atau pindah dengan pseudonim (mis. `Siswa-7F3A`), dijalankan Kepala Sekolah. Catatan pedagogis siswa itu ikut dikosongkan karena bisa memuat namanya. Riwayat skor dipertahankan untuk statistik sekolah. Anonimisasi tidak dapat dibatalkan.
_Hindari_: hapus siswa, arsip (bila maksudnya anonimisasi)
