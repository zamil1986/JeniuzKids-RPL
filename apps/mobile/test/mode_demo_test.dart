import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart' show Level;
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/sandi_lokal.dart';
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
    bool sesiPerangkat = false,
  }) async {
    tester.view.physicalSize = const Size(800, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      if (sesiPerangkat)
        'sesi': jsonEncode({
          'idPengguna': _idWaliLama,
          'peran': 'PERANGKAT_KELAS',
          'namaLengkap': 'Perangkat III-A',
          'username': 'perangkat_3a',
          'idRombelPerangkat': 'e1000000-0000-4000-8000-000000000001',
        })
      else if (masuk)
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
          penyandiLokalProvider.overrideWithValue(
            const PenyandiLokal(iterasi: 1000, diIsolate: false),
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

  Future<void> latihanBab9(
    WidgetTester tester,
    String idPendamping, {
    String idSiswa = idBudi,
  }) =>
      tester.runAsync(
        () => wadah(tester)
            .read(simpananLatihanProvider)
            .simpan(
              idSiswa: idSiswa,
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

      await buka(tester, modeDemo: false, sesiPerangkat: true);
      expect(find.text('Perangkat Kelas'), findsOneWidget);
      expect(find.text('Mode Demo'), findsNothing);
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
      expect(find.text('Perangkat Kelas'), findsOneWidget);

      // Layar 6 terkunci sandi, tetapi penguji bisa berganti peran lewat
      // tombol Mode Demo di bilah atas.
      await tester.tap(find.text('Mode Demo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      expect(login.last, {'username': 'wali_slamet', 'kataSandi': 'Wali123!'});
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      expect(
        wadah(tester).read(penyimpananProvider).sandiPerangkat,
        isNull,
        reason: 'sisa sandi Perangkat Kelas dibersihkan saat berganti peran',
      );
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
      await db.into(db.paketLevel).insert(
        PaketLevelCompanion.insert(
          idLevel: Level.level1,
          isi: '{}',
          folderBerkas: 'LEVEL_1-lama',
          ukuranByte: 1,
          diunduhPada: DateTime.utc(2026, 12, 12),
        ),
      );
      Directory('${folder.path}/LEVEL_1-lama').createSync();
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
      expect(folder.listSync(), isEmpty, reason: 'berkas paket lama dihapus');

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
      await latihanBab9(tester, _idWaliBaru, idSiswa: _idBudiBaru);
      await tester.pumpAndSettle();
      expect(
        find.text('1 percobaan latihan belum terkirim ke server.'),
        findsOneWidget,
      );
    });

    testWidgets('Reset dari perangkat lain: saat masuk lagi dan id akun '
        'berganti, data lama HP dikosongkan', (tester) async {
      await buka(tester, modeDemo: true, masuk: false);
      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      await db.into(db.paketLevel).insert(
        PaketLevelCompanion.insert(
          idLevel: Level.level1,
          isi: '{}',
          folderBerkas: 'LEVEL_1-lama',
          ukuranByte: 1,
          diunduhPada: DateTime.utc(2026, 12, 12),
        ),
      );
      Directory('${folder.path}/LEVEL_1-lama').createSync();
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      await latihanBab9(tester, _idWaliLama);
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();

      Future<int> jumlahPaket() async =>
          (await tester.runAsync(() => db.select(db.paketLevel).get()))!
              .length;

      // Keluar lalu masuk lagi ke akun yang sama: data HP tetap.
      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      expect(await jumlahPaket(), 1);

      // Laptop me-reset: id akun berganti → data lama tidak berlaku lagi.
      await tester.tap(find.text('Keluar'));
      await tester.pumpAndSettle();
      idWaliServer = _idWaliBaru;
      await tester.tap(find.text('Masuk sebagai Wali'));
      await tester.pumpAndSettle();
      expect(find.text('Dasbor Pendamping'), findsOneWidget);
      expect(await jumlahPaket(), 0);
      final antrean = await tester.runAsync(
        () => db.select(db.antreanLatihan).get(),
      );
      expect(antrean, isEmpty);
      expect(folder.listSync(), isEmpty);
    });

    testWidgets('Reset saat Offline gagal dengan pesan, data HP tetap', (
      tester,
    ) async {
      await buka(tester, modeDemo: true);
      await tester.tap(find.textContaining('Offline (simulasi'));
      await tester.pumpAndSettle();
      panggilan.clear();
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

    test('Ganti alamat server tetap bisa memanggil server di build demo', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final dalam = _KlienTercatat(server);
      final wadah = ProviderContainer(
        overrides: [
          modeDemoProvider.overrideWithValue(true),
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(dalam),
        ],
      );
      addTearDown(wadah.dispose);

      wadah.read(klienProvider);
      await wadah.read(alamatServerProvider.notifier).ganti('192.168.43.10');
      await wadah.read(klienProvider).akun.login('wali_slamet', 'Wali123!');

      expect(dalam.ditutup, isFalse);
      expect(login.last, {'username': 'wali_slamet', 'kataSandi': 'Wali123!'});
    });
  });
}

/// Klien HTTP yang mencatat apakah ia ditutup oleh klien Serverpod lama.
class _KlienTercatat extends http.BaseClient {
  _KlienTercatat(this._dalam);

  final http.Client _dalam;
  bool ditutup = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    if (ditutup) {
      throw http.ClientException('klien sudah ditutup', request.url);
    }
    return _dalam.send(request);
  }

  @override
  void close() => ditutup = true;
}
