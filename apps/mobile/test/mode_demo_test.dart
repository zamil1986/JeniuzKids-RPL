import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/simpanan_paket.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';
import 'package:jeniuzkids_mobile/keadaan/jaringan.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/latihan.dart';
import 'package:jeniuzkids_mobile/keadaan/mode_demo.dart';
import 'package:jeniuzkids_mobile/keadaan/paket.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    show AuthSuccess;
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idWaliLama = '11111111-2222-4333-8444-555555555555';
const _idWaliBaru = '99999999-2222-4333-8444-555555555555';
const _idBudiBaru = 'a9999999-0000-4000-8000-000000000001';
const _idBab9 = 'b1000000-0000-4000-8000-000000000009';

/// Tiket 45, PRD §4: Mode Demo di JeniuzKids. Kontrol demo hanya tampil bila
/// `DEMO_MODE=true`; pengalih peran login sungguhan; toggle Offline memutus
/// semua panggilan server; Reset Data Demo mengosongkan HP dan meminta login
/// ulang.
void main() {
  late JeniuzKidsOfflineDb db;
  late Directory folder;
  late List<String> panggilan;
  late List<Map<String, dynamic>> login;
  late List<ProfilAnakPerangkat> profilServer;
  late String idWaliServer;

  setUp(() {
    db = basisDataUji();
    folder = Directory.systemTemp.createTempSync('demo_uji');
    panggilan = [];
    login = [];
    profilServer = [profilBudi()];
    idWaliServer = _idWaliLama;
  });
  tearDown(() async {
    await db.close();
    folder.deleteSync(recursive: true);
  });

  HasilLogin hasilLogin(String username) {
    final peran = switch (username) {
      'wali_slamet' => 'ORANG_TUA',
      'relawan_tbm' => 'RELAWAN_TBM',
      _ => 'PERANGKAT_KELAS',
    };
    return HasilLogin(
      token: AuthSuccess(
        authStrategy: 'jwt',
        token: 'token-$username',
        authUserId: UuidValue.fromString(idWaliServer),
        scopeNames: {peran},
      ),
      peran: peran,
      namaLengkap: 'Akun $username',
      idRombelPerangkat: peran == 'PERANGKAT_KELAS'
          ? UuidValue.fromString('e1000000-0000-4000-8000-000000000001')
          : null,
    );
  }

  final server = MockClient((req) async {
    final method = methodRpc(req);
    panggilan.add(method);
    return jawabRpc(switch (method) {
      'login' => () {
        final isi = jsonDecode(req.body) as Map<String, dynamic>;
        login.add(isi);
        return hasilLogin(isi['username'] as String);
      }(),
      'profilAnakPerangkat' => profilServer,
      'resetDataDemo' => null,
      'kirimLatihanBatch' => HasilSinkron(
        ackIds: const [],
        ditolak: const [],
        ringkasanSiswa: const [],
        profilDicabut: const [],
      ),
      _ => null,
    });
  });

  Future<void> buka(
    WidgetTester tester, {
    required bool modeDemo,
    bool masuk = true,
  }) async {
    tester.view.physicalSize = const Size(800, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      if (masuk)
        'sesi': jsonEncode({
          'idPengguna': _idWaliLama,
          'peran': 'ORANG_TUA',
          'namaLengkap': 'Pak Slamet',
          'username': 'wali_slamet',
        }),
    });
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          modeDemoProvider.overrideWithValue(modeDemo),
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server),
          basisDataProvider.overrideWithValue(db),
          simpananPaketProvider.overrideWithValue(
            SimpananPaket(db, () async => folder),
          ),
          jaringanPerangkatProvider.overrideWith(
            (ref) => Stream.value(true),
          ),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  ProviderContainer wadah(WidgetTester tester) => ProviderScope.containerOf(
    tester.element(find.byType(JeniuzKidsApp)),
  );

  Future<void> latihanBab9(WidgetTester tester, String idPendamping) =>
      tester.runAsync(
        () => wadah(tester)
            .read(simpananLatihanProvider)
            .simpan(
              idSiswa: idBudi,
              idPendamping: idPendamping,
              idBab: _idBab9,
              jawaban: List.filled(10, 'A'),
              kunci: List.filled(10, 'A'),
              waktuKerjaAsli: DateTime.utc(2026, 12, 12, 8),
            ),
      );

  group('DEMO_MODE mati', () {
    testWidgets('kontrol demo tidak tampil di login maupun Dasbor', (
      tester,
    ) async {
      await buka(tester, modeDemo: false, masuk: false);
      expect(find.text('Mode Demo'), findsNothing);
      expect(find.text('Masuk sebagai Wali'), findsNothing);
      expect(find.text('Reset Data Demo'), findsNothing);

      await buka(tester, modeDemo: false);
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      expect(find.text('Mode Demo'), findsNothing);
      expect(find.textContaining('Offline (simulasi'), findsNothing);
      expect(find.text('Reset Data Demo'), findsNothing);
    });
  });

  group('DEMO_MODE hidup', () {
    testWidgets('pengalih peran login sungguhan ke akun seed', (tester) async {
      await buka(tester, modeDemo: true, masuk: false);
      expect(find.text('Mode Demo'), findsOneWidget);

      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      expect(login.last, {'username': 'wali_slamet', 'kataSandi': 'Wali123!'});
      expect(find.text('Dasbor Pendamping'), findsOneWidget);

      await tester.tap(find.text('Masuk sebagai Relawan TBM'));
      await tester.pumpAndSettle();
      expect(login.last, {'username': 'relawan_tbm', 'kataSandi': 'Tbm1234!'});
      expect(find.text('Halo, Akun relawan_tbm.'), findsOneWidget);

      await tester.tap(find.text('Masuk sebagai Perangkat Kelas'));
      await tester.pumpAndSettle();
      expect(login.last, {
        'username': 'perangkat_3a',
        'kataSandi': 'Kelas3A!',
      });
      expect(find.text('Dasbor Pendamping'), findsNothing);
    });

    testWidgets('toggle Offline: latihan tetap masuk antrean, sinkronisasi '
        'tidak memanggil server, banner tertunda tampil', (tester) async {
      await buka(tester, modeDemo: true);
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      panggilan.clear();

      await latihanBab9(tester, _idWaliLama);
      await tester.pumpAndSettle();
      expect(
        find.text('1 percobaan latihan belum terkirim ke server.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Sinkronkan Sekarang'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Perbarui data anak'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Masuk sebagai Relawan TBM'));
      await tester.pumpAndSettle();

      expect(panggilan, isEmpty);
      expect(
        find.text('1 percobaan latihan belum terkirim ke server.'),
        findsOneWidget,
      );
      expect(find.textContaining('Percobaan tetap tersimpan'), findsOneWidget);

      // Offline dimatikan → antrean langsung dikirim.
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      expect(panggilan, contains('kirimLatihanBatch'));
    });

    testWidgets('Reset: server dipulihkan, HP dikosongkan, login ulang, lalu '
        'percobaan Bab 9 tertunda bisa dibuat lagi', (tester) async {
      await SimpananProfil(db).terapkanDariServer(
        idPendamping: _idWaliLama,
        profil: [profilBudi()],
        sekarang: DateTime.utc(2026, 12, 12),
      );
      await buka(tester, modeDemo: true);
      await latihanBab9(tester, _idWaliLama);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Reset Data Demo'));
      await tester.pumpAndSettle();
      expect(panggilan, isNot(contains('resetDataDemo')));
      await tester.tap(find.text('Ya, reset'));
      await tester.pumpAndSettle();

      expect(panggilan, contains('resetDataDemo'));
      expect(find.text('Masuk sebagai Wali'), findsOneWidget);
      expect(find.text('Dasbor Pendamping'), findsNothing);
      expect(find.textContaining('Data demo sudah dikembalikan'), findsOne);
      final sisa = await tester.runAsync(
        () async => (
          await db.select(db.profilAnak).get(),
          await db.select(db.antreanLatihan).get(),
          await db.select(db.paketLevel).get(),
        ),
      );
      expect(sisa!.$1, isEmpty);
      expect(sisa.$2, isEmpty);
      expect(sisa.$3, isEmpty);

      // Seed baru: id akun dan siswa berganti.
      idWaliServer = _idWaliBaru;
      profilServer = [
        profilBudi().copyWith(idSiswa: UuidValue.fromString(_idBudiBaru)),
      ];
      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      await latihanBab9(tester, _idWaliBaru);
      await tester.pumpAndSettle();
      expect(
        find.text('1 percobaan latihan belum terkirim ke server.'),
        findsOneWidget,
      );
    });

    testWidgets('Reset saat Offline gagal dengan pesan, data HP tetap', (
      tester,
    ) async {
      await buka(tester, modeDemo: true);
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      await latihanBab9(tester, _idWaliLama);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Reset Data Demo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Ya, reset'));
      await tester.pumpAndSettle();

      expect(panggilan, isEmpty);
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      expect(find.textContaining('Reset belum berhasil'), findsOneWidget);
      final antrean = await tester.runAsync(
        () => db.select(db.antreanLatihan).get(),
      );
      expect(antrean, hasLength(1));
    });
  });
}
