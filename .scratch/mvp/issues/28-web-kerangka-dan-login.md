# 28 — Kerangka JeniuzKids Sekolah (`apps/web`) dan login

Status: ready-for-agent
Blocked by: 23, 03
Fase: F5 JeniuzKids Sekolah · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §9 Layar 0 (versi web), §4; ADR-0008

## Yang dibangun
- Flutter web di workspace dengan Riverpod dan `jeniuzkids_client`, memakai tema register Pendamping dari `packages/tampilan`.
- Layar login: username/no. HP dan kata sandi, dengan pesan galat ramah untuk 403, 422, dan 429.
- Setelah login, navigasi menuju Dasbor Guru (Layar 3) atau Dasbor Kepala Sekolah (Layar 5). Untuk sementara kedua layar masih kosong.
- Akun peran lain ditolak dengan pesan "Akun ini dipakai di aplikasi JeniuzKids di HP".
- Logout tersedia, dan tata letak responsif untuk lebar HP.

## Kriteria penerimaan
- [ ] Uji widget: login guru → Layar 3; login wali → pesan penolakan.
- [ ] Tidak ada warna atau ukuran yang ditulis langsung di widget.
- [ ] `./periksa` hijau.
