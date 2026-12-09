# 15 — Domain: Progres Level dan state machine status belajar

Status: ready-for-agent
Blocked by: 14
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.4, §5.5; AT-6, AT-16; roadmap F1 butir 3 (sumber state machine G2)

## Yang dibangun
- Progres Level = jumlah Bab Tuntas dibagi jumlah bab di level aktif, dikali 100, lalu dibulatkan.
- Fungsi "hitung ulang status belajar" dari daftar status bab:
  - ada remedial → `REMEDIAL_BAB`;
  - progres ≥ 85,00 → `SIAP_ASESMEN_ULANG`;
  - selain itu → `BERLATIH`.
  - `BELUM_ASESMEN_AWAL` dan `LULUS_FASE` tidak pernah dihitung ulang.
- Transisi eksplisit:
  - pengesahan asesmen awal;
  - asesmen ulang lulus (Level 1/2 → level berikutnya dengan progres 0; Level 3 → `LULUS_FASE`);
  - asesmen ulang gagal.
  - Transisi terlarang mengembalikan galat domain, bukan melempar exception tak bertipe.
- Progres perkiraan di HP = status bab dari server ditambah antrean tertunda yang diterapkan dengan fungsi tiket 14.

## Kriteria penerimaan
- [ ] 8/10 → 80,00 → `BERLATIH`; 9/10 → 90,00 → `SIAP_ASESMEN_ULANG`.
- [ ] Ada 1 remedial dan 9 tuntas → `REMEDIAL_BAB`.
- [ ] Transisi asesmen ulang dari `BERLATIH` → galat `ERR_PREREQUISITE_NOT_MET`.
- [ ] Progres perkiraan: status bab Budi (8 tuntas) ditambah antrean Bab 9 skor 90 → 90,00.
