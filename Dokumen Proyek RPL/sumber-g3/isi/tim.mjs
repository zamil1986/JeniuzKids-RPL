// SATU-SATUNYA berkas (selain hasil-manual.json) yang diisi tim. Isian kosong tampil sebagai [ISI …] di dokumen.
// Jangan mengarang: temuan inspeksi, hasil uji, dan keluaran AI yang ditolak harus benar-benar terjadi.

export const dokumen = { versi: '0.95 (draf)', tanggal: '31 Desember 2026' }; // ganti ke 1.0 dan tanggal unggah saat final

// Ubah ke true setelah keempat anggota setuju bahwa pembagian kerja dan peran di dokumen ini sesuai kenyataan.
export const pembagianDisetujui = false;

// Temuan dosen pada Review G2: ['temuan', 'tindak lanjut', 'lokasi']
export const reviewG2 = [];

export const lingkungan = {
  hpA: '', // mis. 'Samsung A05, Android 14, RAM 4 GB'
  hpB: '',
};

export const inspeksi = {
  tanggal: '', // mis. '1 Januari 2027'
  commit: '', // commit yang diperiksa
  // ['lokasi (berkas:baris)', 'deskripsi', 'kritis|mayor|minor|saran', 'tindakan', 'terbuka|ditutup (commit)', 'penemu']
  temuan: [],
};

// Cacat dari GitHub Issues (Tabel 8.4, metrik 3). null = belum dihitung.
export const cacat = {
  tanggal: '31 Desember 2026', kritisMayorTerbuka: 1, total: 2,
  catatan: 'cacat mayor yang terbuka adalah issue #2 (teks bacaan tidak tampil di asesmen ulang). Perbaikannya sudah masuk `main` lewat PR #4, tetapi issue baru ditutup setelah TC-018 dan TC-034 lulus di HP.',
};

// Hasil CI di `main` untuk metrik 4.
export const ci = 'pada 31 Desember 2026 (commit 6d54c0d) semua job CI di `main` lulus: `periksa`, `basis-data`, dan `apk`.';
export const ciHijau = true;

// Keluaran AI yang benar-benar ditolak atau dikoreksi anggota saat meninjau G3: [keluaran, alasan, yang kami lakukan]
export const penolakanAI = {
  'Muhammad Zamil': null,
  'Naylla Aura Prastica': null,
  'In Sola Scriptura': null,
  'Nadine Berliana Haty Imany': null,
};
