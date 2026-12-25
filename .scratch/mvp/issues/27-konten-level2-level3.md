# 27 — Konten draf Level 2 dan Level 3

Status: done (abcbcd3)
Blocked by: 25
Fase: F6 Konten seed · Spec: ../spec.md
Pemilik (usulan): Nadine (Literasi), In Sola (Numerasi)
Rujukan: PRD §10; roadmap RSK-04 (minimal 10 bab per level)

## Yang dibangun
Konten draf untuk 10 bab Level 2 dan 10 bab Level 3, masing-masing 5 Literasi dan 5 Numerasi, dengan 10 soal latihan dan 3 soal asesmen ulang per bab. Tingkat kesulitan mengikuti Jenjang B1–B3 dan C. Audio tidak wajib di level ini.

## Kriteria penerimaan
- [x] Validator lulus.
- [x] Semua item memuat `draf: true`.
- [x] Seed memuat Level 2 dan Level 3, sehingga Siti punya paket Level 2.

## Comments

**Selesai (abcbcd3):** 20 berkas bab di `konten/level_2` dan `konten/level_3`; validator: 30 bab sah. Seed memuat 300 soal latihan dan 90 soal asesmen ulang. "Paket" Siti baru berupa materi di DB; endpoint unduh paket ada di tiket 33. Level 2 diperlakukan sebagai satu pita B1–B3 (belum berjenjang B1→B3 antarbab). Bab Literasi Level 3 memakai `DEKODE_KATA` juga untuk arti kata dan kata dasar.
