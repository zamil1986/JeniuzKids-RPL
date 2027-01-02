# Sumber dokumen G3

Yang diisi tim hanya dua berkas:

1. `hasil-manual.json`: hasil uji sistem. Untuk tiap kasus, isi `status` (`lulus`, `gagal`, atau `belum dijalankan`), `aktual`, `penguji`, dan `tanggal`.
2. `isi/tim.mjs`: temuan inspeksi, perangkat uji, jumlah cacat, Review G2, dan keluaran AI yang ditolak tiap anggota.

Setelah mengisi, bangun ulang dokumennya (pertama kali jalankan `npm ci`):

    ./bangun.sh

Skrip menyebut isian yang masih kosong, dan berhenti bila ada status "lulus" tanpa bukti. Sebelum unggah, `./bangun.sh --final` harus berhasil. Bila `isianDitutup` di `isi/tim.mjs` terisi tanggal, isian yang masih kosong ditulis "belum dilaksanakan" dan tidak menghentikan skrip.

`rekam-uji.sh` menjalankan ulang semua uji otomatis dan memperbarui `hasil-uji.json`. Jalankan setelah kode berubah dan sudah di-commit. Butuh Docker.
