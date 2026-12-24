import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

Future<void> pasang(
  WidgetTester tester,
  Widget isi, {
  Register register = Register.pendamping,
}) => tester.pumpWidget(
  MaterialApp(
    theme: temaJeniuzKids(register),
    home: Scaffold(body: Center(child: isi)),
  ),
);

void main() {
  testWidgets('status tampil sebagai ikon dan label, bukan warna saja', (
    tester,
  ) async {
    await pasang(
      tester,
      Wrap(children: [for (final s in StatusJeniuzKids.semua) Lencana(s)]),
    );

    for (final s in StatusJeniuzKids.semua) {
      final lencana = find.ancestor(
        of: find.text(s.label),
        matching: find.byType(Lencana),
      );
      expect(lencana, findsOneWidget, reason: s.label);
      expect(
        find.descendant(of: lencana, matching: find.byIcon(s.ikon)),
        findsOneWidget,
        reason: s.label,
      );
    }
  });

  testWidgets('label bisa diperinci, mis. nomor bab remedial', (tester) async {
    await pasang(
      tester,
      const Lencana(
        StatusJeniuzKids.remedialBab,
        label: 'Remedial Bab 4 dan 10',
      ),
    );

    expect(find.text('Remedial Bab 4 dan 10'), findsOneWidget);
    expect(find.byIcon(StatusJeniuzKids.remedialBab.ikon), findsOneWidget);
  });

  testWidgets('status siswa tidak pernah merah', (tester) async {
    final merah = {WarnaJeniuzKids.galat, WarnaJeniuzKids.galatLembut};
    for (final s in StatusJeniuzKids.semua) {
      if (s == StatusJeniuzKids.galat) continue;
      await pasang(tester, Lencana(s));

      final kotak = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(Lencana),
          matching: find.byType(DecoratedBox),
        ),
      );
      final hiasan = kotak.decoration as BoxDecoration;
      final dipakai = {
        hiasan.color,
        (hiasan.border! as Border).top.color,
        tester.widget<Icon>(find.byType(Icon)).color,
        tester.widget<Text>(find.text(s.label)).style!.color,
      };
      expect(dipakai.intersection(merah), isEmpty, reason: s.label);
    }
  });

  testWidgets('label panjang turun baris di ruang sempit', (tester) async {
    await pasang(
      tester,
      const SizedBox(
        width: 200,
        child: Lencana(StatusJeniuzKids.perluPendampinganKhusus),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(Lencana)).width, lessThanOrEqualTo(200));
  });

  testWidgets('teks lencana di layar anak paling kecil 18 dp', (tester) async {
    await pasang(
      tester,
      const Lencana(StatusJeniuzKids.babTuntas),
      register: Register.anak,
    );

    final teks = tester.widget<Text>(find.text('Tuntas'));
    expect(teks.style!.fontSize, greaterThanOrEqualTo(18));
  });
}
