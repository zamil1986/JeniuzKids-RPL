# Jejak Perubahan sebagai tabel ke-12 yang hanya menerima INSERT

Brief mewajibkan perubahan status penting tercatat lengkap dengan siapa dan kapan. Ada dua hal yang belum punya catatan: perubahan Status Keanggotaan (Lulus/Pindah) dan pelaku Anonimisasi (keputusan K-2). Guru boleh mengembalikan siswa ke Aktif selama siswa itu belum dianonimkan, karena salah tekan pasti terjadi. Akibatnya, status keanggotaan satu siswa bisa berubah berkali-kali. Kolom `diubah_oleh`/`diubah_pada` di `siswa` hanya menyimpan perubahan terakhir. Salah tandai yang kemudian dikoreksi, yaitu kejadian yang paling perlu dilacak, akan hilang. Karena itu kami menambah tabel `jejak_perubahan`. Tabel ini hanya menerima INSERT, sama seperti `riwayat_latihan`. Setiap baris berisi siswa, jenis perubahan (`AKTIF`/`LULUS`/`PINDAH`/`ANONIMISASI`), pelaku, dan waktu, dan ditulis dalam transaksi yang sama dengan perubahan di `siswa`. Skema bertambah dari 11 menjadi 12 tabel.

## Consequences

- `siswa.status_keanggotaan` dan `siswa.dianonimkan_pada` tetap menyimpan keadaan sekarang, dipakai untuk kuota dan `chk_anonim`. `jejak_perubahan` hanya catatan audit dan tidak dibaca aturan bisnis. Sinkronisasi menilai status keanggotaan saat sinkron, bukan status pada `waktu_kerja_asli`.
- Aturan bahwa `ANONIMISASI` hanya untuk Kepala Sekolah dan jenis lain hanya untuk Guru Kelas butuh data dari `pengguna`. Aturan ini divalidasi di `packages/domain` dan tidak ditulis sebagai CHECK SQL.
- Mengembalikan siswa ke Aktif tunduk pada kuota 28 yang sama dengan pendaftaran. Tanpa itu, kuota bisa ditembus dengan menandai siswa Pindah lalu mengembalikannya.
- Jejak tidak memuat alasan perubahan (minimalisasi data, REQ-D06). Jejak juga tidak memuat identitas siswa selain `id_siswa`, sehingga tetap utuh setelah anonimisasi.
