# 02 — Sesi asesmen ulang menyimpan bab, soal, dan kuncinya

Status: ready-for-agent
Blocked by: 01
Spec: ../spec.md
Pemilik: belum ditentukan
Rujukan: PRD §5.6, §5.7, §7, §8, §13 no. 7; ADR-0005; keputusan 2, 5, 6, 7, 12, 16, 18, 19

## Yang dibangun

### Simpanan soal di sesi

Saat token ditukar (`masukSesi`), sesi menyimpan daftar `{idBab, idSoal, kunciJawaban}` dari soal yang dikirim ke Perangkat Kelas. Sesudah itu, bagian berikut membaca simpanan, bukan soal terbaru:

- `kirimJawaban`: soal yang sah adalah soal di simpanan, walaupun sudah dihapus dari babnya;
- `tinjauanSesi` dan `sahkan`: skor per bab dihitung dari kunci di simpanan;
- `audioSoal`: soal yang boleh diminta adalah soal di simpanan.

Pemeriksaan "ada bab di level ini yang belum punya soal asesmen ulang" pindah dari `sahkan` ke `masukSesi`. Membandingkannya dengan bab terbaru saat pengesahan akan menolak setiap sesi yang levelnya bertambah bab.

Kunci jawaban tidak boleh sampai ke Perangkat Kelas. `SesiAsesmenUlang` ikut dibuat di `jeniuzkids_client`, jadi field simpanannya perlu ditandai hanya untuk server.

### Syarat masuk dan pengesahan

- **Masuk sesi:** token ditolak (422) bila siswanya tidak lagi `SIAP_ASESMEN_ULANG`. Kode HP sekarang menampilkan "Token belum benar atau sudah dipakai" untuk semua `ERR_PREREQUISITE_NOT_MET` (`sesi_perangkat_kelas.dart`), jadi penolakan ini perlu dibedakan agar pesannya benar. Penolakan ini tidak dihitung sebagai percobaan gagal, baik di server maupun di HP, karena tokennya benar.
- **Pengesahan:** siswa yang kembali `BERLATIH` tetap bisa disahkan. `BELUM_ASESMEN_AWAL`, `REMEDIAL_BAB`, dan `LULUS_FASE` tetap ditolak.
- **Sesi lain:** begitu satu sesi disahkan, semua sesi lain milik siswa itu yang belum disahkan ditutup, baik yang dibuat lebih dulu maupun sesudahnya. Pemeriksaan `SIAP_ASESMEN_ULANG` yang lama ikut mencegah sebagian kasus ini, karena `buatToken` hanya menutup sesi `MENUNGGU`. Seorang siswa bisa punya sesi `DIKIRIM` lama sekaligus sesi baru. Tandai sesi lain itu `KEDALUWARSA` di transaksi pengesahan yang sama.

JeniuzKids Sekolah tidak perlu diubah untuk ini. `tombolAsesmenUlang` sudah menampilkan "Tinjau Asesmen Ulang" untuk sesi `DIKERJAKAN` dan `DIKIRIM` tanpa melihat status belajar siswa.

### Sesi lama saat pembaruan dipasang

Sesi `DIKERJAKAN` dan `DIKIRIM` yang dibuat sebelum migrasi belum punya simpanan soal. Migrasi menandainya `KEDALUWARSA`, lalu guru membuat token baru. Jawaban yang sudah dikirim tetapi belum disahkan harus diulang, jadi **sahkan semua sesi sebelum memasang pembaruan**. Tulis langkah ini di README.

### Hasil asesmen saat bab level sudah berubah

`evaluasiAsesmenUlang` di `packages/domain` sudah menerima `ambangLulusBab`, yaitu peta setiap bab di level itu. Ubah fungsinya sedikit:

- Nilai Total memakai semua bab yang diuji, termasuk yang sudah pindah level;
- status bab baru hanya diterapkan ke bab yang diuji **dan** masih ada di level itu;
- status belajar dan progres dihitung dari semua bab level itu sekarang, bukan dari jumlah bab yang diuji;
- bab baru yang tidak diuji tidak mendapat status.

*Contoh:* Dewi menuntaskan 9 dari 10 bab, lalu mengirim jawaban. Bab ke-11 ditambah. Ia gagal, dan 7 dari 10 bab yang diuji berskor ≥ 80. Progresnya 7 dari 11 (63,64%), 3 bab menjadi Remedial Bab, dan bab ke-11 tetap belum dikerjakan.

### Dokumen

- PRD §5.6 butir 1, 2, 4, dan 6; §7 (`sesi_asesmen_ulang`); §8 (`masukSesi`, `sahkanAsesmenUlang`); satu baris di §12.
- `CONTEXT.md`:
  - **Asesmen Ulang** menguji seluruh bab di level aktif **saat sesi dibuka**;
  - **Status Sesi** menulis kedaluwarsa bila "60 menit lewat sebelum jawaban dikirim". PRD §5.6 dan kodenya hanya membatasi waktu memasukkan token. Ikuti PRD.
- ADR-0015 dari draf di bawah.

## Kriteria penerimaan

Setiap uji perilaku ditulis dulu dan gagal pada kode lama.

- [ ] Bab ditambah sesudah siswa masuk sesi: rata-rata 85 dari 10 bab tetap 85, bukan 77,27.
- [ ] Soal terjawab dihapus sebelum jawaban dikirim: jawaban tetap diterima dan dinilai.
- [ ] Kunci diganti sesudah siswa masuk sesi: skor memakai kunci lama.
- [ ] Siswa kembali `BERLATIH` sesudah menukar token: jawaban diterima dan pengesahan berhasil.
- [ ] Siswa kembali `BERLATIH` sebelum menukar token: 422, sesi tidak menjadi `DIKERJAKAN`, dan layar Perangkat Kelas menjelaskan sebabnya.
- [ ] Penolakan itu tidak menambah hitungan gagal: sesudah 5 kali, perangkat tidak terkunci dan token siswa lain tetap bisa dipakai.
- [ ] Sesudah migrasi, sesi `DIKERJAKAN` dan `DIKIRIM` lama menjadi `KEDALUWARSA`, sedangkan sesi `DISAHKAN` dan `MENUNGGU` tidak berubah.
- [ ] Dua sesi `DIKIRIM` milik satu siswa: sesudah yang satu disahkan, yang lain ditolak, juga bila siswa itu sudah Siap Asesmen Ulang lagi. Gagal beruntun hanya bertambah satu.
- [ ] Bab dipindah level saat sedang diuji: skornya masuk Nilai Total, tetapi statusnya tidak berubah.
- [ ] Contoh Dewi di atas menghasilkan progres 63,64% dan 3 Remedial Bab.
- [ ] Balasan `masukSesi` dan kelas di `jeniuzkids_client` tidak memuat kunci jawaban.
- [ ] TC-001–008 di `packages/domain/test/decision_table_asesmen_ulang_test.dart` lulus tanpa diubah. Berkas ini bagian dari G3 dan belum di-commit saat tiket ini ditulis (25 Desember 2026).
- [ ] Uji yang mengharapkan `BERLATIH` ditolak saat pengesahan diubah: "siswa tidak SIAP_ASESMEN_ULANG → 422" di `pengesahan_ulang_test.dart`, "siswa bukan SIAP_ASESMEN_ULANG" di `evaluasi_asesmen_ulang_test.dart`, dan bagian terkait di `status_belajar_test.dart`.
- [ ] Migrasi mengikuti ADR-0013. `./periksa` lulus.

## Detail teknis

Putuskan saat mengerjakan, dan catat pilihannya di Comments.

- **Audio soal yang dihapus.** Saran: simpan juga kunci storage audionya, agar audionya tetap bisa diputar selama sesi.

## Draf ADR-0015

> # Sesi asesmen ulang menyimpan salinan soal dan kunci jawabannya
>
> Guru boleh menambah, memindah, atau mengubah bab kapan saja, juga saat seorang siswa sedang mengerjakan asesmen ulang. Bila skor dihitung dari bab terbaru, siswa dinilai dari soal yang tidak pernah ia lihat. Karena itu, saat token ditukar, sesi menyimpan daftar bab, soal, dan kunci jawabannya. Pengiriman, tinjauan, dan pengesahan memakai simpanan itu. Salinan ini disengaja dan bukan duplikasi yang perlu dihapus.
>
> ## Considered Options
>
> - **Menolak perubahan bab selama ada sesi yang belum disahkan:** sesi yang sudah dibuka tidak pernah kedaluwarsa dan tidak bisa dibatalkan, jadi satu sesi yang ditinggalkan bisa mengunci Kelola Bab selamanya.
> - **Membatalkan sesi saat bab berubah:** siswa harus mengulang asesmen karena hal yang bukan salahnya.
>
> ## Consequences
>
> - Kunci jawaban tersimpan di `sesi_asesmen_ulang` dan tidak boleh dikirim ke Perangkat Kelas.
> - Bab yang diuji bisa berbeda dari bab level itu saat pengesahan. Nilai Total memakai bab yang diuji, sedangkan Progres Level memakai bab yang ada sekarang.

## Comments
