# 23 — Auth: IdP username/no. HP, bcrypt 12, JWT, 429, dan Scope lima peran

Status: ready-for-agent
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
- [ ] Login benar → token dan peran; salah ke-6 dalam 15 menit → 429.
- [ ] Endpoint uji hanya untuk guru: dipanggil dengan token wali → 403 `ERR_UNAUTHORIZED_ROLE`.
- [ ] Hash yang tersimpan adalah bcrypt cost 12.
