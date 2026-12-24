/// Penolakan isian formulir dan data ganda dengan pesan yang tepat.
library;

import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:serverpod/serverpod.dart';

import '../galat.dart';

/// Isi [hasil], atau 422 dengan [pesan] yang menyebut isian mana yang salah.
T isianSah<T>(HasilDomain<T> hasil, String pesan) => switch (hasil) {
  Berhasil(:final isi) => isi,
  Gagal(:final kode) => throw galatDari(kode, pesan: pesan),
};

/// Menjalankan [kerja] dan menerjemahkan pelanggaran unique index menjadi
/// 422 `ERR_NISN_GANDA`, `ERR_USERNAME_TERPAKAI`, atau (nomor bab ganda)
/// `ERR_MASUKAN_TIDAK_SAH`. Basis data yang memutuskan, jadi dua permintaan
/// serentak pun tertangkap. Panggil di luar transaksi yang bisa gagal itu.
Future<T> denganGalatUnik<T>(Future<T> Function() kerja) async {
  try {
    return await kerja();
  } on DatabaseQueryException catch (galat) {
    final ramah = switch (galat.constraintName) {
      'uq_siswa_nisn_lokal' => galatDari(KodeGalat.nisnGanda),
      'uq_pengguna_username' => galatDari(KodeGalat.usernameTerpakai),
      'uq_bab_level_kompetensi_urut' => galatDari(
        KodeGalat.masukanTidakSah,
        pesan:
            'Nomor bab ini sudah dipakai di level dan kompetensi yang sama. '
            'Pakai nomor lain.',
      ),
      _ => null,
    };
    if (ramah == null) rethrow;
    throw ramah;
  }
}
