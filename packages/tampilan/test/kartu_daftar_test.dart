import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

void main() {
  Future<void> pasang(WidgetTester tester, List<Widget> isi) =>
      tester.pumpWidget(
        MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: Scaffold(body: KartuDaftar(children: isi)),
        ),
      );

  testWidgets('garis pemisah hanya di antara baris, setipis garis tema', (
    tester,
  ) async {
    await pasang(tester, const [Text('Bab 1'), Text('Bab 2'), Text('Bab 3')]);

    final garis = tester.widgetList<Divider>(find.byType(Divider));
    expect(garis, hasLength(2));
    expect(garis.map((g) => g.height), everyElement(TebalGaris.tipis));
    expect(find.text('Bab 3'), findsOneWidget);
  });

  testWidgets('satu baris tanpa garis pemisah', (tester) async {
    await pasang(tester, const [Text('Bab 1')]);

    expect(find.byType(Divider), findsNothing);
  });
}
