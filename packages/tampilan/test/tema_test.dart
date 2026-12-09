import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

void main() {
  test('register anak memakai target 64 dp dan teks ≥ 18 dp', () {
    final tema = temaJeniuzKids(Register.anak);
    final reg = tema.extension<RegisterTampilan>()!;
    expect(reg.targetMinimum, 64);
    expect(tema.filledButtonTheme.style!.minimumSize!.resolve({}), const Size(64, 64));
    for (final g in [TeksAnak.dasar, TeksAnak.judul, TeksAnak.bacaan, TeksAnak.tombol, TeksAnak.label]) {
      expect(g.fontSize, greaterThanOrEqualTo(18));
    }
  });

  test('register pendamping memakai target 48 dp', () {
    final tema = temaJeniuzKids(Register.pendamping);
    expect(tema.extension<RegisterTampilan>()!.targetMinimum, 48);
    expect(tema.filledButtonTheme.style!.minimumSize!.resolve({}), const Size(48, 48));
  });

  test('tema hanya Terang, galat = merah galat', () {
    final tema = temaJeniuzKids(Register.pendamping);
    expect(tema.brightness, Brightness.light);
    expect(tema.colorScheme.error, WarnaJeniuzKids.galat);
    expect(tema.colorScheme.primary, WarnaJeniuzKids.aksi);
  });

  test('ada 12 avatar, semuanya draf dan berkasnya ada', () {
    expect(daftarAvatar, hasLength(12));
    expect(daftarAvatar.map((a) => a.id).toSet(), hasLength(12));
    for (final a in daftarAvatar) {
      expect(a.draf, isTrue, reason: a.id);
      expect(File(a.jalurAset).existsSync(), isTrue, reason: a.jalurAset);
    }
    expect(avatarDenganId('kura-kura')?.nama, 'Kura-kura');
    expect(avatarDenganId('harimau'), isNull);
  });

  test('huruf Nunito TTF tersedia', () {
    expect(File('assets/huruf/Nunito-VariableFont_wght.ttf').existsSync(), isTrue);
  });

  testWidgets('AvatarProfil menampilkan inisial', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: temaJeniuzKids(Register.anak),
      home: Center(child: AvatarProfil(avatar: daftarAvatar.first, inisial: 'budi')),
    ));
    expect(find.text('B'), findsOneWidget);
    expect(find.bySemanticsLabel('Avatar Ayam'), findsOneWidget);
  });
}
