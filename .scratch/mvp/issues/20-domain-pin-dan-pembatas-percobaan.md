# 20 — Domain: hash PIN PBKDF2 dan pembatas percobaan

Status: done (f49e0bc)
Blocked by: 13
Fase: F1 packages/domain · Spec: ../spec.md
Pemilik (usulan): Muhammad Zamil
Rujukan: PRD §5.6 butir 2 (token 5×/60 dtk), §5.10 (PIN 5×/30 dtk), §5.14 (login 5×/15 mnt); ADR-0004; REQ-N04

## Yang dibangun
- Hash PIN Profil memakai PBKDF2-SHA256 dengan salt per siswa (paket kriptografi Dart murni, yang juga jalan di Flutter Android). Ada fungsi verifikasi dengan perbandingan waktu-konstan. Jumlah iterasi dipilih agar verifikasi di HP murah tetap ≤ 3 dtk dan dicatat sebagai konstanta.
- Satu pembatas percobaan murni yang menerima waktu sebagai argumen: setelah N kali gagal, tolak sampai jeda berakhir. Pembatas ini dipakai untuk PIN (5 kali, 30 dtk), token Perangkat Kelas (5 kali, 60 dtk), dan login server (5 kali per 15 menit).

## Kriteria penerimaan
- [x] PIN yang benar lolos verifikasi; PIN yang salah gagal; salt berbeda menghasilkan hash berbeda.
- [x] Gagal ke-5 pada t=0 → ditolak pada t=29 dtk, diizinkan pada t=30 dtk (PIN).
- [x] Login: 5 gagal dalam 15 menit → percobaan berikutnya ditolak dengan kategori 429 sampai jendela berakhir.

## Comments

- PBKDF2 memakai `pointycastle` (Dart murni). `iterasiPbkdf2Pin = 20000`: ±0,2 dtk di laptop (AOT, ±100 rb iterasi/dtk), sehingga HP murah yang 5–10 kali lebih lambat tetap ≤ 3 dtk. Hash dan salt berupa heksadesimal; salt dibuat pemanggil (domain tidak menyentuh sumber acak).
- Keadaan `PembatasPercobaan` adalah daftar waktu gagal yang disimpan pemanggil; percobaan berhasil mengosongkannya. Login: jeda 15 menit dihitung dari gagal ke-5 di dalam jendela 15 menit.
- ADR-0004 masih menyebut WebCrypto; PRD §5.10 dan tiket ini memakai paket kriptografi Dart.
