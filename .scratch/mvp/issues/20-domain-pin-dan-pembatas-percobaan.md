# 20 — Domain: hash PIN PBKDF2 dan pembatas percobaan

Status: ready-for-agent
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.6 butir 2 (token 5×/60 dtk), §5.10 (PIN 5×/30 dtk), §5.14 (login 5×/15 mnt); ADR-0004; REQ-N04

## Yang dibangun
- Hash PIN Profil memakai PBKDF2-SHA256 dengan salt per siswa (paket kriptografi Dart murni, yang juga jalan di Flutter Android). Ada fungsi verifikasi dengan perbandingan waktu-konstan. Jumlah iterasi dipilih agar verifikasi di HP murah tetap ≤ 3 dtk dan dicatat sebagai konstanta.
- Satu pembatas percobaan murni yang menerima waktu sebagai argumen: setelah N kali gagal, tolak sampai jeda berakhir. Pembatas ini dipakai untuk PIN (5 kali, 30 dtk), token Perangkat Kelas (5 kali, 60 dtk), dan login server (5 kali per 15 menit).

## Kriteria penerimaan
- [ ] PIN yang benar lolos verifikasi; PIN yang salah gagal; salt berbeda menghasilkan hash berbeda.
- [ ] Gagal ke-5 pada t=0 → ditolak pada t=29 dtk, diizinkan pada t=30 dtk (PIN).
- [ ] Login: 5 gagal dalam 15 menit → percobaan berikutnya ditolak dengan kategori 429 sampai jendela berakhir.
