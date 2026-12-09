/// Menyisipkan `migrations/sql_tangan.sql` ke SQL migrasi hasil Serverpod.
///
/// Basis data kosong dibangun dari `definition.sql` migrasi terbaru, sedangkan
/// basis data lama dinaikkan lewat rantai `migration.sql`. `serverpod
/// create-migration` menulis ulang `definition.sql` tanpa SQL tangan, jadi
/// jalankan ini setiap kali selesai membuat migrasi:
///
///   dart run tool/sql_tangan.dart              # definition.sql terbaru
///   dart run tool/sql_tangan.dart --migration  # + migration.sql terbaru
///
/// `--migration` hanya untuk migrasi yang memperkenalkan blok ini. Perubahan
/// SQL tangan berikutnya ditulis sebagai delta di migration.sql baru.
library;

import 'dart:io';

const penandaAwal = '-- >>> SQL TANGAN JENIUZKIDS';
const penandaAkhir = '-- <<< SQL TANGAN JENIUZKIDS';
const _jangkar = '--\n-- MIGRATION VERSION FOR jeniuzkids\n--';

/// Blok kanonik, termasuk kedua penanda.
String bacaBlok(Directory folderMigrasi) =>
    File('${folderMigrasi.path}/sql_tangan.sql').readAsStringSync().trim();

/// Versi migrasi terbaru menurut `migration_registry.txt`.
String versiTerbaru(Directory folderMigrasi) =>
    File('${folderMigrasi.path}/migration_registry.txt')
        .readAsLinesSync()
        .map((b) => b.trim())
        .where((b) => b.isNotEmpty && !b.startsWith('#'))
        .last;

/// [sql] dengan [blok] tepat sekali, di depan pencatatan versi jeniuzkids.
/// Blok lama (bila ada) diganti.
String sisipkan(String sql, String blok) {
  var bersih = sql;
  final awal = bersih.indexOf(penandaAwal);
  if (awal != -1) {
    var akhir = bersih.indexOf(penandaAkhir, awal) + penandaAkhir.length;
    // Buang juga baris kosong pemisah yang ikut disisipkan bersama blok.
    while (akhir < bersih.length && bersih[akhir] == '\n') {
      akhir++;
    }
    bersih = bersih.replaceRange(awal, akhir, '');
  }
  final posisi = bersih.indexOf(_jangkar);
  if (posisi == -1) {
    throw StateError('Jangkar "$_jangkar" tidak ditemukan di SQL migrasi.');
  }
  return bersih.replaceRange(posisi, posisi, '$blok\n\n');
}

void main(List<String> args) {
  final folder = Directory('migrations');
  final versi = versiTerbaru(folder);
  final blok = bacaBlok(folder);
  final berkas = [
    'definition.sql',
    if (args.contains('--migration')) 'migration.sql',
  ];
  for (final nama in berkas) {
    final f = File('${folder.path}/$versi/$nama');
    f.writeAsStringSync(sisipkan(f.readAsStringSync(), blok));
    stdout.writeln('SQL tangan disisipkan ke ${f.path}');
  }
}
