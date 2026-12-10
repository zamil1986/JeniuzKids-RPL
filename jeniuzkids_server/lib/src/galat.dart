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

/// 429 `ERR_TERLALU_BANYAK_PERCOBAAN` dengan pesan yang menyebut apa yang
/// salah dan lama jeda [pembatas] (PRD §5.6, §5.10, §5.14).
GalatJeniuzKids galatTerlaluBanyakPercobaan(PembatasPercobaan pembatas) {
  final apa = switch (pembatas) {
    PembatasPercobaan.tokenPerangkatKelas => 'token yang salah',
    PembatasPercobaan.pinProfil => 'PIN yang salah',
    _ => 'percobaan masuk',
  };
  return galatDari(
    KodeGalat.terlaluBanyakPercobaan,
    pesan:
        'Terlalu banyak $apa. Tunggu ${_lamaJeda(pembatas.jeda)}, '
        'lalu coba lagi.',
  );
}

String _lamaJeda(Duration jeda) => jeda.inSeconds % 60 == 0
    ? '${jeda.inMinutes} menit'
    : '${jeda.inSeconds} detik';

/// Isi [Berhasil], atau lempar `GalatJeniuzKids` untuk [Gagal].
T isiAtauLempar<T>(HasilDomain<T> hasil) => switch (hasil) {
  Berhasil(:final isi) => isi,
  Gagal(:final kode) => throw galatDari(kode),
};

/// Pesan bawaan yang tampil ke pengguna, dalam bahasa yang ramah warga desa.
String _pesanBawaan(KodeGalat kode) => switch (kode) {
  KodeGalat.unauthorizedRole => 'Akun Anda tidak bisa membuka bagian ini.',
  KodeGalat.tidakBerhak => 'Anda tidak berhak melihat atau mengubah data ini.',
  KodeGalat.loginGagal =>
    'Nama pengguna atau kata sandi salah. Periksa lalu coba lagi.',
  KodeGalat.prerequisiteNotMet =>
    'Langkah ini belum bisa dilakukan. Selesaikan langkah sebelumnya dulu.',
  KodeGalat.clinicalTermForbidden =>
    'Catatan memuat istilah diagnosis. Ganti dengan uraian kemampuan anak.',
  KodeGalat.observasiWajib => 'Isi dulu ketiga penilaian membaca lisan.',
  KodeGalat.catatanPedagogisWajib =>
    'Level yang dipilih berbeda dari saran sistem. Tulis catatan alasannya.',
  KodeGalat.pemahamanIsiKurang =>
    'Bab Literasi butuh paling sedikit 4 dari 10 soal pemahaman isi.',
  KodeGalat.jumlahSoalTidakSah =>
    'Satu bab berisi 10 soal latihan dan 2 sampai 3 soal asesmen ulang.',
  KodeGalat.audioWajib => 'Soal Level 1 wajib punya rekaman suara.',
  KodeGalat.berkasTerlaluBesar =>
    'Berkas terlalu besar. Rekaman suara paling besar 50 KB, gambar 30 KB.',
  KodeGalat.paketTerlaluBesar =>
    'Isi bab terlalu besar untuk diunduh. Kecilkan gambar atau rekaman suara.',
  KodeGalat.kuotaRombelPenuh =>
    'Rombel sudah penuh. Satu rombel paling banyak 28 siswa aktif.',
  KodeGalat.siswaDianonimkan =>
    'Data siswa ini sudah dianonimkan, jadi tidak bisa diubah lagi.',
  KodeGalat.kataSandiTerlaluPendek =>
    'Kata sandi terlalu pendek. Pakai paling sedikit 8 huruf atau angka.',
  KodeGalat.usernameTerpakai =>
    'Nama pengguna atau no. HP ini sudah dipakai akun lain. Pakai yang lain.',
  KodeGalat.nisnGanda =>
    'NISN ini sudah dipakai siswa lain. Periksa lagi nomornya.',
  KodeGalat.konfirmasiNamaTidakCocok =>
    'Nama yang diketik tidak sama dengan nama siswa. Periksa lalu ketik lagi.',
  KodeGalat.masukanTidakSah =>
    'Ada isian yang belum benar. Periksa lalu coba lagi.',
  KodeGalat.modeDemoMati => 'Mode Demo sedang tidak aktif di server ini.',
  KodeGalat.terlaluBanyakPercobaan =>
    'Terlalu banyak percobaan. Tunggu sebentar, lalu coba lagi.',
};
