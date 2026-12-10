import 'package:jeniuzkids_client/jeniuzkids_client.dart';

import '../pesan_galat.dart';
import 'sesi.dart';

/// Pesan untuk akun Wali, Relawan TBM, atau Perangkat Kelas yang mencoba
/// masuk ke JeniuzKids Sekolah.
const pesanPeranBukanSekolah = 'Akun ini dipakai di aplikasi JeniuzKids di HP.';

/// Pesan ramah untuk galat login di JeniuzKids Sekolah, menurut kategori
/// `GalatJeniuzKids` (PRD §8): 403, 422, 429. Selain itu sama dengan
/// [pesanGalat].
String pesanGalatLogin(Object galat) => switch (galat) {
  PeranBukanSekolah() => pesanPeranBukanSekolah,
  GalatJeniuzKids(kategori: 403) =>
    'Nama pengguna atau kata sandi salah. Periksa lalu coba lagi.',
  GalatJeniuzKids(kategori: 422) =>
    'Data masuk belum sesuai. Periksa nama pengguna dan kata sandi.',
  GalatJeniuzKids(kategori: 429) =>
    'Terlalu banyak percobaan masuk. Tunggu 15 menit, lalu coba lagi.',
  _ => pesanGalat(galat),
};
