# 34 — Irisan: Ganti Profil Anak offline dengan PIN (Layar 0 HP)

Status: ready-for-agent
Blocked by: 33, 20
Fase: F4 · Spec: ../spec.md
Pemilik (usulan): In Sola Scriptura
Rujukan: PRD §5.10, §9 Layar 0; ADR-0004; REQ-N03, N04

## Yang dibangun
- Bottom sheet "Ganti Profil Anak" yang berfungsi 100% offline.
- Kartu avatar besar berisi avatar hewan dan inisial, misalnya "Budi — Kelas I-A — Level 1".
- Numpad PIN besar dengan target sentuh ≥ 64 dp. Verifikasi PIN memakai domain; setelah 5 kali salah ada jeda 30 dtk dengan hitung mundur statis, tanpa kedip.
- Antrean dan riwayat setiap profil terpisah.

## Kriteria penerimaan
- [ ] Uji widget/integrasi offline: PIN Budi 1234 membuka profil Budi; 5 kali salah → tombol nonaktif selama 30 dtk.
- [ ] Antrean Siti tidak terlihat dari profil Budi.
- [ ] Target sentuh ≥ 64 dp, dan kontras memakai token `tampilan`.
