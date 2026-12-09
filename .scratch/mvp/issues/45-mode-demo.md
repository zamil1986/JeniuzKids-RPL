# 45 — Mode Demo di server, JeniuzKids, dan JeniuzKids Sekolah

Status: ready-for-agent
Blocked by: 37, 42, 44
Fase: F7 · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §4 (Mode Demo), §8 `demo.resetDataDemo`; CLAUDE.md (hanya bila `DEMO_MODE=true`)

## Yang dibangun
- `demo.resetDataDemo()` memanggil fungsi seed dari tiket 24. Bila `DEMO_MODE` bukan `true`, endpoint tidak terdaftar atau menolak.
- **JeniuzKids:**
  - pengalih peran Wali / Relawan TBM / Perangkat Kelas yang selalu melakukan **login sungguhan** ke akun seed;
  - toggle Offline yang memutus semua panggilan server dari aplikasi;
  - tombol Reset Data Demo.
- **JeniuzKids Sekolah:** pengalih Guru Kelas / Kepala Sekolah dan tombol Reset Data Demo.
- Semua kontrol demo tidak tampil bila flag mati.

## Kriteria penerimaan
- [ ] `DEMO_MODE=false` → reset ditolak, dan kontrol demo tidak tampil (uji widget untuk kedua app).
- [ ] Toggle Offline → latihan tetap jalan, sinkronisasi tidak memanggil server, dan banner tertunda tampil.
- [ ] Reset → Budi kembali ke 80% dan percobaan Bab 9 tertunda di HP demo bisa dibuat ulang.
