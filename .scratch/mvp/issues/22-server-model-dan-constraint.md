# 22 — Model 12 tabel, constraint SQL tangan, dan `GalatJeniuzKids`

Status: ready-for-agent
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
- [ ] Test DB langsung: INSERT ilegal ditolak oleh setiap constraint di atas (satu kasus per constraint).
- [ ] Dua token aktif yang sama di satu rombel ditolak; token yang sama di rombel lain diizinkan.
- [ ] Migrasi bisa dijalankan dari DB kosong.
