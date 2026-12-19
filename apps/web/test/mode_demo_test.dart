import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    show AuthSuccess;

import 'layanan_rombel_palsu.dart';

/// Server akun palsu yang mencatat setiap login.
class _AkunPalsu implements LayananAkun {
  final login = <(String, String)>[];
  int jumlahKeluar = 0;

  @override
  Future<HasilLogin> masuk(String username, String kataSandi) async {
    login.add((username, kataSandi));
    final (peran, nama) = switch (username) {
      'guru_jlarem1' => ('GURU_KELAS', 'Ibu Siti Aminah'),
      'kepsek_jlarem1' => ('KEPALA_SEKOLAH', 'Bapak Bambang'),
      _ => throw GalatJeniuzKids(
        kode: 'ERR_LOGIN_GAGAL',
        kategori: 403,
        pesan: 'Login gagal.',
      ),
    };
    return HasilLogin(
      token: AuthSuccess(
        authStrategy: 'jwt',
        token: 'token-$username',
        authUserId: UuidValue.fromString(
          '00000000-0000-4000-8000-000000000001',
        ),
        scopeNames: {peran},
      ),
      peran: peran,
      namaLengkap: nama,
    );
  }

  @override
  Future<void> keluar() async => jumlahKeluar++;

  @override
  Future<bool> pulihkan() async => true;
}

class _DemoPalsu implements LayananDemo {
  int jumlahReset = 0;
  Object? galat;

  @override
  Future<void> resetDataDemo() async {
    jumlahReset++;
    if (galat case final g?) throw g;
  }
}

/// Tiket 45, PRD §4: Mode Demo di JeniuzKids Sekolah. Pengalih Guru Kelas /
/// Kepala Sekolah login sungguhan ke akun seed; Reset Data Demo memulihkan
/// seed lalu kembali ke login. Semuanya tidak tampil bila flag mati.
void main() {
  late _AkunPalsu akun;
  late _DemoPalsu demo;

  setUp(() {
    akun = _AkunPalsu();
    demo = _DemoPalsu();
  });

  Future<void> buka(
    WidgetTester tester, {
    required bool modeDemo,
    String? sesi,
  }) async {
    final penyimpanan = PenyimpananSesiMemori();
    if (sesi != null) await penyimpanan.tulis(kunciProfil, sesi);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          modeDemoProvider.overrideWithValue(modeDemo),
          layananAkunProvider.overrideWithValue(akun),
          layananDemoProvider.overrideWithValue(demo),
          penyimpananSesiProvider.overrideWithValue(penyimpanan),
          layananRombelProvider.overrideWithValue(LayananRombelPalsu()),
        ],
        child: const AplikasiSekolah(),
      ),
    );
    await tester.pumpAndSettle();
  }

  const sesiGuru = '{"peran":"GURU_KELAS","namaLengkap":"Ibu Siti Aminah"}';
  const sesiKepsek = '{"peran":"KEPALA_SEKOLAH","namaLengkap":"Bapak Bambang"}';

  testWidgets('DEMO_MODE mati: kontrol demo tidak tampil di login dan kedua '
      'dasbor', (tester) async {
    await buka(tester, modeDemo: false);
    expect(find.text('Mode Demo'), findsNothing);
    expect(find.text('Masuk sebagai Guru Kelas'), findsNothing);

    for (final sesi in [sesiGuru, sesiKepsek]) {
      await buka(tester, modeDemo: false, sesi: sesi);
      expect(find.text('Keluar'), findsOneWidget);
      expect(find.text('Mode Demo'), findsNothing);
      expect(find.text('Masuk sebagai Kepala Sekolah'), findsNothing);
      expect(find.text('Reset Data Demo'), findsNothing);
    }
  });

  testWidgets('pengalih peran login sungguhan ke akun seed', (tester) async {
    await buka(tester, modeDemo: true);
    expect(find.text('Mode Demo'), findsOneWidget);
    expect(find.text('Reset Data Demo'), findsNothing);

    await tester.tap(find.text('Masuk sebagai Guru Kelas'));
    await tester.pumpAndSettle();
    expect(akun.login.last, ('guru_jlarem1', 'Guru123!'));
    expect(find.text('Dasbor Guru'), findsOneWidget);

    await tester.tap(find.text('Masuk sebagai Kepala Sekolah'));
    await tester.pumpAndSettle();
    expect(akun.login.last, ('kepsek_jlarem1', 'Kepsek123!'));
    expect(find.text('Dasbor Kepala Sekolah'), findsOneWidget);
  });

  testWidgets('Reset: seed dipulihkan, lalu kembali ke login dengan pesan', (
    tester,
  ) async {
    await buka(tester, modeDemo: true, sesi: sesiGuru);
    await tester.tap(find.text('Reset Data Demo'));
    await tester.pumpAndSettle();
    expect(demo.jumlahReset, 0, reason: 'minta konfirmasi lebih dulu');

    await tester.tap(find.text('Ya, reset'));
    await tester.pumpAndSettle();
    expect(demo.jumlahReset, 1);
    expect(akun.jumlahKeluar, 1);
    expect(find.text('Dasbor Guru'), findsNothing);
    expect(find.textContaining('Data demo sudah dikembalikan'), findsOneWidget);

    await tester.ensureVisible(find.text('Masuk sebagai Guru Kelas'));
    await tester.tap(find.text('Masuk sebagai Guru Kelas'));
    await tester.pumpAndSettle();
    expect(find.text('Dasbor Guru'), findsOneWidget);
    expect(find.textContaining('Data demo sudah dikembalikan'), findsNothing);
  });

  testWidgets('Reset ditolak server: pesan tampil, tetap di dasbor', (
    tester,
  ) async {
    demo.galat = GalatJeniuzKids(
      kode: 'ERR_MODE_DEMO_MATI',
      kategori: 403,
      pesan: 'Mode Demo tidak aktif di server.',
    );
    await buka(tester, modeDemo: true, sesi: sesiKepsek);
    await tester.tap(find.text('Reset Data Demo'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ya, reset'));
    await tester.pumpAndSettle();

    expect(find.text('Dasbor Kepala Sekolah'), findsOneWidget);
    expect(find.textContaining('Mode Demo tidak aktif di server.'), findsOne);
    expect(akun.jumlahKeluar, 0);
  });

  testWidgets('panel demo muat di layar HP 360x640', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await buka(tester, modeDemo: true);
    expect(tester.takeException(), isNull);
    await buka(tester, modeDemo: true, sesi: sesiGuru);
    expect(tester.takeException(), isNull);
  });
}
