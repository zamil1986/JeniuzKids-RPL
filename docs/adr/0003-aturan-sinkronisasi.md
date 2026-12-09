# Aturan sinkronisasi: idempoten, skor tertinggi, remedial hanya dihapus latihan sesudahnya

Percobaan latihan dari banyak HP bersama dikirim per batch dan diidentifikasi oleh UUID buatan HP, sehingga pengiriman ulang tidak membuat duplikat. Skor bab adalah skor tertinggi dari semua percobaan. Karena itu, data yang terlambat sinkron hanya bisa menaikkan progres, tidak pernah menurunkannya. Dari sifat ini lahir dua keputusan yang menyimpang dari G1:

1. Server tidak memblokir asesmen ulang dengan alasan "masih ada data belum sinkron". Server memang tidak bisa melihat antrean di HP lain. Sebagai gantinya, HP menampilkan banner antrean tertunda dan dasbor guru menampilkan waktu sinkron terakhir per perangkat.
2. Penanda remedial hanya dihapus oleh percobaan tuntas yang `waktu_kerja_asli`-nya **sesudah** penanda dipasang. Jadi latihan yang dikerjakan sebelum asesmen tetapi baru tersinkron sesudahnya tidak menghapus remedial. Kami menerima risiko jam HP dimanipulasi.

Aturan waktu yang sama dipakai saat wali mencabut izin TBM: percobaan di HP relawan yang dikerjakan sebelum waktu pencabutan tetap diterima, kemudian profil anak dihapus dari HP relawan.
