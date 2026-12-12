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
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idPendamping = '11111111-2222-4333-8444-555555555555';

/// Layar 2: pemilih anak atau Siswa Binaan, dan panel persetujuan khusus
/// wali (PRD §5.9, §9).
void main() {
  late JeniuzKidsOfflineDb db;
  late List<ProfilAnakPerangkat> profil;
  late List<Map<String, dynamic>> kiriman;
  late bool offline;

  void masukSebagai(String peran) => SharedPreferences.setMockInitialValues({
    'sesi': jsonEncode({
      'idPengguna': _idPendamping,
      'peran': peran,
      'namaLengkap': 'Pak Slamet',
      'username': 'pendamping',
    }),
  });

  setUp(() {
    masukSebagai('ORANG_TUA');
    db = basisDataUji();
    profil = [profilBudi(), profilSiti()];
    kiriman = [];
    offline = false;
  });
  tearDown(() => db.close());

  final server = MockClient((req) async {
    if (offline) throw const SocketException('tidak ada jaringan');
    switch (methodRpc(req)) {
      case 'profilAnakPerangkat':
        return jawabRpc(profil);
      case 'simpanPersetujuanWali':
        final isi = jsonDecode(req.body) as Map<String, dynamic>;
        kiriman.add(isi);
        return jawabRpc(
          PersetujuanSiswa(
            idSiswa: UuidValue.fromString(isi['idSiswa'] as String),
            statusPersetujuan: isi['status'] as String,
            izinBerbagiTbm: isi['izinBerbagiTbm'] as bool,
          ),
        );
      case final lain:
        throw StateError('method tidak dikenal: $lain');
    }
  });

  Future<void> buka(WidgetTester tester) async {
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server),
          basisDataProvider.overrideWithValue(db),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder kotakSetuju() => find.byType(CheckboxListTile);
  Finder tombolIzin() => find.byType(SwitchListTile);
  bool dicentang(WidgetTester t) =>
      t.widget<CheckboxListTile>(kotakSetuju()).value!;
  SwitchListTile izin(WidgetTester t) => t.widget<SwitchListTile>(tombolIzin());

  Future<void> ketuk(WidgetTester tester, Finder f) async {
    // Ke tengah layar: di tepi bawah, ketukan bisa meleset karena Layar 2
    // panjang (tab rapor di bawah panel ini).
    await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
    await tester.pumpAndSettle();
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  testWidgets('MENUNGGU: ajakan tampil, lalu wali menyetujui', (tester) async {
    profil = [
      profilBudi().copyWith(
        statusPersetujuan: 'MENUNGGU',
        izinBerbagiTbm: false,
      ),
    ];
    await buka(tester);

    expect(find.textContaining('belum memberi persetujuan'), findsOneWidget);
    expect(dicentang(tester), isFalse);
    expect(izin(tester).onChanged, isNull);

    await ketuk(tester, kotakSetuju());

    expect(kiriman, [
      {'idSiswa': idBudi, 'status': 'DISETUJUI', 'izinBerbagiTbm': false},
    ]);
    expect(dicentang(tester), isTrue);
    expect(izin(tester).onChanged, isNotNull);
    expect(find.textContaining('belum memberi persetujuan'), findsNothing);
  });

  testWidgets('mematikan izin TBM, lalu mencabut persetujuan', (tester) async {
    profil = [profilBudi()];
    await buka(tester);
    expect(izin(tester).value, isTrue);

    await ketuk(tester, tombolIzin());
    expect(izin(tester).value, isFalse);

    await ketuk(tester, kotakSetuju());
    expect(kiriman, [
      {'idSiswa': idBudi, 'status': 'DISETUJUI', 'izinBerbagiTbm': false},
      {'idSiswa': idBudi, 'status': 'DICABUT', 'izinBerbagiTbm': false},
    ]);
    expect(dicentang(tester), isFalse);
    expect(izin(tester).onChanged, isNull);
    final baris = await db.select(db.profilAnak).getSingle();
    expect(baris.izinBerbagiTbm, isFalse);
  });

  testWidgets('pemilih anak: panel mengikuti anak yang dipilih', (
    tester,
  ) async {
    profil = [profilBudi(), profilSiti().copyWith(izinBerbagiTbm: false)];
    await buka(tester);

    expect(find.text('Pilih anak'), findsOneWidget);
    expect(find.text('Persetujuan untuk Budi'), findsOneWidget);
    expect(izin(tester).value, isTrue);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Siti'));

    expect(find.text('Persetujuan untuk Siti'), findsOneWidget);
    expect(izin(tester).value, isFalse);
  });

  testWidgets('gagal tersambung: pesan galat, tanpa perubahan di HP', (
    tester,
  ) async {
    profil = [profilBudi()];
    await buka(tester);
    offline = true;

    await ketuk(tester, tombolIzin());

    expect(find.textContaining('Persetujuan belum berubah'), findsOneWidget);
    expect(izin(tester).value, isTrue);
    expect((await db.select(db.profilAnak).getSingle()).izinBerbagiTbm, isTrue);
  });

  testWidgets('Relawan TBM: pemilih Siswa Binaan, tanpa panel persetujuan', (
    tester,
  ) async {
    masukSebagai('RELAWAN_TBM');
    profil = [profilBudi()];
    await buka(tester);

    expect(find.text('Pilih Siswa Binaan'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Budi'), findsOneWidget);
    expect(kotakSetuju(), findsNothing);
    expect(tombolIzin(), findsNothing);
  });
}
