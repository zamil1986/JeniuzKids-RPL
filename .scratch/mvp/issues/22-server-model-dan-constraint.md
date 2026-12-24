# 22 — Model 12 tabel, constraint SQL tangan, dan `GalatJeniuzKids`

Status: done (7abe8b2)
Blocked by: 21, 11
Fase: F2 Server inti · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §7 (DDL target), §8 (Galat); ADR-0002, ADR-0005, ADR-0008, ADR-0011

## Yang dibangun
- Model `.spy.yaml` untuk 12 tabel PRD §7 dengan id `UuidValue`, termasuk `jejak_perubahan` (K-2, ADR-0011).
- Di `migration.sql`, tulis tangan semua CHECK, constraint lintas kolom (`chk_asesmen_awal_level`, `chk_anonim`, `chk_remedial`, `chk_remedial_waktu`, `chk_jenis`, `chk_override_bercatatan`, `chk_perangkat_rombel`, `chk_bab_peruntukan`, CHECK `jenis_perubahan`), dan partial unique index `uq_token_aktif`.
- Data tetap `level_pembelajaran` (3 baris).
- Exception terserialisasi `GalatJeniuzKids { kode, kategori, pesan }`, dengan pemetaan dari kode galat domain (tiket 13).
- `riwayat_latihan` dan `jejak_perubahan` tidak pernah di-UPDATE atau DELETE oleh kode aplikasi.

## Kriteria penerimaan
- [x] Test DB langsung: INSERT ilegal ditolak oleh setiap constraint di atas (satu kasus per constraint).
- [x] Dua token aktif yang sama di satu rombel ditolak; token yang sama di rombel lain diizinkan.
- [x] Migrasi bisa dijalankan dari DB kosong.

## Comments

- Penyesuaian skema untuk Serverpod dicatat di ADR-0013: PK selalu kolom `id` UUID, kode level dijaga CHECK (bukan FK), `status_bab_siswa` memakai unique index sebagai ganti PK gabungan, dan tipe kolom mengikuti Serverpod.
- SQL tangan bersumber dari `jeniuzkids_server/migrations/sql_tangan.sql`. Setelah `serverpod create-migration`, WAJIB jalankan `dart run tool/sql_tangan.dart`, karena DB kosong dibangun dari `definition.sql` terbaru.
- Server mencatat `Missing Index "uq_token_aktif"` saat menyala. Ini diharapkan.
- Untuk tiket 23: `Pengguna.passwordHash` masih ikut ke `jeniuzkids_client`. `scope=serverOnly` mewajibkan field nullable, jadi putuskan saat auth dibangun (DTO atau model serverOnly).
