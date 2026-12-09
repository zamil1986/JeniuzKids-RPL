# JeniuzKids — aturan kerja untuk agen

Produk ini dulu bernama CeRiMut. CeRiMut kini hanya nama kelompok dan nama di dokumen G1.

Baca sebelum mengubah apa pun:
- `CONTEXT.md`: glosarium. Pakai istilahnya di kode, UI, dan diskusi. Jangan mencampur "kelas", "rombel", dan "level". Pakai "skor", bukan "nilai", kecuali untuk Nilai Total asesmen.
- `docs/prd.md`: aturan bisnis, skema, API, dan acceptance test. Sumber kebenarannya adalah PRD ini, bukan dokumen G1. Penyimpangan dari G1 tercatat di §12.
- `packages/tampilan/assets/maskot/README.md`: maskot kapibara dan logo JeniuzKids (rujukan desain, masih draf). Baca sebelum membuat layar, splash, ikon aplikasi, atau ilustrasi.
- `docs/adr/`: keputusan yang sengaja tidak lazim. Jangan "memperbaikinya" tanpa ADR baru. Stack dan susunan proyek ada di ADR-0008.

Susunan produk (ADR-0008):
- Semua bagian ditulis dalam Dart dalam satu pub workspace: `jeniuzkids_server` (Serverpod + PostgreSQL 16), `jeniuzkids_client`, `apps/mobile`, `apps/web`, `packages/domain`, `packages/tampilan`. Nama teknis memakai `jeniuzkids`.
- **JeniuzKids** (`apps/mobile`, Flutter Android, satu APK): Ganti Profil Anak, Latihan Anak, Dasbor Wali/TBM, Perangkat Kelas. Wajib berjalan offline (drift).
- **JeniuzKids Sekolah** (`apps/web`, Flutter web): layar Guru Kelas dan Kepala Sekolah. Selalu online.
- Tidak ada peran admin. Peran tetap lima: Guru Kelas, Wali, Relawan TBM, Kepala Sekolah, Perangkat Kelas.
- State management memakai Riverpod.

Aturan tetap:
- Aturan bisnis (progres, status bab, status belajar, nilai total, rekomendasi level, validasi istilah klinis) hanya boleh ada sebagai fungsi murni Dart di `packages/domain`: tanpa Serverpod, DB, jaringan, atau `DateTime.now()` (waktu dioper sebagai argumen). Server, JeniuzKids, dan JeniuzKids Sekolah memanggil fungsi yang sama.
- `riwayat_latihan` hanya INSERT. Status bab disimpan di `status_bab_siswa`.
- Tidak boleh ada microservice, message broker, video streaming, leaderboard, email/no. HP siswa, maupun istilah diagnosis klinis.
- Semua nilai visual berasal dari `packages/tampilan`. Jangan menulis warna atau ukuran langsung di widget.
- Semua teks UI berbahasa Indonesia yang ramah warga desa. Layar anak: target sentuh ≥ 64 dp, kontras ≥ 4,5:1, tanpa animasi berkedip.
- Konten seed buatan AI (termasuk file audio) wajib ditandai `draf: true`.
- Fitur Mode Demo hanya aktif bila `DEMO_MODE=true`.
- Saat istilah domain baru muncul atau definisinya berubah, perbarui `CONTEXT.md` dalam perubahan yang sama.

## Agent skills

### Issue tracker

Issues and specs live as local markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `CONTEXT.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
