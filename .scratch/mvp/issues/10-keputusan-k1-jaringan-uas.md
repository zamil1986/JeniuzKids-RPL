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
- [x] ADR baru ada di `docs/adr/`, dan ADR-0008 diberi catatan "digantikan sebagian".
- [x] PRD §1, §4, dan §13 #6 tidak lagi menyebut "demo G2" maupun hosting HTTPS publik.
- [x] Ada keputusan tertulis cara HP menemukan alamat server (alamat dimasukkan manual di layar login atau lewat konfigurasi build).

## Comments

**Keputusan (2026-12-09, sesi grilling): lihat [ADR-0012](../../../docs/adr/0012-demo-uas-jaringan-lokal-tanpa-internet.md).**
- Demo UAS, tanpa hosting publik. `docker compose` di laptop; port terbuka di `0.0.0.0` sehingga JeniuzKids Sekolah bisa dibuka dari peramban laptop maupun HP.
- Topologi: hotspot satu HP anggota dengan data seluler mati; laptop dan HP demo tersambung ke hotspot itu.
- APK memakai HTTP polos: `base-config cleartextTrafficPermitted="true"`, satu APK, tanpa flavor. Pembatasan ke "alamat LAN" tidak mungkin karena `network_security_config` tidak menerima rentang IP. Cleartext wajib dihapus sebelum dipakai di luar demo.
- Alamat server: nilai bawaan dari `--dart-define=ALAMAT_SERVER`, ditambah tautan "Ganti alamat server" di layar login yang selalu tampil. IP laptop dibaca saat gladi lalu diisi lewat tautan itu.
- Tiket 29 dan 46 sudah diselaraskan.
