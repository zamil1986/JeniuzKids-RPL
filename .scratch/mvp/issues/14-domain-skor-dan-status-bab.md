# 14 — Domain: skor percobaan, Skor Bab, Bab Tuntas, dan penghapusan remedial

Status: ready-for-agent
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.3, §5.4, §5.7 (butir terakhir); ADR-0002, ADR-0003; AT-5 (90 vs 80), AT-11, AT-12

## Yang dibangun
Fungsi murni:
- skor percobaan dari jumlah jawaban benar per jumlah soal;
- "terapkan percobaan latihan ke status bab". Input: status bab lama, skor, `waktu_kerja_asli`, dan ambang lulus bab. Hasilnya status bab baru:
  - Skor Bab memakai high-water mark;
  - ketuntasan dan sumber tuntas diperbarui;
  - penanda remedial hanya hilang bila percobaannya tuntas **dan** `waktu_kerja_asli` sesudah waktu penanda dipasang;
- penentuan Bab Tuntas sesuai §5.4: tidak sedang remedial, **dan** Skor Bab ≥ ambang **atau** skor asesmen terakhir ≥ 80.

Status bab dimodelkan sebagai value object yang mencerminkan kolom `status_bab_siswa`.

## Kriteria penerimaan
- [ ] Percobaan 80 lalu 90 (urutan bebas) → Skor Bab 90.
- [ ] Remedial dipasang Selasa. Percobaan skor 90 dari hari Senin → remedial tetap. Percobaan dari hari Rabu → remedial hilang dan bab tuntas (sumber LATIHAN).
- [ ] Bab yang tidak pernah dilatih, dengan skor asesmen 85 → tuntas (sumber ASESMEN).
- [ ] Invarian: remedial dan tuntas tidak pernah bernilai benar bersamaan.
