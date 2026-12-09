// Pemetaan langkah activity diagram (Gambar 6.12) ke pesan di sequence diagram: dasar pemeriksaan Sequence ↔ Activity.
// [potongan teks langkah, awalan berkas sequence, operasi yang harus ada di sequence itu]
export const langkahAktivitas = [
  ['Unduh Paket Offline', '6-8-', 'paketOffline'],
  ['Ketik PIN Profil', '6-8-', 'bukaDengan'],
  ['Percobaan masuk\\nAntrean Tertunda', '6-8-', 'simpan'],
  ['Sinkronkan saat ada sinyal', '6-9-', 'kirimLatihanBatch'],
  ['Periksa tiap item', '6-9-', 'periksa'],
  ['hitung ulang Progres Level', '6-9-', 'hitungUlangStatus'],
  ['Buat Token Sesi Asesmen', '6-10-', 'buatToken'],
  ['Ketik token di Perangkat Kelas', '6-10-', 'masukSesi'],
  ['tanpa kunci jawaban', '6-10-', 'tanpaKunci'],
  ['Kerjakan soal, kirim jawaban', '6-10-', 'kirimJawaban'],
  ['dan catatan; sahkan', '6-11-', 'sahkanAsesmenUlang'],
  ['Hitung Nilai Total dan keputusan', '6-11-', 'nilaiTotal'],
  ['(Level 3 → Lulus Fase)', '6-11-', 'berikutnya'],
  ['Pasang Remedial Bab', '6-11-', 'tandaiRemedial'],
];
