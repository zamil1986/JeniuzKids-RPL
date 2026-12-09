# 40 — Irisan: Token Sesi Asesmen dan sesi asesmen ulang di server

Status: ready-for-agent
Blocked by: 24, 15
Fase: F3 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.6 butir 1–3, §8 `asesmen.buatToken/masukSesi/kirimJawaban/tinjauanSesi`; ADR-0005; REQ-F07; AT-14

## Yang dibangun
- `buatToken(idSiswa)`, khusus guru, untuk siswa berstatus `SIAP_ASESMEN_ULANG` (selain itu 422). Token 4 digit acak yang unik di antara token aktif rombel itu, berlaku 60 menit, dan dipakai sekali.
- `masukSesi(token)`, khusus Perangkat Kelas dari rombel yang sama (rombel lain → 403):
  - token kedaluwarsa atau sudah terpakai → 422;
  - 5 kali salah → terkunci 60 dtk;
  - respons berisi nama panggilan dan soal asesmen ulang untuk semua bab di level aktif, **tanpa kunci jawaban**;
  - status sesi menjadi `DIKERJAKAN`.
- `kirimJawaban` mengubah status sesi menjadi `DIKIRIM`.
- `tinjauanSesi` (guru) mengembalikan skor per bab sementara, memakai domain.
- Sesi kedaluwarsa ditandai `KEDALUWARSA`. Waktu dihitung dari jam server yang dioper ke domain.
- Wali dan TBM memanggil endpoint ini → 403.

## Kriteria penerimaan
- [ ] AT-14: token kedaluwarsa atau terpakai → 422; perangkat dari rombel lain → 403; respons `masukSesi` tidak memuat kunci.
- [ ] Siswa yang tidak `SIAP_ASESMEN_ULANG` → `buatToken` 422.
- [ ] Perangkat Kelas memanggil endpoint rapor atau daftar siswa → 403 (bagian dari AT-9).
