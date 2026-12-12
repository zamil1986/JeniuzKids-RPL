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

/// Layar 2: tab rapor khusus wali, berbentuk tabel, tanpa peringkat
/// (PRD §9, tiket 43). Rapor dibaca langsung dari server.
void main() {
  late JeniuzKidsOfflineDb db;
  late List<String> dimintaUntuk;
  late bool offline;
  late List<AsesmenRapor> riwayat;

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
    dimintaUntuk = [];
    offline = false;
    riwayat = [
      AsesmenRapor(
        jenisAsesmen: 'ASESMEN_AWAL',
        keputusanAsesmen: 'PENETAPAN_LEVEL_AWAL',
        idLevelHasil: 'LEVEL_1',
        nilaiTotal: 42.5,
        catatanPedagogis: 'Sudah mengenal huruf vokal.',
        waktuPengesahan: DateTime(2026, 7, 20, 9),
      ),
    ];
  });
  tearDown(() => db.close());

  RaporSiswa raporUntuk(String idSiswa) => RaporSiswa(
    idSiswa: UuidValue.fromString(idSiswa),
    namaPanggilan: idSiswa == idBudi ? 'Budi' : 'Siti',
    namaRombel: 'Kelas I-A',
    idLevelAktif: 'LEVEL_1',
    statusBelajar: 'BERLATIH',
    persentaseProgres: 80,
    terbatas: false,
    bab: [
      _bab(1, 'Huruf di Sawah', skor: 90, tuntas: true),
      _bab(9, 'Kata di Pasar'),
      _bab(10, 'Kalimat Pendek', skor: 50, wajibUlang: true),
    ],
    riwayatAsesmen: riwayat,
  );

  final server = MockClient((req) async {
    if (offline) throw const SocketException('tidak ada jaringan');
    switch (methodRpc(req)) {
      case 'profilAnakPerangkat':
        return jawabRpc([profilBudi(), profilSiti()]);
      case 'raporSiswa':
        final isi = jsonDecode(req.body) as Map<String, dynamic>;
        final id = isi['idSiswa'] as String;
        dimintaUntuk.add(id);
        return jawabRpc(raporUntuk(id));
      case final lain:
        throw StateError('method tidak dikenal: $lain');
    }
  });

  Future<void> buka(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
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

  Finder tombolRapor() => find.widgetWithText(FilledButton, 'Lihat rapor');

  Future<void> ketuk(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  testWidgets('wali membuka rapor anak terpilih: tabel bab dan riwayat', (
    tester,
  ) async {
    await buka(tester);
    expect(find.text('Rapor Budi'), findsOneWidget);
    expect(find.byType(DataTable), findsNothing);

    await ketuk(tester, tombolRapor());

    expect(dimintaUntuk, [idBudi]);
    expect(find.text('Level 1, Progres Level 80%'), findsOneWidget);
    expect(find.text('Berlatih'), findsOneWidget);

    final tabelBab = find.byKey(const ValueKey('tabel-bab-rapor'));
    expect(tabelBab, findsOneWidget);
    Finder diBab(String teks) =>
        find.descendant(of: tabelBab, matching: find.text(teks));
    expect(diBab('Bab 1 Huruf di Sawah'), findsOneWidget);
    expect(diBab('90'), findsOneWidget);
    expect(diBab('Tuntas'), findsOneWidget);
    expect(diBab('Bab 9 Kata di Pasar'), findsOneWidget);
    expect(diBab('Belum dikerjakan'), findsOneWidget);
    expect(diBab('50'), findsOneWidget);
    expect(diBab('Wajib Ulang'), findsOneWidget);

    final tabelRiwayat = find.byKey(const ValueKey('tabel-riwayat-rapor'));
    Finder diRiwayat(String teks) =>
        find.descendant(of: tabelRiwayat, matching: find.text(teks));
    expect(diRiwayat('20 Jul 2026'), findsOneWidget);
    expect(diRiwayat('Asesmen Awal'), findsOneWidget);
    expect(diRiwayat('Level awal: Level 1'), findsOneWidget);
    expect(diRiwayat('42,5'), findsOneWidget);
    expect(
      find.text('Catatan guru, 20 Jul 2026: Sudah mengenal huruf vokal.'),
      findsOneWidget,
    );
    // Tanpa peringkat maupun perbandingan dengan anak lain.
    for (final kata in ['Peringkat', 'Ranking', 'rata-rata', 'Juara']) {
      expect(find.textContaining(kata), findsNothing);
    }
  });

  testWidgets('belum ada riwayat asesmen: keterangan, bukan tabel kosong', (
    tester,
  ) async {
    riwayat = [];
    await buka(tester);
    await ketuk(tester, tombolRapor());

    expect(find.byKey(const ValueKey('tabel-riwayat-rapor')), findsNothing);
    expect(find.text('Belum ada asesmen yang disahkan guru.'), findsOneWidget);
  });

  testWidgets('ganti anak: rapor anak sebelumnya ditutup', (tester) async {
    await buka(tester);
    await ketuk(tester, tombolRapor());
    expect(find.byType(DataTable), findsWidgets);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Siti'));

    expect(find.text('Rapor Siti'), findsOneWidget);
    expect(find.byType(DataTable), findsNothing);
    await ketuk(tester, tombolRapor());
    expect(dimintaUntuk, [idBudi, idSiti]);
  });

  testWidgets('gagal tersambung: pesan, tanpa tabel', (tester) async {
    await buka(tester);
    offline = true;

    await ketuk(tester, tombolRapor());

    expect(find.textContaining('Rapor hanya bisa dibuka'), findsOneWidget);
    expect(find.byType(DataTable), findsNothing);
  });

  testWidgets('Relawan TBM: tidak ada tab rapor', (tester) async {
    masukSebagai('RELAWAN_TBM');
    await buka(tester);

    expect(find.textContaining('Rapor'), findsNothing);
    expect(tombolRapor(), findsNothing);
  });
}

BabRapor _bab(
  int nomor,
  String judul, {
  double? skor,
  bool tuntas = false,
  bool wajibUlang = false,
}) => BabRapor(
  idBab: UuidValue.fromString(
    'b1000000-0000-4000-8000-${'$nomor'.padLeft(12, '0')}',
  ),
  kategoriKompetensi: 'LITERASI',
  nomorUrutBab: nomor,
  judulBab: judul,
  skorBab: skor,
  isTuntas: tuntas,
  wajibUlangRemedial: wajibUlang,
);
