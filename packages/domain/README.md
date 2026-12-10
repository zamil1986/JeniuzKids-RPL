# jeniuzkids_domain

Paket Dart murni untuk aturan bisnis JeniuzKids: progres, status bab, status belajar, nilai total, rekomendasi level, dan validasi istilah klinis. Server (`jeniuzkids_server`), JeniuzKids (`apps/mobile`), dan JeniuzKids Sekolah (`apps/web`) memanggil fungsi yang sama dari sini. Keputusannya tercatat di [ADR-0008](../../docs/adr/0008-flutter-serverpod-semua-dart.md), dan aturannya bersumber dari [PRD](../../docs/prd.md).

Isi saat ini: tipe dasar (`Level`, `Kompetensi`, `StatusBelajar`, `SumberTuntas`, `StatusKeanggotaan`, `StatusPersetujuan`, `Peran`), kode galat `KodeGalat`, `bulatkanDuaDesimal`, serta status bab (`StatusBab`, `skorPercobaan`, `terapkanPercobaanLatihan`, `sumberKetuntasan`, `percobaanTuntas`, `ambangTuntasAsesmen`), akibat asesmen ulang gagal (`terapkanSkorAsesmenUlangGagal`, `perluPendampinganKhusus`, `ambangPendampinganKhusus`), Progres Level dan status belajar (`progresLevel`, `hitungUlangStatusBelajar`, `ambangSiapAsesmenUlang`, `progresPerkiraan`, `PercobaanTertunda`), serta transisi eksplisit (`sahkanAsesmenAwal`, `asesmenUlangLulus`, `asesmenUlangGagal`) yang mengembalikan `HasilDomain` (`Berhasil` atau `Gagal` berisi `KodeGalat`), bukan melempar exception. Ada juga hash PIN Profil (`hashPin`, `verifikasiPin`, PBKDF2-SHA256 `iterasiPbkdf2Pin`) dan `PembatasPercobaan` (PIN Profil, token Perangkat Kelas, login server). Validasi (`periksaIstilahKlinis`/`istilahKlinisDalam`, `periksaSoalBab`, `periksaMediaSoal`, `periksaUkuranPaket`, `periksaKuotaRombel`, `periksaUbahStatusKeanggotaan`, `periksaKataSandi`) juga mengembalikan `HasilDomain`. Aturan lainnya ditulis di F1 (tiket 16–18).

## Larangan

Sesuai [CLAUDE.md](../../CLAUDE.md), kode di paket ini:

- tidak bergantung pada Flutter, Serverpod, database, atau jaringan;
- tidak memanggil `DateTime.now()`: waktu dioper sebagai argumen;
- hanya berisi fungsi murni, sehingga hasilnya sama di server dan di perangkat yang offline.

Dependensi yang boleh hanya paket Dart murni: saat ini `pointycastle` untuk PBKDF2. `test` dan `lints` cukup sebagai dev dependency.
