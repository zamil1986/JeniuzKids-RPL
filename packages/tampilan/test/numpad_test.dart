import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';

/// Layar kecil yang menyimpan isian seperti pemakai [Numpad] sungguhan.
class _Pemakai extends StatefulWidget {
  const _Pemakai({this.aktif = true, this.tersembunyi = false});

  final bool aktif;
  final bool tersembunyi;

  @override
  State<_Pemakai> createState() => _PemakaiState();
}

class _PemakaiState extends State<_Pemakai> {
  String isi = '';

  @override
  Widget build(BuildContext context) => Numpad(
    isi: isi,
    aktif: widget.aktif,
    tersembunyi: widget.tersembunyi,
    onBerubah: (baru) => setState(() => isi = baru),
  );
}

Future<void> pasang(
  WidgetTester tester,
  Widget isi, {
  Register register = Register.anak,
}) => tester.pumpWidget(
  MaterialApp(
    theme: temaJeniuzKids(register),
    home: Scaffold(body: Center(child: isi)),
  ),
);

String isian(WidgetTester tester) =>
    tester.state<_PemakaiState>(find.byType(_Pemakai)).isi;

Finder tombol(String angka) => find.widgetWithText(OutlinedButton, angka);

final hapus = find.widgetWithIcon(OutlinedButton, IkonJeniuzKids.hapus);

Future<void> ketik(WidgetTester tester, String angka) async {
  for (final a in angka.characters) {
    await tester.tap(tombol(a));
    await tester.pump();
  }
}

void main() {
  testWidgets('mengetik angka dan menghapus yang terakhir', (tester) async {
    await pasang(tester, const _Pemakai());

    await ketik(tester, '120');
    expect(isian(tester), '120');

    await tester.tap(hapus);
    await tester.pump();
    expect(isian(tester), '12');
  });

  testWidgets('angka ke-5 diabaikan', (tester) async {
    await pasang(tester, const _Pemakai());

    await ketik(tester, '12345');

    expect(isian(tester), '1234');
  });

  testWidgets('saat dijeda semua tombol mati', (tester) async {
    await pasang(tester, const _Pemakai(aktif: false));

    final semua = tester.widgetList<OutlinedButton>(
      find.byType(OutlinedButton),
    );

    expect(semua, hasLength(11));
    expect(semua.every((t) => !t.enabled), isTrue);
  });

  testWidgets('token tampil sebagai angka', (tester) async {
    await pasang(tester, const _Pemakai());

    await ketik(tester, '7');

    // Satu di tombol, satu di kotak isian.
    expect(find.text('7'), findsNWidgets(2));
    expect(find.bySemanticsLabel('1 dari 4 angka terisi: 7'), findsOneWidget);
  });

  testWidgets('PIN tersembunyi, juga dari pembaca layar', (tester) async {
    await pasang(tester, const _Pemakai(tersembunyi: true));

    await ketik(tester, '7');

    expect(find.text('7'), findsOneWidget);
    expect(find.bySemanticsLabel('1 dari 4 angka terisi'), findsOneWidget);
  });

  for (final register in Register.values) {
    testWidgets('target sentuh ≥ 64 dp di register ${register.name}', (
      tester,
    ) async {
      await pasang(tester, const _Pemakai(), register: register);

      for (final e in find.byType(OutlinedButton).evaluate()) {
        expect(e.size!.width, greaterThanOrEqualTo(64));
        expect(e.size!.height, greaterThanOrEqualTo(64));
      }
    });
  }

  testWidgets('muat di HP sempit dengan huruf diperbesar', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await pasang(tester, const _Pemakai());
    await ketik(tester, '1234');

    expect(tester.takeException(), isNull);
  });

  testWidgets('tidak ada yang berkedip setelah tombol ditekan', (tester) async {
    await pasang(tester, const _Pemakai());
    await ketik(tester, '1');

    // Animasi sentuh berhenti sendiri; kedipan berulang membuat ini gagal.
    await tester.pumpAndSettle();

    expect(tester.hasRunningAnimations, isFalse);
  });
}
