/// Pemetaan galat domain ke exception terserialisasi `GalatJeniuzKids`
/// (PRD §8). Endpoint melempar galat bisnis hanya lewat fungsi di sini.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

import 'generated/protocol.dart';

/// `GalatJeniuzKids` untuk [kode]. [pesan] menggantikan pesan bawaan bila
/// endpoint punya keterangan yang lebih tepat.
GalatJeniuzKids galatDari(KodeGalat kode, {String? pesan}) => GalatJeniuzKids(
  kode: kode.kode,
  kategori: kode.kategori.angka,
  pesan: pesan ?? _pesanBawaan(kode),
);

/// Isi [Berhasil], atau lempar `GalatJeniuzKids` untuk [Gagal].
T isiAtauLempar<T>(HasilDomain<T> hasil) => switch (hasil) {
  Berhasil(:final isi) => isi,
  Gagal(:final kode) => throw galatDari(kode),
};

/// Pesan bawaan yang tampil ke pengguna, dalam bahasa yang ramah warga desa.
String _pesanBawaan(KodeGalat kode) => switch (kode) {
  KodeGalat.unauthorizedRole => 'Akun Anda tidak bisa membuka bagian ini.',
  KodeGalat.tidakBerhak => 'Anda tidak berhak melihat atau mengubah data ini.',
  KodeGalat.prerequisiteNotMet =>
    'Langkah ini belum bisa dilakukan. Selesaikan langkah sebelumnya dulu.',
  KodeGalat.clinicalTermForbidden =>
    'Catatan memuat istilah diagnosis. Ganti dengan uraian kemampuan anak.',
  KodeGalat.observasiWajib => 'Isi dulu penilaian membaca lisan untuk Level 1.',
  KodeGalat.terlaluBanyakPercobaan =>
    'Terlalu banyak percobaan masuk. Coba lagi 15 menit lagi.',
};
