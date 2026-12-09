# 31 — Irisan: asesmen awal dan pengesahan level (Layar 4 bagian awal)

Status: ready-for-agent
Blocked by: 30, 16, 19
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.2, §8 `asesmen.sahkanAsesmenAwal`, §9 Layar 4; REQ-F02, D02, D04, D07; AT-2, AT-10 (istilah klinis)

## Yang dibangun
**Server**
- Endpoint untuk mengambil soal diagnostik, khusus guru.
- `asesmen.sahkanAsesmenAwal(idSiswa, observasi, jawaban diagnostik, level dipilih, catatan, waktu_mulai)`:
  - menghitung dengan domain;
  - menulis `riwayat_asesmen` (`PENETAPAN_LEVEL_AWAL`, guru penguji tercatat);
  - menyiapkan `status_bab_siswa` untuk semua bab di level itu;
  - mengubah status menjadi `BERLATIH`.
- Hanya Guru Kelas pengampu yang boleh mengesahkan.

**Web (Layar 4, asesmen awal; nyaman di HP guru)**
- 3 slider observasi lisan dan soal diagnostik.
- Rekomendasi level tampil langsung saat guru mengisi.
- Pilihan level, dengan catatan wajib bila berbeda dari rekomendasi.
- Validator istilah klinis langsung memblokir tombol Sahkan.

## Kriteria penerimaan
- [ ] AT-2 (bagian pengesahan): 70/60/65 dan 50 → rekomendasi Level 2; sahkan → `BERLATIH`; memilih Level 1 tanpa catatan → 422.
- [ ] Catatan berisi "Disleksia" → 422 `ERR_CLINICAL_TERM_FORBIDDEN`.
- [ ] Wali atau kepala sekolah memanggil endpoint → 403.
