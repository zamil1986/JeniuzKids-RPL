import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

const _berkasHuruf = {
  'PhosphorBold': 'assets/ikon/Phosphor-Bold.ttf',
  'PhosphorFill': 'assets/ikon/Phosphor-Fill.ttf',
};

void main() {
  test('IkonJeniuzKids.semua memuat setiap ikon yang dideklarasikan', () {
    final sumber = File('lib/src/ikon.dart').readAsStringSync();
    final jumlah = RegExp(
      r'static const IconData \w+ =',
    ).allMatches(sumber).length;
    expect(IkonJeniuzKids.semua, hasLength(jumlah));
  });

  test('setiap ikon memakai huruf Phosphor yang dibundel paket ini', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final MapEntry(key: nama, value: ikon)
        in IkonJeniuzKids.semua.entries) {
      expect(ikon.fontPackage, 'jeniuzkids_tampilan', reason: nama);
      expect(_berkasHuruf.keys, contains(ikon.fontFamily), reason: nama);
    }
    for (final MapEntry(key: keluarga, value: berkas) in _berkasHuruf.entries) {
      expect(File(berkas).existsSync(), isTrue, reason: berkas);
      expect(pubspec, contains('family: $keluarga'), reason: keluarga);
      expect(pubspec, contains('asset: $berkas'), reason: berkas);
    }
  });

  test('kode glyph sama dengan phosphor_flutter 2.1.0', () {
    expect(IkonJeniuzKids.tuntas.codePoint, 0xe184);
    expect(IkonJeniuzKids.tuntas.fontFamily, 'PhosphorFill');
    expect(IkonJeniuzKids.bintangKosong.codePoint, 0xe46a);
    expect(IkonJeniuzKids.bintangKosong.fontFamily, 'PhosphorBold');
    expect(IkonJeniuzKids.centang.codePoint, 0xe182);
    expect(IkonJeniuzKids.keluar.codePoint, 0xe42a);
    expect(IkonJeniuzKids.keluar.fontFamily, 'PhosphorBold');
    expect(IkonJeniuzKids.tambah.codePoint, 0xe3d4);
    expect(IkonJeniuzKids.ubah.codePoint, 0xe3b4);
    expect(IkonJeniuzKids.unggah.codePoint, 0xe4c0);
    expect(IkonJeniuzKids.kembali.codePoint, 0xe058);
  });

  testWidgets('ikon dapat ditampilkan', (tester) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: Icon(IkonJeniuzKids.tuntas),
      ),
    );
    expect(find.byIcon(IkonJeniuzKids.tuntas), findsOneWidget);
  });
}
