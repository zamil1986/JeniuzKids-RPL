# 46 — APK rilis dan jalur jaringan lokal untuk UAS

Status: ready-for-agent
Blocked by: 10, 37, 41
Fase: F7 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: roadmap F7, RSK-03; keputusan K-1

## Yang dibangun
- Build APK rilis yang bisa menjangkau server di laptop lewat hotspot atau Wi-Fi lokal sesuai K-1. Bila memakai cleartext, izinnya terbatas pada alamat LAN.
- JeniuzKids Sekolah di-build dan disajikan oleh `docker compose`.
- README ditambah bagian "Menjalankan demo UAS tanpa internet": urutan menyalakan laptop, hotspot, alamat server di HP, dan akun demo.

## Kriteria penerimaan
- [ ] Uji asap: di laptop tanpa internet, HP tersambung ke hotspot laptop, lalu login wali, sinkron, dan Dasbor Guru di peramban HP menampilkan hasilnya.
- [ ] Langkah-langkah di README sudah dicoba oleh anggota lain.
