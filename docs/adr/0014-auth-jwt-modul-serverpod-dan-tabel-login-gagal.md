# Auth: JWT dari modul auth Serverpod, `pengguna.id` = id AuthUser, dan tabel login gagal

Status: diterima (2026-12-09). Melengkapi [ADR-0008](0008-flutter-serverpod-semua-dart.md) dan PRD §5.14, §8.

ADR-0008 memilih IdP custom (username/no. HP + kata sandi, bcrypt cost 12) dengan token JWT dari token manager Serverpod. Token manager JWT Serverpod 4 ada di modul `serverpod_auth_core`. Modul ini punya tabel akun sendiri (`serverpod_auth_core_user`, token refresh, profil), dan token refresh punya foreign key ke `serverpod_auth_core_user`. Jadi setiap akun JeniuzKids wajib punya AuthUser.

## Keputusan

- **Hanya `serverpod_auth_core`**, tanpa IdP bawaan (email, Google). Login ditulis sendiri di `akun.login`: bcrypt cost 12 (paket `bcrypt`, dijalankan di isolate lain), lalu `AuthServices.instance.tokenManager.issueToken`. Klien memperbarui token lewat `refreshJwtTokens` bawaan modul. Token akses berlaku 10 menit, token refresh 14 hari.
- **`pengguna.id` sama dengan id AuthUser.** `buatAkun` membuat AuthUser lalu baris `pengguna` dengan id yang sama, dalam satu transaksi. Peran, nama, dan status aktif tetap hanya di `pengguna` (PRD §7). AuthUser hanya jangkar token.
- **Satu `Scope` per peran**, bernama `Peran.kode` (`GURU_KELAS`, `ORANG_TUA`, `RELAWAN_TBM`, `KEPALA_SEKOLAH`, `PERANGKAT_KELAS`), ditanam di token. Endpoint **tidak** memakai `requiredScopes` Serverpod, karena galatnya bukan `GalatJeniuzKids`. Endpoint memanggil `pastikanPeran` (hanya membaca token) atau `identitasPengguna` (juga membaca `pengguna`, menolak akun nonaktif, dan mengembalikan `id_rombel_perangkat`). Keduanya melempar `ERR_UNAUTHORIZED_ROLE` (403).
- **Login gagal disimpan di tabel `login_gagal`** (satu baris per gagal, kunci username yang dinormalkan; tidak memakai kata "percobaan" agar tidak tertukar dengan Percobaan Latihan). Tabel ini infrastruktur akun, sama seperti tabel modul auth, dan tidak termasuk 12 tabel PRD §7. Aturannya tetap `PembatasPercobaan.loginServer` di `packages/domain`. Pemeriksaan batas sampai pencatatan hasil berjalan dalam satu transaksi dengan `pg_advisory_xact_lock` per username, sehingga tebakan serentak tidak bisa melewati batas. Baris dihapus saat login berhasil, dan baris username mana pun yang lebih tua dari jendela + jeda (30 menit) dibuang setiap ada login.
- **`Pengguna` adalah model `serverOnly`**, sehingga `password_hash` tidak pernah ada di `jeniuzkids_client`. Klien menerima `HasilLogin { token, peran, namaLengkap, idRombelPerangkat }`.
- Username tidak dikenal, kata sandi salah, dan akun nonaktif sama-sama `ERR_LOGIN_GAGAL` (403). Username tidak dikenal tetap menjalankan bcrypt terhadap hash pembanding, agar lama jawabannya sama.

## Consequences

- Kunci JWT dan pepper token refresh dibaca dari `SERVERPOD_PASSWORD_jwtHmacSha512PrivateKey` dan `SERVERPOD_PASSWORD_jwtRefreshTokenHashPepper`, diisi dari `.env` (`JWT_HMAC_SHA512_KEY`, `JWT_REFRESH_TOKEN_PEPPER`). Server tidak menyala tanpa keduanya.
- Test server memasang layanan auth sendiri (`pasangLayananAuthUji`), karena `withServerpod` tidak menjalankan `run()`.
- bcrypt hanya membaca 72 byte pertama kata sandi. Batas atas panjang kata sandi belum ada.
- Peran di token berlaku sampai token akses kedaluwarsa. Endpoint yang harus menolak akun nonaktif seketika memakai `identitasPengguna`.

## Considered Options

- **Kolom gagal-login di `pengguna`:** ditolak. Username yang tidak terdaftar tidak bisa dibatasi, dan `pengguna` bergeser dari DDL PRD.
- **Pembatas bawaan modul auth:** ditolak, karena aturan pembatasan harus satu dengan `packages/domain` (CLAUDE.md).
- **`requiredScopes` Serverpod:** ditolak, karena galatnya tidak bisa diberi kode `ERR_UNAUTHORIZED_ROLE`.
