# 09 — Langkah manusia: repo publik, proteksi `main`, commit anggota

Status: ready-for-human
Blocked by: 06, 08
Fase: F0 Fondasi repo · Spec: ../spec.md
Pemilik (usulan): Nadine (koordinator) + semua anggota

## Yang dikerjakan koordinator
1. Cek ulang bahwa sumber G1/G2 yang akan di-commit tidak memuat data pribadi orang nyata (RSK-06, K-6).
2. Buat commit pertama, buat repo GitHub **publik**, lalu push `main`.
3. Pastikan CI hijau di `main`, termasuk job `periksa` dan `basis-data`.
4. Aktifkan proteksi `main`: PR wajib, satu reviewer, dan status `periksa` serta `basis-data` wajib hijau.
5. Setiap anggota (Nadine, Naylla, In Sola, Zamil) membuat minimal satu commit lewat PR atas nama sendiri.

## Kriteria penerimaan (= definisi selesai F0)
- [ ] CI hijau di `main`.
- [ ] `git shortlog -sn` menampilkan keempat anggota.
