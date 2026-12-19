import 'package:jeniuzkids_client/jeniuzkids_client.dart';

/// Pesan ramah untuk galat apa pun dari panggilan ke server, ditampilkan
/// dengan `PesanGalat`. Galat bisnis memakai pesan dari server, yang sudah
/// berbahasa Indonesia; layar yang butuh kalimat lain memeriksa
/// `GalatJeniuzKids.kode` sendiri lebih dulu.
String pesanGalat(Object galat) => switch (galat) {
  GalatJeniuzKids(:final pesan) => pesan,
  ServerpodClientUnauthorized() =>
    'Sesi Anda sudah berakhir. Keluar, lalu masuk lagi.',
  ServerpodClientHttpException() =>
    'Server sekolah sedang bermasalah. Coba lagi sebentar lagi.',
  _ =>
    'Tidak bisa tersambung ke server sekolah. Periksa jaringan, lalu coba lagi.',
};
