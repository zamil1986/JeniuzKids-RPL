# 08 — README root

Status: ready-for-agent
Blocked by: 04, 05, 07
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Nadine Berliana Haty Imany

## Yang dibangun
Kerangka README berbahasa Indonesia yang ramah pembaca awam. Istilahnya mengikuti `CONTEXT.md`: JeniuzKids, JeniuzKids Sekolah, rombel, level, skor. Isinya:
- deskripsi singkat produk dan dua permukaannya;
- stack (rujuk ADR-0008);
- prasyarat: Flutter 3.47.x, Docker, dan (untuk dokumen) Node dan PlantUML;
- cara menjalankan dari nol: `dart pub get`, salin `.env.example`, `docker compose up -d`, `./periksa`;
- bagian "Akun demo" dengan catatan bahwa isinya diisi oleh F2 (seed SD Negeri Jlarem 1);
- tautan ke `docs/prd.md`, `CONTEXT.md`, `docs/adr/`, `docs/roadmap.md`, `diagram/`, dan PDF gate di `docs/`;
- tempat tautan video demo yang diisi di F7.

## Kriteria penerimaan
- [x] Semua perintah di README benar-benar berjalan di repo hasil tiket 02–07.
- [x] Tidak ada data pribadi anggota selain nama dan peran yang sudah ada di PRD.
- [x] Tidak memakai "admin", "kelas" (untuk rombel), atau "nilai" (untuk skor).
