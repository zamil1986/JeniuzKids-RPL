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
/// 422 `ERR_NISN_GANDA` atau `ERR_USERNAME_TERPAKAI`. Basis data yang
/// memutuskan, jadi dua permintaan serentak pun tertangkap. Panggil di luar
/// transaksi yang bisa gagal itu.
Future<T> denganGalatUnik<T>(Future<T> Function() kerja) async {
  try {
    return await kerja();
  } on DatabaseQueryException catch (galat) {
    final kode = switch (galat.constraintName) {
      'uq_siswa_nisn_lokal' => KodeGalat.nisnGanda,
      'uq_pengguna_username' => KodeGalat.usernameTerpakai,
      _ => null,
    };
    if (kode == null) rethrow;
    throw galatDari(kode);
  }
}
