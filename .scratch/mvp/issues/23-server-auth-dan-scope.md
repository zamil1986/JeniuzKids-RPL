# 23 — Auth: IdP username/no. HP, bcrypt 12, JWT, 429, dan Scope lima peran

Status: done (6d512c4)
Blocked by: 22, 19, 20
Fase: F2 Server inti · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §3, §5.14, §8 `akun.login`; ADR-0008; REQ-N02

## Yang dibangun
- `akun.login(username, kataSandi)` memakai IdP custom: bcrypt cost 12, JWT dari token manager Serverpod, dan mengembalikan peran.
- Login dibatasi 5 kali gagal per akun per 15 menit → 429, memakai pembatas dari tiket 20 dengan state di DB.
- Satu `Scope` per peran: `GURU_KELAS`, `ORANG_TUA`, `RELAWAN_TBM`, `KEPALA_SEKOLAH`, `PERANGKAT_KELAS`. Sediakan helper agar endpoint bisa menyatakan peran yang diizinkan, serta helper untuk mengambil identitas pengguna dan `id_rombel_perangkat`.
- Kata sandi < 8 karakter ditolak saat akun dibuat.

## Kriteria penerimaan
- [x] Login benar → token dan peran; salah ke-6 dalam 15 menit → 429.
- [x] Endpoint uji hanya untuk guru: dipanggil dengan token wali → 403 `ERR_UNAUTHORIZED_ROLE`.
- [x] Hash yang tersimpan adalah bcrypt cost 12.

## Comments

- Keputusan auth dicatat di ADR-0014: hanya modul `serverpod_auth_core` (JWT, endpoint `refreshJwtTokens`), `pengguna.id` = id AuthUser, `Pengguna` jadi model `serverOnly` (hash tidak ikut ke klien), login gagal di tabel `login_gagal` dengan advisory lock per username.
- Helper: `buatAkun` dan `login` (`lib/src/akun/akun.dart`), `scopePeran`, `pastikanPeran`, dan `identitasPengguna` (`lib/src/akun/peran.dart`). Kode galat baru: `ERR_LOGIN_GAGAL` (403).
- "Endpoint uji hanya untuk guru" diuji lewat `pastikanPeran` dengan sesi yang membawa JWT wali hasil login sungguhan, bukan endpoint uji, agar tidak ada endpoint uji di klien hasil generate. Endpoint khusus guru yang pertama (tiket 30) sebaiknya punya test tingkat panggilan dengan token wali → 403.
- `.env` butuh `JWT_HMAC_SHA512_KEY` dan `JWT_REFRESH_TOKEN_PEPPER` (lihat `.env.example`). Tanpa keduanya server dan `./periksa` tidak jalan.
