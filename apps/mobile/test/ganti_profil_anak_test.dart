import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';
import 'package:jeniuzkids_mobile/keadaan/jam.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/profil_anak_aktif.dart';
import 'package:jeniuzkids_mobile/layar/ganti_profil/lembar_ganti_profil.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idWali = '11111111-2222-4333-8444-555555555555';
const _salt = '0a1b2c3d4e5f60718293a4b5c6d7e8f9';

/// PIN seed PRD §11: Budi 1234, Siti 5678, Andi 1111.
ProfilAnakPerangkat _denganPin(ProfilAnakPerangkat p, String pin) => p.copyWith(
  pinSalt: _salt,
  pinHash: hashPin(pin: pin, saltHex: _salt),
);

/// Layar 0 (Ganti Profil Anak) dari Layar 2, dengan HP tanpa jaringan.
void main() {
  late JeniuzKidsOfflineDb db;
  late DateTime sekarang;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'sesi': jsonEncode({
        'idPengguna': _idWali,
        'peran': 'ORANG_TUA',
        'namaLengkap': 'Pak Slamet',
        'username': 'wali_slamet',
      }),
    });
    db = basisDataUji();
    sekarang = DateTime.utc(2026, 12, 12, 8);
  });
  tearDown(() => db.close());

  // HP offline: semua panggilan server gagal, jadi profil hanya dari drift.
  final server = MockClient(
    (req) async => throw const SocketException('tidak ada jaringan'),
  );

  Future<void> isiProfil(List<ProfilAnakPerangkat> profil) async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _idWali,
      profil: profil,
      sekarang: sekarang,
    );
  }

  Future<void> buka(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const SizedBox());
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server),
          basisDataProvider.overrideWithValue(db),
          jamProvider.overrideWithValue(() => sekarang),
          // Hash yang sama dengan domain, tetapi di isolate uji.
          pemeriksaPinProvider.overrideWithValue(
            (pin, salt, hash) async =>
                verifikasiPin(pin: pin, saltHex: salt, hashHex: hash),
          ),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> bukaLembar(WidgetTester tester) async {
    await tester.tap(find.widgetWithText(FilledButton, 'Ganti Profil Anak'));
    await tester.pumpAndSettle();
  }

  Future<void> pilih(WidgetTester tester, String nama) async {
    final kartu = find.byKey(ValueKey('kartu-profil-$nama'));
    await tester.ensureVisible(kartu);
    await tester.tap(kartu);
    await tester.pump();
    await tester.pump();
  }

  Future<void> ketikPin(WidgetTester tester, String pin) async {
    for (final angka in pin.characters) {
      final tombol = find.widgetWithText(OutlinedButton, angka);
      await tester.ensureVisible(tombol);
      await tester.tap(tombol);
      await tester.pump();
    }
    await tester.pump();
    await tester.pump();
  }

  testWidgets('PIN Budi 1234 membuka profil Budi tanpa jaringan', (
    tester,
  ) async {
    await isiProfil([
      _denganPin(profilBudi(), '1234'),
      _denganPin(profilSiti(), '5678'),
    ]);
    await buka(tester);
    await bukaLembar(tester);

    expect(find.text('Budi — Kelas I-A — Level 1'), findsOneWidget);
    expect(find.text('Siti — Kelas III-A — Level 2'), findsOneWidget);

    await pilih(tester, 'Budi');
    await ketikPin(tester, '1234');
    await tester.pumpAndSettle();

    expect(find.text('Halo, Budi!'), findsOneWidget);
  });

  bool tombolAktif(WidgetTester tester, String angka) => tester
      .widget<OutlinedButton>(find.widgetWithText(OutlinedButton, angka))
      .enabled;

  testWidgets('5 kali salah: tombol nonaktif 30 detik, juga setelah aplikasi '
      'ditutup', (tester) async {
    await isiProfil([_denganPin(profilBudi(), '1234')]);
    await buka(tester);
    await bukaLembar(tester);
    await pilih(tester, 'Budi');

    for (var i = 0; i < 4; i++) {
      await ketikPin(tester, '0000');
      expect(find.text('PIN belum cocok. Coba lagi.'), findsOneWidget);
      expect(tombolAktif(tester, '1'), isTrue);
    }
    await ketikPin(tester, '0000');
    expect(
      find.text('PIN salah 5 kali. Tunggu 30 detik, lalu coba lagi.'),
      findsOneWidget,
    );
    expect(tombolAktif(tester, '1'), isFalse);

    sekarang = sekarang.add(const Duration(seconds: 10));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Tunggu 20 detik'), findsOneWidget);
    expect(tombolAktif(tester, '1'), isFalse);

    // Aplikasi ditutup dan dibuka lagi: jeda dibaca dari drift.
    await buka(tester);
    await bukaLembar(tester);
    await pilih(tester, 'Budi');
    expect(find.textContaining('Tunggu 20 detik'), findsOneWidget);
    expect(tombolAktif(tester, '1'), isFalse);

    sekarang = sekarang.add(const Duration(seconds: 20));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Tunggu'), findsNothing);
    expect(tombolAktif(tester, '1'), isTrue);

    await ketikPin(tester, '1234');
    await tester.pumpAndSettle();
    expect(find.text('Halo, Budi!'), findsOneWidget);
  });

  Future<void> tambahAntrean(String id, String idSiswa, String idPendamping) =>
      db
          .into(db.antreanLatihan)
          .insert(
            AntreanLatihanCompanion.insert(
              idPercobaanLokal: id,
              idSiswa: idSiswa,
              idBab: 'b9',
              idPendamping: idPendamping,
              skor: 90,
              waktuKerjaAsli: sekarang,
            ),
          );

  testWidgets('antrean Siti tidak terlihat dari profil Budi', (tester) async {
    await isiProfil([
      _denganPin(profilBudi(), '1234'),
      _denganPin(profilSiti(), '5678'),
    ]);
    await tambahAntrean('u-budi', idBudi, _idWali);
    await tambahAntrean('u-siti-1', idSiti, _idWali);
    await tambahAntrean('u-siti-2', idSiti, _idWali);
    // Percobaan Budi lewat akun pendamping lain di HP yang sama.
    await tambahAntrean('u-budi-tbm', idBudi, 'akun-relawan-lain');

    await buka(tester);
    await bukaLembar(tester);
    await pilih(tester, 'Budi');
    await ketikPin(tester, '1234');
    await tester.pumpAndSettle();
    expect(find.text('Halo, Budi!'), findsOneWidget);
    expect(find.text('1 latihan menunggu dikirim.'), findsOneWidget);

    await tester.tap(find.text('Ganti Teman'));
    await tester.pumpAndSettle();
    await pilih(tester, 'Siti');
    await ketikPin(tester, '5678');
    await tester.pumpAndSettle();
    expect(find.text('Halo, Siti!'), findsOneWidget);
    expect(find.text('2 latihan menunggu dikirim.'), findsOneWidget);

    await tester.tap(find.text('Selesai, kembalikan ke pendamping'));
    await tester.pumpAndSettle();
    expect(find.text('Dasbor Pendamping'), findsOneWidget);
  });

  testWidgets('PIN Siti tidak membuka profil Budi', (tester) async {
    await isiProfil([
      _denganPin(profilBudi(), '1234'),
      _denganPin(profilSiti(), '5678'),
    ]);
    await buka(tester);
    await bukaLembar(tester);
    await pilih(tester, 'Budi');
    await ketikPin(tester, '5678');

    expect(find.text('PIN belum cocok. Coba lagi.'), findsOneWidget);
    expect(find.text('Halo, Budi!'), findsNothing);
    expect(find.text('Halo, Siti!'), findsNothing);
  });

  testWidgets(
    'profil yang belum asesmen awal tampil tetapi tidak bisa dibuka',
    (tester) async {
      await isiProfil([
        _denganPin(profilBudi(), '1234'),
        _denganPin(profilAndi(), '1111'),
      ]);
      await buka(tester);
      await bukaLembar(tester);

      expect(
        find.text('Andi — Kelas I-A — Belum asesmen awal'),
        findsOneWidget,
      );
      await pilih(tester, 'Andi');
      expect(find.text('Ketik PIN Andi.'), findsNothing);
    },
  );

  testWidgets('target sentuh layar anak paling kecil 64 dp', (tester) async {
    await isiProfil([_denganPin(profilBudi(), '1234')]);
    await buka(tester);
    await bukaLembar(tester);

    final kartu = tester.getSize(
      find.byKey(const ValueKey('kartu-profil-Budi')),
    );
    expect(kartu.height, greaterThanOrEqualTo(TargetSentuh.anak));

    await pilih(tester, 'Budi');
    // Hanya isi lembar; Layar 2 di belakangnya memakai register Pendamping.
    final lembar = find.byType(LembarGantiProfil);
    final tombolLembar = [
      ...find
          .descendant(of: lembar, matching: find.byType(OutlinedButton))
          .evaluate(),
      ...find
          .descendant(of: lembar, matching: find.byType(IconButton))
          .evaluate(),
    ];
    expect(tombolLembar.length, greaterThanOrEqualTo(12));
    for (final tombol in tombolLembar) {
      final ukuran = tester.getSize(find.byWidget(tombol.widget));
      final nama = tombol.widget.toStringShort();
      expect(
        ukuran.height,
        greaterThanOrEqualTo(TargetSentuh.anak),
        reason: '$nama $ukuran',
      );
      expect(
        ukuran.width,
        greaterThanOrEqualTo(TargetSentuh.anak),
        reason: '$nama $ukuran',
      );
    }

    await ketikPin(tester, '1234');
    await tester.pumpAndSettle();
    for (final teks in ['Ganti Teman', 'Selesai, kembalikan ke pendamping']) {
      final ukuran = tester.getSize(
        find.ancestor(
          of: find.text(teks),
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );
      expect(
        ukuran.height,
        greaterThanOrEqualTo(TargetSentuh.anak),
        reason: teks,
      );
    }
  });

  testWidgets('teks lembar memakai warna tinta dari tampilan', (tester) async {
    await isiProfil([_denganPin(profilBudi(), '1234')]);
    await buka(tester);
    await bukaLembar(tester);

    final gaya = tester
        .widget<RichText>(
          find.descendant(
            of: find.text('Budi — Kelas I-A — Level 1'),
            matching: find.byType(RichText),
          ),
        )
        .text
        .style;
    expect(gaya?.color, WarnaJeniuzKids.tinta);
  });
}
