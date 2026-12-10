# 40 — Irisan: Token Sesi Asesmen dan sesi asesmen ulang di server

Status: done (1bb6b22)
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
- [x] AT-14: token kedaluwarsa atau terpakai → 422; perangkat dari rombel lain → 403; respons `masukSesi` tidak memuat kunci.
- [x] Siswa yang tidak `SIAP_ASESMEN_ULANG` → `buatToken` 422.
- [x] Perangkat Kelas memanggil endpoint rapor atau daftar siswa → 403 (bagian dari AT-9).

## Comments

- Aturan sesi ada di `packages/domain/lib/src/sesi_asesmen.dart`: `StatusSesi`, `masaBerlakuTokenSesi` (60 menit), `statusSesiPada` (sesi `MENUNGGU`/`DIKERJAKAN` yang mencapai `kedaluwarsa_pada` → `KEDALUWARSA`), `periksaBuatTokenSesi`, `masukSesiAsesmen`, dan `kirimJawabanSesi`. Skor per bab di `tinjauanSesi` memakai `skorAsesmenBab` dari tiket 17 (soal tanpa jawaban dihitung salah).
- Batas 60 menit berlaku sampai jawaban dikirim: `kirimJawaban` setelah `kedaluwarsa_pada` → 422 dan sesi menjadi `KEDALUWARSA`. Dengan begitu token tidak memegang `uq_token_aktif` selamanya bila perangkat tidak pernah mengirim.
- Sesi lewat waktu ditandai `KEDALUWARSA` saat dibaca (`buatToken`/`masukSesi` di rombel itu, atau `kirimJawaban`/`tinjauanSesi` untuk sesi itu), tanpa job terjadwal.
- `buatToken` untuk siswa yang masih punya token `MENUNGGU` menandai token lama `KEDALUWARSA`, sehingga satu siswa paling banyak punya satu token yang belum dipakai. Token dipilih acak (`Random.secure`) di antara angka yang tidak dipakai token aktif rombel, di bawah advisory lock per rombel.
- Guru hanya bisa `buatToken`/`tinjauanSesi` untuk siswa di rombel yang ia pegang (`rombel.id_guru_wali`); selain itu 403 `ERR_TIDAK_BERHAK`. Siswa atau sesi yang tidak ada juga 403.
- Kunci 5×/60 dtk ditegakkan di server per Perangkat Kelas lewat tabel infrastruktur baru `token_sesi_gagal` (serverOnly, pola sama dengan `login_gagal`, ADR-0014) dan `PembatasPercobaan.tokenPerangkatKelas`. Setiap penolakan `masukSesi` (token tidak dikenal, kedaluwarsa, terpakai, atau milik rombel lain) dihitung gagal, dan token yang diterima mengosongkan catatan. Saat terkunci: 429 `ERR_TERLALU_BANYAK_PERCOBAAN`. Pesan bawaannya masih menyebut 15 menit (login), jadi layar tiket 41 sebaiknya memakai teks hitung mundurnya sendiri.
- Token yang tidak dikenal di rombel perangkat → 422; token aktif milik rombel lain → 403 (AT-14).
- `kirimJawaban` hanya diterima dari Perangkat Kelas yang membuka sesi itu (403). Jawaban harus untuk soal sesi itu, satu per soal, dan berisi A/B/C; selain itu 422 `ERR_PREREQUISITE_NOT_MET`.
- `tinjauanSesi` selalu mengembalikan status sesi (untuk polling di tiket 42), dengan `skorPerBab` kosong sebelum `DIKIRIM`.
- Kriteria AT-9: endpoint rapor dan daftar siswa belum ada (tiket 30/43). Yang diuji di sini: Perangkat Kelas memanggil `tinjauanSesi` (skor) dan `buatToken` (data siswa) → 403 `ERR_UNAUTHORIZED_ROLE`. Endpoint rapor/daftar siswa nanti cukup memanggil `identitasPengguna`/`pastikanPeran` tanpa `Peran.perangkatKelas`; tiket pemiliknya perlu menambah test 403 untuk perangkat.
- (perbaikan review gelombang-1) **Keputusan pengguna: jawaban telat diterima.** Batas 60 menit token hanya membatasi `masukSesi`. Sesi yang sudah `DIKERJAKAN` tidak kedaluwarsa, jadi `kirimJawaban` sesudah `kedaluwarsa_pada` tetap diterima dan sesi menjadi `DIKIRIM`. Token `MENUNGGU` yang tidak pernah dimasukkan tetap menjadi `KEDALUWARSA`. Butir di atas tentang `kirimJawaban` setelah `kedaluwarsa_pada` → 422 tidak berlaku lagi. Akibatnya, sesi `DIKERJAKAN` yang tidak pernah dikirim tetap memegang angka tokennya di `uq_token_aktif` rombel itu; `buatToken` memilih angka lain. PRD §5.6 butir 1 diperjelas.
