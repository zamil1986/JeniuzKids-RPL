# 45 — Mode Demo di server, JeniuzKids, dan JeniuzKids Sekolah

Status: ready-for-agent
Blocked by: 37, 42, 44
Fase: F7 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §4 (Mode Demo), §8 `demo.resetDataDemo`; CLAUDE.md (hanya bila `DEMO_MODE=true`)

## Yang dibangun
- `demo.resetDataDemo()` memanggil fungsi seed dari tiket 24. Bila `DEMO_MODE` bukan `true`, endpoint tidak terdaftar atau menolak.
- **JeniuzKids:**
  - pengalih peran Wali / Relawan TBM / Perangkat Kelas yang selalu melakukan **login sungguhan** ke akun seed;
  - toggle Offline yang memutus semua panggilan server dari aplikasi;
  - tombol Reset Data Demo.
- **JeniuzKids Sekolah:** pengalih Guru Kelas / Kepala Sekolah dan tombol Reset Data Demo.
- Semua kontrol demo tidak tampil bila flag mati.

## Kriteria penerimaan
- [x] `DEMO_MODE=false` → reset ditolak, dan kontrol demo tidak tampil (uji widget untuk kedua app).
- [x] Toggle Offline → latihan tetap jalan, sinkronisasi tidak memanggil server, dan banner tertunda tampil.
- [x] Reset → Budi kembali ke 80% dan percobaan Bab 9 tertunda di HP demo bisa dibuat ulang.

## Comments

- (gelombang-2) Bukti: server `jeniuzkids_server/test/integration/mode_demo_test.dart` (flag mati → `ERR_MODE_DEMO_MATI` 403 untuk guru/kepsek/wali dan data tak tersentuh; tanpa login ditolak; Reset → Budi 80% `BERLATIH`, token lama ditolak, percobaan Bab 9 skor 90 diterima ulang → 90% `SIAP_ASESMEN_ULANG`). JeniuzKids `apps/mobile/test/mode_demo_test.dart`, JeniuzKids Sekolah `apps/web/test/mode_demo_test.dart` (flag mati → panel tidak tampil di login dan semua dasbor; pengalih peran login dengan username/sandi seed; Reset dengan konfirmasi; 360x640 tanpa overflow).
- Endpoint `demo.resetDataDemo` selalu terdaftar dan menolak sendiri bila `DEMO_MODE` lingkungan server bukan persis `true`. Peran apa pun yang login boleh me-reset (PRD §8). Reset memanggil `pulihkanSeedJlarem` sehingga semua id dan akun auth berganti.
- Flag di kedua app adalah `--dart-define=DEMO_MODE=true` saat build (bukan dibaca dari server). Job `apk` CI kini membangun dengan flag ini karena APK CI adalah APK demo UAS; README (Membangun APK, persiapan demo, bagian Mode Demo) dan `.env.example` diselaraskan; PRD §4 diperbarui.
- HP: toggle Offline membungkus klien HTTP Serverpod (`KlienPemutus`), jadi semua RPC (sinkron, login, paket, rapor, Perangkat Kelas) gagal seperti mode pesawat; `tersambungProvider` ikut false. Tidak disimpan: aplikasi yang dibuka ulang kembali online. Uji Offline menyimpan latihan lewat `simpananLatihanProvider` (seam Layar 1), bukan dengan mengetuk soal.
- HP: Reset hanya tampil saat sudah masuk (endpoint butuh login). Data HP (profil, antrean termasuk yang tertunda, paket + berkasnya, PIN gagal) dan sesi hanya dihapus bila server berhasil; lalu kembali ke login dengan pesan. Pengalih peran mengganti sesi hanya bila login berhasil, dan membersihkan sisa sandi Perangkat Kelas. Di Layar 6 panel dibuka lewat tombol "Mode Demo" di bilah atas (lembar bawah), tanpa melemahkan logout bersandi saat flag mati.
- Diperbaiki: di build demo, klien Serverpod lama menutup klien HTTP bersama saat "Ganti alamat server", sehingga semua panggilan sesudahnya gagal. Kini `httpServerProvider` pemilik klien itu (uji di `mode_demo_test.dart`).
- (gelombang-2) Keputusan koordinator: K4, kode `ERR_MODE_DEMO_MATI` (403) dipakai untuk penolakan Reset.
- Reset dari perangkat lain (mis. laptop): HP mencatat id akun terakhir per username (`PenyimpananLokal.idAkun`). Bila username yang sama masuk dengan id baru, seed server sudah dipulihkan dan `kosongkanDataHp` menghapus profil, antrean, paket, dan PIN gagal (uji "Reset dari perangkat lain" di `apps/mobile/test/mode_demo_test.dart`). Kriteria 3 terbukti untuk HP yang menekan Reset dan untuk HP lain sesudah keluar-masuk. Reset dari HP bertoken mati menampilkan pesan untuk keluar lalu masuk lagi.
- Belum dicoba di HP/peramban sungguhan.

