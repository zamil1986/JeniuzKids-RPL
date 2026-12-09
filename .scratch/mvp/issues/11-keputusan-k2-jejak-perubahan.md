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
- [ ] Keputusan tercatat. Bila (a), ADR baru dibuat.
- [ ] PRD §7 (DDL) dan bila perlu `CONTEXT.md` diperbarui.
