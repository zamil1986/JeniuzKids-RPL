import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:jeniuzkids_web/src/layar/dasbor_guru.dart';

import 'layanan_rombel_palsu.dart';

/// Lencana status dan "terakhir sinkron" di Dasbor Guru (PRD §9 Layar 3,
/// tiket 39).
void main() {
  final iA = rombelUji(1, 'Kelas I-A');

  Future<void> buka(WidgetTester tester, List<SiswaRombel> siswa) async {
    tester.view.physicalSize = const Size(1200, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          layananRombelProvider.overrideWithValue(
            LayananRombelPalsu(rombel: [iA], siswa: siswa),
          ),
        ],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const DasborGuru(
            sesi: Sesi(peran: Peran.guruKelas, namaLengkap: 'Ibu Siti Aminah'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Lencana di baris siswa bernama [nama].
  List<Lencana> lencanaSiswa(WidgetTester tester, String nama) => tester
      .widgetList<Lencana>(
        find.descendant(
          of: find.ancestor(of: find.text(nama), matching: find.byType(Wrap)),
          matching: find.byType(Lencana),
        ),
      )
      .toSet()
      .toList();

  final andi = siswaUji(11, 'Andi Kurniawan', rombel: iA);
  final budi = siswaUji(
    12,
    'Budi Raharjo',
    rombel: iA,
    level: Level.level1,
    statusBelajar: StatusBelajar.siapAsesmenUlang,
    progres: 90,
  );
  final citra = siswaUji(
    13,
    'Citra Lestari',
    rombel: iA,
    level: Level.level1,
    statusBelajar: StatusBelajar.remedialBab,
    progres: 80,
    perluPendampinganKhusus: true,
    nomorBabRemedial: [4, 10],
  );
  final dewi = siswaUji(
    14,
    'Dewi Lestari',
    rombel: iA,
    level: Level.level2,
    progres: 30,
  );

  testWidgets('Belum Asesmen Awal → lencana Uji Asesmen Awal', (tester) async {
    await buka(tester, [andi]);
    expect(
      [for (final l in lencanaSiswa(tester, 'Andi Kurniawan')) l.gaya],
      [StatusJeniuzKids.ujiAsesmenAwal],
    );
    expect(find.text('Uji Asesmen Awal'), findsOneWidget);
  });

  testWidgets('Siap Asesmen Ulang memakai ikon lonceng', (tester) async {
    await buka(tester, [budi]);
    expect(
      [for (final l in lencanaSiswa(tester, 'Budi Raharjo')) l.gaya],
      [StatusJeniuzKids.siapAsesmenUlang],
    );
    expect(find.text('Siap Asesmen Ulang'), findsOneWidget);
    expect(find.byIcon(IkonJeniuzKids.siapAsesmenUlang), findsOneWidget);
  });

  testWidgets('Citra: Remedial Bab 4 dan 10 dan Perlu Pendampingan Khusus', (
    tester,
  ) async {
    await buka(tester, [citra]);
    expect(
      [for (final l in lencanaSiswa(tester, 'Citra Lestari')) l.gaya],
      [StatusJeniuzKids.remedialBab, StatusJeniuzKids.perluPendampinganKhusus],
    );
    expect(find.text('Remedial Bab 4 dan 10'), findsOneWidget);
    expect(
      find.text('Perlu Pendampingan Khusus Guru & Orang Tua'),
      findsOneWidget,
    );
  });

  testWidgets('nomor bab remedial ditulis sebagai daftar Indonesia', (
    tester,
  ) async {
    await buka(tester, [
      citra.copyWith(nomorBabRemedial: [7], perluPendampinganKhusus: false),
      budi.copyWith(
        statusBelajar: StatusBelajar.remedialBab.kode,
        nomorBabRemedial: [2, 4, 10],
      ),
    ]);
    expect(find.text('Remedial Bab 7'), findsOneWidget);
    expect(find.text('Remedial Bab 2, 4, dan 10'), findsOneWidget);
  });

  testWidgets('siswa Berlatih tanpa penanda tidak diberi lencana status', (
    tester,
  ) async {
    await buka(tester, [dewi]);
    expect(lencanaSiswa(tester, 'Dewi Lestari'), isEmpty);
  });

  testWidgets('tidak ada lencana status yang memakai warna galat', (
    tester,
  ) async {
    await buka(tester, [andi, budi, citra, dewi]);
    final semua = tester.widgetList<Lencana>(find.byType(Lencana)).toList();
    expect(semua, hasLength(4));
    for (final l in semua) {
      expect(
        [l.gaya.warna, l.gaya.warnaLatar, l.gaya.warnaTeks],
        everyElement(
          allOf(
            isNot(WarnaJeniuzKids.galat),
            isNot(WarnaJeniuzKids.galatLembut),
          ),
        ),
        reason: l.gaya.label,
      );
    }
    // Juga warna yang benar-benar tergambar di dalam lencana.
    final ikon = tester.widgetList<Icon>(
      find.descendant(of: find.byType(Lencana), matching: find.byType(Icon)),
    );
    for (final i in ikon) {
      expect(i.color, isNot(WarnaJeniuzKids.galat));
    }
  });

  testWidgets('terakhir sinkron per perangkat, terbaru dulu', (tester) async {
    await buka(tester, [
      budi.copyWith(
        sinkronPerangkat: [
          SinkronPerangkat(
            idPerangkat: 'hp-wali',
            terakhirSinkron: DateTime(2026, 12, 12, 9, 5).toUtc(),
          ),
          SinkronPerangkat(
            idPerangkat: 'hp-tbm',
            terakhirSinkron: DateTime(2026, 12, 1, 16, 30).toUtc(),
          ),
        ],
      ),
      andi,
    ]);
    expect(
      find.text(
        'Terakhir sinkron: hp-wali 12 Des 2026, 09.05; '
        'hp-tbm 1 Des 2026, 16.30',
      ),
      findsOneWidget,
    );
    expect(find.text('Belum pernah sinkron'), findsOneWidget);
  });
}
