// SATU-SATUNYA berkas (selain hasil-manual.json) yang diisi tim. Isian kosong tampil sebagai [ISI …] di dokumen.
// Jangan mengarang: temuan inspeksi, hasil uji, dan keluaran AI yang ditolak harus benar-benar terjadi.

export const dokumen = { versi: '0.9 (draf)', tanggal: '25 Desember 2026' }; // ganti ke 1.0 dan tanggal unggah saat final

// Ubah ke true setelah keempat anggota setuju bahwa pembagian kerja dan peran di dokumen ini sesuai kenyataan.
export const pembagianDisetujui = false;

// Temuan dosen pada Review G2: ['temuan', 'tindak lanjut', 'lokasi']
export const reviewG2 = [];

export const lingkungan = {
  hpA: '', // mis. 'Samsung A05, Android 14, RAM 4 GB'
  hpB: '',
};

export const inspeksi = {
  tanggal: '', // mis. '28 Desember 2026, 19.00–20.15'
  commit: '', // commit yang diperiksa
  // ['lokasi (berkas:baris)', 'deskripsi', 'kritis|mayor|minor|saran', 'tindakan', 'terbuka|ditutup (commit)', 'penemu']
  temuan: [],
};

// Cacat dari GitHub Issues (Tabel 8.4, metrik 3). null = belum dihitung.
export const cacat = { tanggal: '', kritisMayorTerbuka: null, total: null };

// Hasil CI di `main` untuk metrik 4.
export const ci = 'Pada 25 Desember 2026 (commit d5f5982) job `basis-data` dan `apk` hijau, tetapi job `periksa` pada percobaan pertama dihentikan karena melewati batas 20 menit. Uji server lalu dibagi menjadi beberapa bagian di commit d99cd10. Metrik ini baru terpenuhi setelah CI commit itu hijau di `main`.';
export const ciHijau = false;

// Keluaran AI yang benar-benar ditolak atau dikoreksi anggota saat meninjau G3: [keluaran, alasan, yang kami lakukan]
export const penolakanAI = {
  'Muhammad Zamil': null,
  'Naylla Aura Prastica': null,
  'In Sola Scriptura': null,
  'Nadine Berliana Haty Imany': null,
};
