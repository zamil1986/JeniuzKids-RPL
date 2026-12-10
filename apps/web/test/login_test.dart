import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    show AuthSuccess;

import 'layanan_rombel_palsu.dart';

/// Server palsu: memetakan username ke hasil login atau galat.
class LayananAkunPalsu implements LayananAkun {
  LayananAkunPalsu(this.jawaban);

  final Map<String, Object> jawaban;
  int jumlahKeluar = 0;

  /// Jawaban server saat token tersimpan diperiksa ulang ketika aplikasi
  /// dibuka: `false` berarti token kedaluwarsa atau tidak sah.
  bool tokenSah = true;

  @override
  Future<HasilLogin> masuk(String username, String kataSandi) async {
    final j = jawaban[username];
    if (j is HasilLogin) return j;
    throw j ?? StateError('username tidak dikenal: $username');
  }

  @override
  Future<void> keluar() async => jumlahKeluar++;

  @override
  Future<bool> pulihkan() async => tokenSah;
}

HasilLogin hasil(String peran, String nama) => HasilLogin(
  token: AuthSuccess(
    authStrategy: 'jwt',
    token: 'token-$peran',
    authUserId: UuidValue.fromString('00000000-0000-4000-8000-000000000001'),
    scopeNames: {peran},
  ),
  peran: peran,
  namaLengkap: nama,
);

Future<LayananAkunPalsu> pasang(
  WidgetTester tester,
  Map<String, Object> jawaban, {
  PenyimpananSesi? penyimpanan,
}) async {
  final layanan = LayananAkunPalsu(jawaban);
  await bukaAplikasi(tester, layanan, penyimpanan ?? PenyimpananSesiMemori());
  return layanan;
}

/// Memasang aplikasi dari awal, seperti memuat ulang halaman: sesi hanya
/// bisa kembali lewat [penyimpanan].
Future<void> bukaAplikasi(
  WidgetTester tester,
  LayananAkun layanan,
  PenyimpananSesi penyimpanan,
) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        layananAkunProvider.overrideWithValue(layanan),
        penyimpananSesiProvider.overrideWithValue(penyimpanan),
        layananRombelProvider.overrideWithValue(LayananRombelPalsu()),
      ],
      child: const AplikasiSekolah(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> login(WidgetTester tester, String username) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Username atau no. HP'),
    username,
  );
  await tester.enterText(
    find.widgetWithText(TextField, 'Kata sandi'),
    'rahasia123',
  );
  await tester.tap(find.widgetWithText(FilledButton, 'Masuk'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('login guru membuka Dasbor Guru (Layar 3)', (tester) async {
    await pasang(tester, {'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari')});

    await login(tester, 'bu.sari');

    expect(find.text('Dasbor Guru'), findsOneWidget);
    expect(find.text('Sari Wulandari'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Masuk'), findsNothing);
  });

  testWidgets('login wali ditolak dan token dilupakan', (tester) async {
    final layanan = await pasang(tester, {
      'pak.budi': hasil('ORANG_TUA', 'Budi Santoso'),
    });

    await login(tester, 'pak.budi');

    expect(
      find.text('Akun ini dipakai di aplikasi JeniuzKids di HP.'),
      findsOneWidget,
    );
    expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsNothing);
    expect(layanan.jumlahKeluar, 1);
  });

  testWidgets('login kepala sekolah membuka Dasbor Kepala Sekolah (Layar 5)', (
    tester,
  ) async {
    await pasang(tester, {'pak.kepsek': hasil('KEPALA_SEKOLAH', 'Hadi')});

    await login(tester, 'pak.kepsek');

    expect(find.text('Dasbor Kepala Sekolah'), findsOneWidget);
  });

  for (final (kategori, pesan) in [
    (403, 'Nama pengguna atau kata sandi salah. Periksa lalu coba lagi.'),
    (422, 'Data masuk belum sesuai. Periksa nama pengguna dan kata sandi.'),
    (429, 'Terlalu banyak percobaan masuk. Tunggu 15 menit, lalu coba lagi.'),
  ]) {
    testWidgets('galat $kategori tampil sebagai pesan ramah', (tester) async {
      await pasang(tester, {
        'salah': GalatJeniuzKids(
          kode: 'ERR_APA_SAJA',
          kategori: kategori,
          pesan: 'pesan server',
        ),
      });

      await login(tester, 'salah');

      expect(find.text(pesan), findsOneWidget);
      expect(find.byIcon(IkonJeniuzKids.galat), findsOneWidget);
    });
  }

  testWidgets('server tak terjangkau tampil sebagai gangguan jaringan', (
    tester,
  ) async {
    await pasang(tester, {'guru': StateError('soket tertutup')});

    await login(tester, 'guru');

    expect(
      find.text(
        'Tidak bisa tersambung ke server sekolah. '
        'Periksa jaringan, lalu coba lagi.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('Keluar kembali ke layar login dan melupakan token', (
    tester,
  ) async {
    final layanan = await pasang(tester, {
      'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari'),
    });
    await login(tester, 'bu.sari');

    await tester.tap(find.widgetWithText(TextButton, 'Keluar'));
    await tester.pumpAndSettle();

    expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    expect(layanan.jumlahKeluar, 1);
  });

  testWidgets('login dan dasbor muat di lebar HP tanpa meluap', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await pasang(tester, {'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari')});
    expect(tester.takeException(), isNull);
    await login(tester, 'bu.sari');

    expect(tester.takeException(), isNull);
    expect(find.text('Dasbor Guru'), findsOneWidget);
  });

  group('sesi tersimpan di peramban', () {
    testWidgets('memuat ulang halaman sesudah login tetap di Dasbor Guru', (
      tester,
    ) async {
      final penyimpanan = PenyimpananSesiMemori();
      final layanan = await pasang(tester, {
        'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari'),
      }, penyimpanan: penyimpanan);
      await login(tester, 'bu.sari');

      await bukaAplikasi(tester, layanan, penyimpanan);

      expect(find.text('Dasbor Guru'), findsOneWidget);
      expect(find.text('Sari Wulandari'), findsOneWidget);
    });

    testWidgets(
      'memuat ulang sesudah login kepala sekolah kembali ke Layar 5',
      (tester) async {
        final penyimpanan = PenyimpananSesiMemori();
        final layanan = await pasang(tester, {
          'pak.kepsek': hasil('KEPALA_SEKOLAH', 'Hadi'),
        }, penyimpanan: penyimpanan);
        await login(tester, 'pak.kepsek');

        await bukaAplikasi(tester, layanan, penyimpanan);

        expect(find.text('Dasbor Kepala Sekolah'), findsOneWidget);
      },
    );

    testWidgets('Keluar menghapus sesi tersimpan', (tester) async {
      final penyimpanan = PenyimpananSesiMemori();
      final layanan = await pasang(tester, {
        'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari'),
      }, penyimpanan: penyimpanan);
      await login(tester, 'bu.sari');
      await tester.tap(find.widgetWithText(TextButton, 'Keluar'));
      await tester.pumpAndSettle();

      expect(penyimpanan.isi, isEmpty);
      await bukaAplikasi(tester, layanan, penyimpanan);
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    });

    testWidgets('token yang ditolak server kembali ke login dan dihapus', (
      tester,
    ) async {
      final penyimpanan = PenyimpananSesiMemori();
      final layanan = await pasang(tester, {
        'bu.sari': hasil('GURU_KELAS', 'Sari Wulandari'),
      }, penyimpanan: penyimpanan);
      await login(tester, 'bu.sari');

      layanan.tokenSah = false;
      await bukaAplikasi(tester, layanan, penyimpanan);

      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
      expect(find.text('Sari Wulandari'), findsNothing);
      expect(penyimpanan.isi, isEmpty);
    });
  });
}
