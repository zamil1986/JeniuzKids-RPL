# 42 — Irisan: pengesahan asesmen ulang (Layar 4 bagian ulang)

Status: ready-for-agent
Blocked by: 40, 17, 31
Fase: F3+F5 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.6 butir 4–6, §5.7, §8.2; REQ-F08, D04, D07; AT-7, AT-8, AT-10, AT-11

## Yang dibangun
**Server**
- `asesmen.sahkanAsesmenUlang(idSesi, observasi?, catatan?)`:
  - prasyarat: sesi `DIKIRIM` dan siswa `SIAP_ASESMEN_ULANG`; selain itu `ERR_PREREQUISITE_NOT_MET`;
  - evaluasi dengan domain (tiket 17);
  - dalam satu transaksi: tulis `riwayat_asesmen`, perbarui `status_bab_siswa` dan `siswa`, lalu ubah sesi menjadi `DISAHKAN`;
  - kalau naik level, siapkan status bab untuk level baru;
  - respons sesuai §8.2.

**Web (Layar 4, asesmen ulang)**
- Tombol Buat Token dari Layar 3 membuka layar ini.
- Token tampil besar beserta hitung mundur 60 menit, dan status sesi Menunggu → Dikerjakan → Dikirim diperbarui lewat polling.
- Observasi lisan (khusus Level 1), rincian skor per bab, dan Nilai Total.
- Catatan pedagogis dengan validator klinis langsung.
- Tombol pengesahan yang sesuai hasil.

## Kriteria penerimaan
- [ ] AT-7: 85,00 → Level 1 ke Level 2, progres 0, gagal beruntun 0; lulus di Level 3 → `LULUS_FASE`.
- [ ] AT-8: Bab 1 = 90 dan Bab 2 = 55 → 72,50, hanya Bab 2 remedial, progres turun.
- [ ] AT-10: catatan "Disleksia" → 422; gagal ke-3 berturut → Perlu Pendampingan Khusus.
- [ ] AT-11: Bab 10 belum pernah dilatih dengan skor 85 → tuntas (sumber `ASESMEN`).
- [ ] Level 1 tanpa observasi → `ERR_OBSERVASI_WAJIB`.
