# 11 — Keputusan K-2: jejak perubahan status keanggotaan dan anonimisasi

Status: ready-for-human
Blocked by: —
Fase: Keputusan · Spec: ../spec.md
Pemilik (usulan): Tim
Rujukan: roadmap §1 & §7 K-2; PRD §7, §5.11

## Yang dibangun
Pilih salah satu cara mencatat **siapa dan kapan** status keanggotaan diubah (Lulus/Pindah) dan **siapa** yang menjalankan anonimisasi:
- (a) tabel log baru, yaitu tabel ke-12; butuh ADR serta pembaruan PRD §7 dan §12;
- (b) kolom `keanggotaan_diubah_oleh`, `keanggotaan_diubah_pada`, dan `dianonimkan_oleh` di tabel `siswa`.

Rekomendasi: (b), karena lebih murah dan tetap memenuhi brief.

## Kriteria penerimaan
- [x] Keputusan tercatat. Bila (a), ADR baru dibuat.
- [x] PRD §7 (DDL) dan bila perlu `CONTEXT.md` diperbarui.

## Answer

Dipilih **(a)**, sebagai tabel ke-12 `jejak_perubahan` ([ADR-0011](../../../docs/adr/0011-jejak-perubahan-tabel-ke-12.md)). Diputuskan lewat `/grill-with-docs`, 2026-12-09.

Rekomendasi tiket semula, yaitu (b), ditulis dengan anggapan status keanggotaan hanya berubah sekali. Ternyata tim memutuskan guru boleh mengembalikan siswa ke `AKTIF` selama siswa itu belum dianonimkan. Status bisa berubah berkali-kali, sehingga kolom di `siswa` akan kehilangan salah tandai yang sudah dikoreksi.

Keputusan turunan:
1. Kembali ke `AKTIF` tunduk pada kuota 28 (→ 422). Setelah anonimisasi, status keanggotaan terkunci (→ 422).
2. Kolom `jejak_perubahan`: `id_siswa`, `jenis_perubahan` (`AKTIF`/`LULUS`/`PINDAH`/`ANONIMISASI`), `id_pengguna_pelaku`, dan `waktu`. Tabel hanya menerima INSERT, dalam transaksi yang sama dengan perubahan di `siswa`.
3. Peran pelaku (`ANONIMISASI` oleh Kepala Sekolah, jenis lain oleh Guru Kelas) divalidasi di `packages/domain`, bukan CHECK SQL.
4. Lingkupnya hanya status keanggotaan dan anonimisasi. Tidak ada kolom alasan.
5. Layar 5 menampilkan satu baris dari jejak terakhir pada panel Lulus/Pindah.
6. Sinkronisasi tetap menilai status keanggotaan **saat sinkron**. Jejak hanya untuk audit.

Diperbarui: `CONTEXT.md` (Status Keanggotaan, Jejak Perubahan), PRD §5.11, §7, §8, §9, §10, §11 AT-1/AT-15, §12 #34, §13 #4, roadmap, serta tiket 19, 22, 24, 30, dan 44.
