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
- [x] Uji integrasi dengan server palsu/uji: jaringan putus di tengah batch → kirim ulang → 0 percobaan hilang dan 0 duplikat.
- [x] Profil yang dicabut terhapus dari drift beserta antreannya.
- [x] Banner hilang setelah semua item di-ack.

## Comments

- (gelombang-2) Keputusan pengguna K6: item `ditolak[]` berstatus lokal `DITOLAK` dengan `kode_tolak`, tidak dihapus, tidak dikirim ulang, tidak dihitung di banner, dan diberi pemberitahuan netral tanpa kode galat ("1 percobaan tidak diterima server, jadi tidak dikirim lagi."). Profil di `profil_dicabut` dihapus beserta antreannya setelah semua batch dijawab.
- Keputusan implementasi: `id_perangkat` = `HP-` + 8 digit heksa pertama UUID v4 acak (mis. `HP-7C9E6679`), dibuat sekali dan disimpan di `PenyimpananLokal`. Pendek agar Dasbor Guru (tiket 39) bisa menampilkannya apa adanya tanpa label tambahan; peluang dua HP bertabrakan di satu sekolah sangat kecil (32 bit).
- Keputusan implementasi: batch berisi 100 percobaan (sekitar 25 KB, jauh di bawah batas 512 KB). Status lokal berubah hanya setelah respons batch itu diterima; galat jaringan menghentikan sinkronisasi, batch yang sudah dijawab tetap diterapkan, sisanya tetap `TERTUNDA` dan dikirim ulang dengan UUID yang sama.
- Keputusan implementasi: sinkron otomatis saat aplikasi dibuka dalam keadaan tersambung, saat HP baru tersambung, dan saat percobaan baru masuk antrean ketika tersambung. Kegagalan tidak diulang dalam loop; pemicu berikutnya atau tombol "Sinkronkan Sekarang" mencoba lagi. Dua permintaan serentak memakai satu pengiriman. Provider didengar di `aplikasi.dart` agar tetap hidup di Layar 1.
- `ringkasan_siswa.status_bab` (semua level) disalin utuh ke `profil_anak.status_bab`, beserta level aktif, status belajar, dan progres. Pemakai menyaring menurut bab paket level aktif, jadi bab level lain tidak berpengaruh.
- Daftar bab Layar 2 memakai `statusBabPerkiraan` domain (status server + antrean yang tidak ditolak), sama dengan Layar 1. "Dampingi Latihan" membuka lembar Ganti Profil Anak (PIN). Tambah `StatusJeniuzKids.diterima` (warna netral yang sudah ada, ikon centang).
- Bukti: `apps/mobile/test/pengirim_sinkron_test.dart` (jaringan putus di tengah batch dan sebelum sampai: 0 hilang, 0 duplikat; DITOLAK; ringkasan; profil dicabut; serentak) dan `apps/mobile/test/sinkronisasi_hp_test.dart` (banner, sinkron otomatis, pemberitahuan ditolak dan dicabut, daftar bab). Server palsu meniru aturan idempoten §8.1, tidak memakai server sungguhan.
- `rapor_wali_test.dart`: layar uji ditinggikan karena Layar 2 makin panjang.
