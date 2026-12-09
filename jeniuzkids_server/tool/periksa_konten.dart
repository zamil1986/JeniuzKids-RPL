/// Memvalidasi konten seed di `konten/` (format: `konten/README.md`).
///
///   dart run tool/periksa_konten.dart [--wajib-audio]
///
/// Keluar dengan kode 1 bila ada masalah. `./periksa` menjalankan validasi
/// yang sama lewat `test/unit/konten_test.dart`.
library;

import 'dart:io';

import 'package:jeniuzkids_server/src/konten/konten.dart';

void main(List<String> args) {
  final hasil = bacaKonten(
    'konten',
    wajibAudio: args.contains('--wajib-audio'),
  );
  if (hasil.masalah.isEmpty) {
    stdout.writeln(
      'Konten sah: ${hasil.konten.bab.length} bab, '
      '${hasil.konten.diagnostik.length} soal diagnostik.',
    );
    return;
  }
  hasil.masalah.forEach(stderr.writeln);
  stderr.writeln('${hasil.masalah.length} masalah konten.');
  exitCode = 1;
}
