# 41 — Irisan: Perangkat Kelas (Layar 6)

Status: ready-for-agent
Blocked by: 29, 40, 20
Fase: F4 · Spec: ../spec.md
Pemilik (usulan): Naylla Aura Prastica
Rujukan: PRD §5.6 butir 2–3, §9 Layar 6; ADR-0005; REQ-F07, N02, N03

## Yang dibangun
- Numpad token besar (register Anak).
- Setelah 5 kali salah token: kunci 60 dtk dengan hitung mundur statis. Pembatas ini juga ditegakkan di server.
- Alurnya: "Halo, Budi! Siap mulai?" → soal satu per satu dengan audio → kirim → "Jawaban terkirim, kembalikan ke Bu Guru" → kembali ke numpad.
- Layar ini tidak pernah menampilkan daftar siswa atau skor.
- Perangkat harus online. Bila offline, tampilkan pesan yang jelas tanpa menghilangkan jawaban yang sedang dikerjakan.

## Kriteria penerimaan
- [ ] Uji widget: alur token → soal → kirim berhasil memanggil `kirimJawaban`.
- [ ] Skor tidak pernah tampil di layar.
- [ ] Target sentuh ≥ 64 dp.
