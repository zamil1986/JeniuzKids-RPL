# 10 — Keputusan K-1: demo UAS di jaringan lokal tanpa internet

Status: ready-for-human
Blocked by: —
Fase: Keputusan · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: roadmap §1 & §7 K-1; PRD §1, §4, §13 #6; ADR-0008

## Yang dibangun
Tulis ADR baru yang mengganti asumsi "demo G2 + satu instance HTTPS" menjadi:
- demo dilakukan saat UAS di perangkat kelompok;
- server dan JeniuzKids Sekolah berjalan dengan `docker compose` di laptop;
- HP Android tersambung lewat hotspot atau Wi-Fi lokal tanpa internet.

ADR itu juga harus memutuskan cara APK menjangkau server di LAN: izinkan cleartext HTTP hanya untuk alamat LAN, atau pakai sertifikat lokal. Perbarui PRD §1, §4, dan §13 #6 dalam perubahan yang sama.

## Kriteria penerimaan
- [ ] ADR baru ada di `docs/adr/`, dan ADR-0008 diberi catatan "digantikan sebagian".
- [ ] PRD §1, §4, dan §13 #6 tidak lagi menyebut "demo G2" maupun hosting HTTPS publik.
- [ ] Ada keputusan tertulis cara HP menemukan alamat server (alamat dimasukkan manual di layar login atau lewat konfigurasi build).
