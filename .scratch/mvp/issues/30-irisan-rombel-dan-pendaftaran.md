# 30 — Irisan: rombel, pendaftaran siswa, kuota, dan status keanggotaan

Status: ready-for-agent
Blocked by: 24, 28, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany
Rujukan: PRD §5.1, §5.11 (bagian guru), §8 `rombelPdp.*`, §9 Layar 3; REQ-F01, D01, D05; AT-1

## Yang dibangun
**Server**
- `rombelPdp.buatRombel`, `daftarkanSiswa`, `ubahStatusKeanggotaan`, dan `buatPerangkatKelas`, khusus guru pengampu rombelnya.
- Pendaftaran tanpa email atau no. HP siswa. Siswa baru `BELUM_ASESMEN_AWAL`, tanpa level, persetujuan `MENUNGGU`, dengan PIN Profil di-hash.
- Pendaftaran juga membuat atau menautkan akun wali.
- Kuota dicek dengan fungsi domain dan CHECK DB.
- Jejak perubahan keanggotaan dicatat sesuai K-2.

**Web (Layar 3 dasar)**
- Header "26 / 28 siswa aktif".
- Daftar siswa dengan tab filter Semua | Belum Asesmen Awal | Level 1 | Level 2 | Level 3.
- Form Daftarkan Siswa.
- Ubah status menjadi Lulus/Pindah.
- Tombol Perangkat Kelas untuk membuat akun.

## Kriteria penerimaan
- [ ] AT-1 lulus: tanpa email → `BELUM_ASESMEN_AWAL`; siswa aktif ke-29 → 422; siswa `LULUS` tidak dihitung kuota.
- [ ] Guru rombel lain → 403.
- [ ] Siswa Kelas III bisa berada di Level 1 (REQ-D01, dibuktikan dengan data seed).
