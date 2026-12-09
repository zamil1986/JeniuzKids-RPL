import 'dart:io';

import 'package:test/test.dart';

import '../../tool/sql_tangan.dart';

/// Menjaga agar SQL tangan PRD §7 tidak hilang dari migrasi. Basis data kosong
/// dibangun dari definition.sql terbaru, dan `serverpod create-migration`
/// menulisnya ulang tanpa SQL tangan.
void main() {
  final folder = Directory('migrations');
  final blok = bacaBlok(folder);

  test('definition.sql terbaru memuat SQL tangan persis satu kali', () {
    final sql = File(
      '${folder.path}/${versiTerbaru(folder)}/definition.sql',
    ).readAsStringSync();

    expect(
      sql.split(blok),
      hasLength(2),
      reason: 'Jalankan: dart run tool/sql_tangan.dart',
    );
  });

  test('rantai migration.sql memperkenalkan SQL tangan', () {
    final adaDiMigrasi = folder
        .listSync()
        .whereType<Directory>()
        .map((d) => File('${d.path}/migration.sql'))
        .where((f) => f.existsSync())
        .any((f) => f.readAsStringSync().contains(penandaAwal));

    expect(adaDiMigrasi, isTrue);
  });

  group('sisipkan', () {
    const sql =
        'CREATE TABLE a ();\n\n'
        '--\n-- MIGRATION VERSION FOR jeniuzkids\n--\nINSERT ...;\n';
    const blokUji = '$penandaAwal\nSELECT 1;\n$penandaAkhir';

    test('menaruh blok di depan pencatatan versi', () {
      expect(
        sisipkan(sql, blokUji),
        'CREATE TABLE a ();\n\n$blokUji\n\n'
        '--\n-- MIGRATION VERSION FOR jeniuzkids\n--\nINSERT ...;\n',
      );
    });

    test('mengganti blok lama, tidak menggandakannya', () {
      final sekali = sisipkan(sql, blokUji);
      final baru = blokUji.replaceAll('SELECT 1', 'SELECT 2');

      expect(sisipkan(sekali, baru), sisipkan(sql, baru));
    });
  });
}
