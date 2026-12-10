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
- [x] Uji widget: alur token → soal → kirim berhasil memanggil `kirimJawaban`.
- [x] Skor tidak pernah tampil di layar.
- [x] Target sentuh ≥ 64 dp.

## Comments

- (gelombang-2) Keputusan koordinator: K2, audio dikirim lewat RPC `ByteData` per berkas. `asesmen.audioSoal(idSesi, idSoal)` hanya untuk Perangkat Kelas yang membuka sesi itu, selama sesi `DIKERJAKAN`, dan hanya untuk soal asesmen ulang di level yang diuji (PRD §8).
- Uji widget ada di `apps/mobile/test/perangkat_kelas_test.dart` (server dan pemutar audio palsu). Uji itu memeriksa ukuran semua tombol dan tidak adanya skor di setiap tahap.
- Jeda 60 detik dicatat di HP (`gagal_token_perangkat`), jadi tetap benar setelah aplikasi dibuka ulang. Balasan 429 dari server juga mengunci numpad 60 detik. Kegagalan jaringan tidak dihitung sebagai token salah.
- `kirimJawaban` kini menerima kiriman ulang dengan jawaban yang sama untuk sesi yang sudah `DIKIRIM`. Tanpa itu, balasan yang hilang di jaringan membuat kiriman ulang ditolak 422 walau jawabannya sudah tersimpan. Jawaban yang berbeda tetap 422.
- Jawaban yang sedang dikerjakan hanya ada di memori: aman saat jaringan putus, hilang bila aplikasi ditutup atau logout (token sekali pakai; guru membuat token baru).
- Belum dibuktikan: audio di HP Android sungguhan. Pembungkus `audioplayers` hanya dianalisis; uji memakai pemutar palsu.
- Celah: ilustrasi soal asesmen ulang (`urlIlustrasi`) tidak ditampilkan, karena belum ada RPC yang mengirimnya ke Perangkat Kelas. Konten seed tidak punya ilustrasi.
