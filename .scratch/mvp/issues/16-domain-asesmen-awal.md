# 16 — Domain: skor asesmen awal, rekomendasi level, dan override bercatatan

Status: ready-for-agent
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.2; REQ-F02; AT-2

## Yang dibangun
- `skor_awal = 0,4 × rata-rata 3 indikator Observasi Lisan + 0,6 × skor diagnostik`, lalu dibulatkan.
- Rekomendasi level: < 55 → Level 1; 55–79,99 → Level 2; ≥ 80 → Level 3.
- Validasi pengesahan: level yang dipilih berbeda dari rekomendasi tanpa catatan pedagogis → galat 422. Catatan juga melewati validator istilah klinis dari tiket 19, jadi fungsi ini memanggilnya.

## Kriteria penerimaan
- [ ] 70/60/65 dan diagnostik 50 → 56,00 → Level 2.
- [ ] Batas: 54,99 → Level 1; 55,00 → Level 2; 79,995 → Level 3 (setelah pembulatan).
- [ ] Memilih Level 1 tanpa catatan → 422; dengan catatan → sah.
