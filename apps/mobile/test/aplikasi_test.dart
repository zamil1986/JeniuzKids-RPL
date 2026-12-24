import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/sandi_lokal.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    show AuthSuccess;
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _alamatBawaan = 'http://10.0.2.2:8080/';

/// Server palsu: mencatat setiap permintaan dan menjawab `akun.login`.
class _ServerPalsu {
  _ServerPalsu({this.peran = 'ORANG_TUA', this.kataSandiBenar = 'rahasia123'});

  String peran;
  String kataSandiBenar;
  bool mati = false;

  /// Bila diisi, setiap login ditolak dengan galat ini.
  GalatJeniuzKids? galatLogin;
  final permintaan = <Uri>[];

  http.Client get klien => MockClient((req) async {
        permintaan.add(req.url);
        if (mati) throw const SocketException('tidak ada jaringan');
        final isi = jsonDecode(req.body) as Map<String, dynamic>;
        if (galatLogin case final galat?) {
          return http.Response(Protocol().encodeWithType(galat), 400);
        }
        if (isi['kataSandi'] != kataSandiBenar) {
          final galat = GalatJeniuzKids(
            kode: 'ERR_LOGIN_GAGAL',
            kategori: 403,
            pesan: 'Login gagal',
          );
          return http.Response(Protocol().encodeWithType(galat), 400);
        }
        final hasil = HasilLogin(
          token: AuthSuccess(
            authStrategy: 'jwt',
            token: 'token-akses',
            refreshToken: 'token-refresh',
            authUserId: UuidValue.fromString(
              '11111111-2222-4333-8444-555555555555',
            ),
            scopeNames: {peran},
          ),
          peran: peran,
          namaLengkap: 'Ibu Wati',
          idRombelPerangkat: null,
        );
        return http.Response(SerializationManager.encode(hasil), 200);
      });
}

Future<void> _bukaAplikasi(
  WidgetTester tester, {
  required _ServerPalsu server,
}) async {
  // Membuka ulang aplikasi: pohon widget dan ProviderScope dibuang, lalu
  // dibuat baru di atas penyimpanan HP yang sama.
  await tester.pumpWidget(const SizedBox());
  final prefs = await SharedPreferences.getInstance();
  final db = basisDataUji();
  addTearDown(db.close);
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
        alamatBawaanProvider.overrideWithValue(_alamatBawaan),
        httpKlienProvider.overrideWithValue(server.klien),
        basisDataProvider.overrideWithValue(db),
        // Iterasi kecil agar uji cepat; aplikasi memakai iterasiSandiLokal.
        penyandiLokalProvider.overrideWithValue(
          const PenyandiLokal(iterasi: 1000, diIsolate: false),
        ),
      ],
      child: const JeniuzKidsApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _masuk(
  WidgetTester tester, {
  String username = 'wati',
  String kataSandi = 'rahasia123',
}) async {
  await tester.enterText(
    find.widgetWithText(TextField, 'Username atau no. HP'),
    username,
  );
  await tester.enterText(
    find.widgetWithText(TextField, 'Kata sandi'),
    kataSandi,
  );
  await tester.tap(find.widgetWithText(FilledButton, 'Masuk'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('Ganti alamat server (K-1)', () {
    testWidgets('tanpa isian, klien memakai alamat bawaan dart-define',
        (tester) async {
      final server = _ServerPalsu(kataSandiBenar: 'lain');
      await _bukaAplikasi(tester, server: server);

      await _masuk(tester);

      expect(server.permintaan.single.toString(), startsWith(_alamatBawaan));
    });

    testWidgets(
        'alamat yang diisi dipakai klien dan tetap ada setelah aplikasi '
        'dibuka ulang', (tester) async {
      final server = _ServerPalsu(kataSandiBenar: 'lain');
      await _bukaAplikasi(tester, server: server);

      await tester.tap(find.text('Ganti alamat server'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Alamat server'),
        '192.168.43.10:8080',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Simpan'));
      await tester.pumpAndSettle();

      await _masuk(tester);
      expect(
        server.permintaan.last.toString(),
        startsWith('http://192.168.43.10:8080/'),
      );

      await _bukaAplikasi(tester, server: server);
      expect(find.textContaining('http://192.168.43.10:8080/'), findsOneWidget);

      await _masuk(tester);
      expect(
        server.permintaan.last.toString(),
        startsWith('http://192.168.43.10:8080/'),
      );
    });

    testWidgets('alamat tanpa http:// ditolak bila bukan alamat',
        (tester) async {
      await _bukaAplikasi(tester, server: _ServerPalsu());

      await tester.tap(find.text('Ganti alamat server'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Alamat server'),
        'bukan alamat',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Simpan'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Alamat belum benar'), findsOneWidget);
    });
  });

  group('Navigasi menurut peran', () {
    testWidgets('Wali masuk ke Dasbor Pendamping dan tetap masuk saat offline',
        (tester) async {
      final server = _ServerPalsu(peran: 'ORANG_TUA');
      await _bukaAplikasi(tester, server: server);

      await _masuk(tester);
      expect(find.text('Dasbor Pendamping'), findsOneWidget);

      server.mati = true;
      await _bukaAplikasi(tester, server: server);
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      expect(find.text('Masuk'), findsNothing);
    });

    testWidgets('sesi lama tanpa id akun diminta masuk sekali lagi',
        (tester) async {
      SharedPreferences.setMockInitialValues({
        'sesi': '{"peran":"ORANG_TUA","namaLengkap":"Ibu Wati",'
            '"username":"wati","idRombelPerangkat":null}',
      });
      await _bukaAplikasi(tester, server: _ServerPalsu());

      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    });

    testWidgets('Relawan TBM masuk ke Dasbor Pendamping', (tester) async {
      await _bukaAplikasi(tester, server: _ServerPalsu(peran: 'RELAWAN_TBM'));

      await _masuk(tester);

      expect(find.text('Dasbor Pendamping'), findsOneWidget);
    });

    testWidgets('Guru Kelas diarahkan ke JeniuzKids Sekolah', (tester) async {
      await _bukaAplikasi(tester, server: _ServerPalsu(peran: 'GURU_KELAS'));

      await _masuk(tester);

      expect(find.textContaining('JeniuzKids Sekolah'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    });

    testWidgets('kata sandi salah menampilkan pesan dan tetap di login',
        (tester) async {
      await _bukaAplikasi(tester, server: _ServerPalsu());

      await _masuk(tester, kataSandi: 'salah');

      expect(
        find.text(
          'Nama pengguna atau kata sandi salah. Periksa lalu coba lagi.',
        ),
        findsOneWidget,
      );
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
    });

    testWidgets('terlalu banyak percobaan menampilkan jeda 15 menit',
        (tester) async {
      final server = _ServerPalsu()
        ..galatLogin = GalatJeniuzKids(
          kode: 'ERR_TERLALU_BANYAK_PERCOBAAN',
          kategori: 429,
          pesan: 'pesan server',
        );
      await _bukaAplikasi(tester, server: server);

      await _masuk(tester);

      expect(
        find.text(
          'Terlalu banyak percobaan masuk. Tunggu 15 menit, lalu coba lagi.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('galat lain menampilkan pesan dari server', (tester) async {
      final server = _ServerPalsu()
        ..galatLogin = GalatJeniuzKids(
          kode: 'ERR_KODE_BARU',
          kategori: 422,
          pesan: 'Pesan dari server.',
        );
      await _bukaAplikasi(tester, server: server);

      await _masuk(tester);

      expect(find.text('Pesan dari server.'), findsOneWidget);
    });
  });

  group('PERANGKAT_KELAS terkunci di Layar 6', () {
    testWidgets('tidak bisa membuka layar lain', (tester) async {
      final server = _ServerPalsu(peran: 'PERANGKAT_KELAS');
      await _bukaAplikasi(tester, server: server);
      await _masuk(tester, username: 'perangkat-1a');

      expect(find.text('Perangkat Kelas'), findsOneWidget);

      // Tombol kembali Android tidak membawa ke layar lain.
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Perangkat Kelas'), findsOneWidget);

      // Dibuka ulang, tetap di Layar 6.
      await _bukaAplikasi(tester, server: server);
      expect(find.text('Perangkat Kelas'), findsOneWidget);

      // Satu-satunya jalan keluar adalah logout bersandi.
      expect(find.text('Dasbor Pendamping'), findsNothing);
      expect(find.text('Ganti alamat server'), findsNothing);
      expect(find.byType(Drawer), findsNothing);
      expect(find.byType(BackButton), findsNothing);
      expect(find.byType(NavigationBar), findsNothing);

      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      expect(find.text('Keluar dari Perangkat Kelas'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextField, 'Kata sandi'),
        'salah',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
      await tester.pumpAndSettle();
      expect(find.text('Perangkat Kelas'), findsOneWidget);
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsNothing);
    });

    Future<void> keluarDenganSandi(WidgetTester tester, String sandi) async {
      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Kata sandi'),
        sandi,
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
      await tester.pumpAndSettle();
    }

    testWidgets('logout offline dengan kata sandi benar berhasil',
        (tester) async {
      final server = _ServerPalsu(peran: 'PERANGKAT_KELAS');
      await _bukaAplikasi(tester, server: server);
      await _masuk(tester, username: 'perangkat-1a');

      // Kata sandi tidak pernah disimpan mentah di HP.
      final prefs = await SharedPreferences.getInstance();
      for (final k in prefs.getKeys()) {
        expect('${prefs.get(k)}', isNot(contains('rahasia123')), reason: k);
      }

      server.mati = true;
      await _bukaAplikasi(tester, server: server);
      await keluarDenganSandi(tester, 'rahasia123');

      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
      expect(find.text('Perangkat Kelas'), findsNothing);
      expect(prefs.getKeys().where((k) => k.contains('sandi')), isEmpty);
    });

    testWidgets('logout offline dengan kata sandi salah ditolak',
        (tester) async {
      final server = _ServerPalsu(peran: 'PERANGKAT_KELAS');
      await _bukaAplikasi(tester, server: server);
      await _masuk(tester, username: 'perangkat-1a');
      server.mati = true;

      await keluarDenganSandi(tester, 'salah');

      expect(
        find.text('Kata sandi salah. Periksa lalu coba lagi.'),
        findsOneWidget,
      );
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsNothing);
    });

    testWidgets('5 kali salah → terkunci 30 detik walau sandi ke-6 benar',
        (tester) async {
      final server = _ServerPalsu(peran: 'PERANGKAT_KELAS');
      await _bukaAplikasi(tester, server: server);
      await _masuk(tester, username: 'perangkat-1a');
      server.mati = true;

      await keluarDenganSandi(tester, 'salah');
      for (final sandi in ['salah', 'salah', 'salah', 'salah', 'rahasia123']) {
        await tester.enterText(
          find.widgetWithText(TextField, 'Kata sandi'),
          sandi,
        );
        await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
        await tester.pumpAndSettle();
      }

      expect(
        find.text(
          'Terlalu banyak kata sandi yang salah. Tunggu 30 detik, '
          'lalu coba lagi.',
        ),
        findsOneWidget,
      );
      expect(find.widgetWithText(FilledButton, 'Masuk'), findsNothing);
    });

    testWidgets('logout dengan kata sandi benar kembali ke layar login',
        (tester) async {
      await _bukaAplikasi(tester, server: _ServerPalsu(peran: 'PERANGKAT_KELAS'));
      await _masuk(tester, username: 'perangkat-1a');

      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextField, 'Kata sandi'),
        'rahasia123',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Keluar'));
      await tester.pumpAndSettle();

      expect(find.widgetWithText(FilledButton, 'Masuk'), findsOneWidget);
      expect(find.text('Perangkat Kelas'), findsNothing);
    });
  });
}
