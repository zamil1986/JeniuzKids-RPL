# 37 — Irisan: sinkronisasi di HP, banner, dan profil dicabut

Status: ready-for-agent
Blocked by: 35, 36
Fase: F4 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.8, §9 Layar 2; REQ-F06, N01; MD-02

## Yang dibangun
- Kirim antrean `TERTUNDA` per batch otomatis saat online, dan juga lewat tombol "Sinkronkan Sekarang".
- Item yang di-ack ditandai `DITERIMA`. Salinan status bab dan status belajar profil diperbarui dari `ringkasan_siswa`.
- Untuk setiap siswa di `profil_dicabut`: setelah item yang di-ack selesai, hapus profil dan antreannya, lalu tampilkan pemberitahuan netral "Profil Budi tidak lagi tersedia di perangkat ini".
- Banner antrean tertunda tampil selama masih ada antrean.
- Daftar bab di Layar 2 menampilkan kompetensi, Skor Bab, status tertunda/diterima, dan lencana Wajib Ulang, ditambah tombol "Dampingi Latihan".
- Jaringan yang putus di tengah sinkronisasi tidak menghilangkan percobaan.

## Kriteria penerimaan
- [ ] Uji integrasi dengan server palsu/uji: jaringan putus di tengah batch → kirim ulang → 0 percobaan hilang dan 0 duplikat.
- [ ] Profil yang dicabut terhapus dari drift beserta antreannya.
- [ ] Banner hilang setelah semua item di-ack.
