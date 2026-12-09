# Asesmen ulang bertoken lewat peran `PERANGKAT_KELAS`

G1 menyebut token sesi 4 digit, tetapi tidak menjelaskan siapa yang mengetiknya dan di gawai mana. Kami memutuskan: guru membuat token per siswa (berlaku 60 menit) dari HP guru, lalu siswa mengetik token itu di gawai sekolah yang login sebagai akun `PERANGKAT_KELAS`. Akun ini dibuat guru dan terikat ke satu rombel. Perangkat kelas hanya bisa menukar token dengan soal, menampilkan nama panggilan siswa, dan mengirim jawaban. Ia tidak bisa membaca daftar siswa maupun skor. Guru kemudian mengisi observasi lisan (khusus Level 1), meninjau, dan mengesahkan dari HP guru.

## Considered Options

- **Guru login di gawai sekolah ("Mode Ujian")**: lebih sederhana, tetapi sesi guru dengan akses penuh tertinggal di gawai yang dipegang anak.
- **Ujian di HP guru tanpa token**: token di G1 jadi tidak berguna, dan guru tidak bisa menguji beberapa anak sekaligus.
