# 26 — Audio soal Level 1 dari TTS

Status: ready-for-agent
Blocked by: 12, 25
Fase: F6 Konten seed · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura
Rujukan: PRD §5.13, §10; ADR-0008; keputusan K-5

## Yang dibangun
Skrip yang membuat berkas audio MP3 (mono, 32 kbps, 22,05 kHz) untuk setiap soal Level 1 (latihan, asesmen ulang, dan diagnostik) dari `teks_audio_prompt` dengan MMS-TTS `facebook/mms-tts-ind` (keputusan K-5, lihat tiket 12). Tambahkan berkas lisensi audio yang mencatat sumber model dan lisensi CC-BY-NC-4.0 beserta atribusinya. Audio ditandai `draf: true`, misalnya lewat manifest. Seed (tiket 24) memasukkan audio ke penyimpanan server dan mengisi `url_audio_prompt`.

## Kriteria penerimaan
- [ ] Setiap soal Level 1 punya audio ≤ 50 KB, dan validator lulus.
- [ ] Semua paket bab Level 1 ≤ 1.536 KB.
- [ ] Skrip bisa dijalankan ulang dan hanya membuat audio yang belum ada.
