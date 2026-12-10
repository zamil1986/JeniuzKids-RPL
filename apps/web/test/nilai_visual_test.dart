import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// CLAUDE.md: semua nilai visual berasal dari `packages/tampilan`. Uji ini
/// membaca kode widget (`lib/`, kecuali `lib/src/akun/` yang bukan widget)
/// dan menolak warna atau angka ukuran yang ditulis langsung.
void main() {
  final berkasWidget = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => !f.path.contains('${Platform.pathSeparator}akun'))
      .toList();

  test('ada kode widget yang diperiksa', () {
    expect(berkasWidget, isNotEmpty);
  });

  for (final berkas in berkasWidget) {
    test('${berkas.path} tanpa warna atau ukuran langsung', () {
      final kode = _tanpaKomentarDanString(berkas.readAsStringSync());
      expect(kode, isNot(contains('Color(')), reason: 'pakai WarnaJeniuzKids');
      expect(kode, isNot(contains('Colors.')), reason: 'pakai WarnaJeniuzKids');
      expect(kode, isNot(contains('TextStyle(')), reason: 'pakai tema teks');
      expect(kode, isNot(contains('fontSize')), reason: 'pakai tema teks');
      final angka = RegExp(r'(?<![\w.])\d+(\.\d+)?(?![\w])')
          .allMatches(kode)
          .map((m) => m.group(0))
          .where((a) => a != '0' && a != '1')
          .toList();
      expect(angka, isEmpty, reason: 'pakai Ruang, LebarIsi, dll.');
    });
  }
}

/// Buang komentar dan isi string agar angka di teks UI tidak ikut terhitung.
String _tanpaKomentarDanString(String kode) => kode
    .replaceAll(RegExp(r'//[^\n]*'), '')
    .replaceAll(RegExp(r"'(?:[^'\\\n]|\\.)*'"), "''")
    .replaceAll(RegExp(r'"(?:[^"\\\n]|\\.)*"'), '""');
