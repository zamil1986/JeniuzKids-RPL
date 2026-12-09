# 29 — Kerangka JeniuzKids (`apps/mobile`), drift, dan login per peran

Status: ready-for-agent
Blocked by: 23, 03, 10
Fase: F4 JeniuzKids · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §4, §4.1, §9 Layar 0; ADR-0008; keputusan K-1

## Yang dibangun
- Flutter Android di workspace dengan Riverpod dan `jeniuzkids_client`.
- Database drift `jeniuzkids_offline_db` dengan tabel `profil_anak`, `paket_level`, dan `antrean_latihan` sesuai PRD §4.1.
- Login dewasa dengan alamat server sesuai keputusan K-1.
- Sesi disimpan, sehingga aplikasi tetap terbuka offline setelah pernah login.
- Navigasi menurut peran: Wali/TBM ke Dasbor Pendamping (Layar 2, masih kosong); Perangkat Kelas terkunci di Layar 6 (masih kosong, tanpa jalan keluar selain logout bersandi).
- Tema register Pendamping, kecuali Layar 1 dan Layar 6 yang memakai register Anak.

## Kriteria penerimaan
- [ ] Test drift: skema tiga tabel bisa dibuat dan dibaca.
- [ ] Uji widget: peran `PERANGKAT_KELAS` tidak bisa membuka layar lain.
- [ ] APK debug bisa dibangun.
