# 46 — APK rilis dan jalur jaringan lokal untuk UAS

Status: ready-for-agent
Blocked by: 10, 37, 41
Fase: F7 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: roadmap F7, RSK-03; keputusan K-1

## Yang dibangun
- Build APK rilis yang menjangkau server di laptop lewat HTTP polos sesuai K-1 (ADR-0012). Hanya ada satu APK; cleartext diizinkan untuk semua alamat karena `network_security_config` tidak mendukung rentang IP.
- `docker compose` membuka port di `0.0.0.0`.
- JeniuzKids Sekolah di-build dan disajikan oleh `docker compose`.
- README ditambah bagian "Menjalankan demo UAS tanpa internet": urutan menyalakan hotspot HP (data seluler mati), sambungkan laptop dan HP demo, jalankan compose, baca IP laptop, isi lewat "Ganti alamat server", lalu akun demo.

## Kriteria penerimaan
- [ ] Uji asap: tanpa internet, laptop dan HP tersambung ke hotspot HP, lalu login wali, sinkron, dan Dasbor Guru di peramban HP menampilkan hasilnya.
- [ ] Langkah-langkah di README sudah dicoba oleh anggota lain.
