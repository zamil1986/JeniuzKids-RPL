# 25 — Format konten seed, validator, dan konten draf Level 1

Status: ready-for-agent
Blocked by: 19
Fase: F6 Konten seed · Spec: ../spec.md
Pemilik (usulan): Nadine (Literasi), In Sola (Numerasi)
Rujukan: PRD §5.3, §5.13, §10; roadmap F6; CLAUDE.md (draf: true)

## Yang dibangun
- Format berkas konten (mis. YAML/JSON per bab) dengan field:
  - level, kompetensi, nomor urut, judul, teks bacaan, ambang;
  - 10 soal latihan dan 3 soal asesmen ulang, masing-masing dengan jenis, pertanyaan, `teks_audio_prompt`, opsi A/B/C, kunci, dan ilustrasi opsional;
  - `draf: true`.
- 15 soal diagnostik asesmen awal dalam berkas terpisah.
- Perintah validasi yang memakai fungsi domain dari tiket 19 dan ikut dijalankan oleh `./periksa`.
- Konten draf **Level 1**: 5 bab Literasi dan 5 bab Numerasi, ditambah 15 soal diagnostik. Bahasanya ramah anak desa, tanpa istilah klinis, dan tanpa nama orang nyata.

## Kriteria penerimaan
- [ ] Validator lulus untuk seluruh konten Level 1.
- [ ] Semua item memuat `draf: true`.
- [ ] Bab Literasi memenuhi aturan 40% `PEMAHAMAN_ISI`.
