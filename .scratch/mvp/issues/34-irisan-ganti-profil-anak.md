# 34 — Irisan: Ganti Profil Anak offline dengan PIN (Layar 0 HP)

Status: ready-for-agent
Blocked by: 33, 20
Fase: F4 · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura
Rujukan: PRD §5.10, §9 Layar 0; ADR-0004; REQ-N03, N04

## Yang dibangun
- Bottom sheet "Ganti Profil Anak" yang berfungsi 100% offline.
- Kartu avatar besar berisi avatar hewan dan inisial, misalnya "Budi — Kelas I-A — Level 1".
- Numpad PIN besar dengan target sentuh ≥ 64 dp. Verifikasi PIN memakai domain; setelah 5 kali salah ada jeda 30 dtk dengan hitung mundur statis, tanpa kedip.
- Antrean dan riwayat setiap profil terpisah.

## Kriteria penerimaan
- [x] Uji widget/integrasi offline: PIN Budi 1234 membuka profil Budi; 5 kali salah → tombol nonaktif selama 30 dtk.
- [x] Antrean Siti tidak terlihat dari profil Budi.
- [x] Target sentuh ≥ 64 dp, dan kontras memakai token `tampilan`.

## Comments

- Uji: HP `apps/mobile/test/ganti_profil_anak_test.dart` (semua kriteria, HP tanpa jaringan; hash PIN asli dari domain `hashPin`); tampilan `packages/tampilan/test/tema_test.dart` (`avatarUntuk`).
- Pintu masuk: tombol "Ganti Profil Anak" di Layar 2 (`lib/layar/dasbor/tombol_ganti_profil.dart`) membuka bottom sheet register Anak (`lib/layar/ganti_profil/lembar_ganti_profil.dart`). PIN benar → `idProfilAktifProvider` (`lib/keadaan/profil_anak_aktif.dart`) dan `aplikasi.dart` menampilkan Layar 1 (`lib/layar/layar_latihan_anak.dart`). Layar 1 baru berisi sapaan, keterangan profil, jumlah antrean tertunda profil itu, "Ganti Teman", dan "Selesai, kembalikan ke pendamping"; peta bab dan soal untuk tiket 35. Profil aktif hanya di memori: menutup aplikasi kembali ke Layar 2.
- Isolasi: `antreanProfilAktifProvider` menyaring `antrean_latihan` dengan id pendamping yang masuk DAN id siswa profil aktif. Tiket 35 membaca dan menulis antrean lewat profil aktif ini.
- Jeda PIN per siswa di tabel drift `pin_gagal` (`lib/data/simpanan_pin_gagal.dart`), sehingga tetap berlaku setelah aplikasi dibuka ulang (diuji). Hitung mundur berupa teks yang berganti tiap detik, tanpa animasi. PIN benar mengosongkan riwayat.
- Keputusan implementer: profil yang belum asesmen awal (Andi) tampil di daftar dengan keterangan "Bisa berlatih setelah asesmen awal dari guru." tetapi tidak bisa dipilih, karena belum punya level untuk dilatih (PRD tidak mengatur).
- Avatar diturunkan tetap dari id siswa lewat `avatarUntuk(idSiswa)` di `packages/tampilan` (jumlah kode karakter mod 12), karena skema tidak menyimpan pilihan avatar.
- `verifikasiPin` dijalankan lewat `pemeriksaPinProvider` (default `Isolate.run`); uji widget menggantinya dengan pemanggilan langsung. Waktu ≤ 3 dtk di HP murah belum diukur di perangkat sungguhan.
