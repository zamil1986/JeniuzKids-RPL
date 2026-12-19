import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/simpanan_paket.dart';
import 'package:jeniuzkids_mobile/keadaan/jam.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/paket.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idWali = '11111111-2222-4333-8444-555555555555';

/// Layar 2 dengan akun wali yang sudah masuk, server palsu, dan basis data di
/// memori.
void main() {
  late JeniuzKidsOfflineDb db;
  late Directory folder;
  late List<ProfilAnakPerangkat> profil;
  late bool offline;

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'sesi': jsonEncode({
        'idPengguna': _idWali,
        'peran': 'ORANG_TUA',
        'namaLengkap': 'Pak Slamet',
        'username': 'wali_slamet',
      }),
    });
    db = basisDataUji();
    folder = Directory.systemTemp.createTempSync('dasbor_uji');
    profil = [profilBudi(), profilSiti()];
    offline = false;
  });
  tearDown(() async {
    await db.close();
    folder.deleteSync(recursive: true);
  });

  final server = MockClient((req) async {
    if (offline) throw const SocketException('tidak ada jaringan');
    return jawabRpc(switch (methodRpc(req)) {
      'profilAnakPerangkat' => profil,
      'paketOffline' => paketLevel1(),
      'audioSoal' => ByteData.sublistView(Uint8List.fromList([1, 2, 3])),
      final lain => throw StateError('method tidak dikenal: $lain'),
    });
  });

  Future<void> buka(WidgetTester tester, {DateTime? jam}) async {
    // Layar 2 makin panjang; uji ini hanya melihat kartu paket di bawahnya.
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
          simpananPaketProvider.overrideWithValue(
            SimpananPaket(db, () async => folder),
          ),
          if (jam != null) jamProvider.overrideWithValue(() => jam),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('waktu sinkron terakhir profil diambil dari jam aplikasi',
      (tester) async {
    final jam = DateTime.utc(2026, 12, 12, 8, 30);
    profil = [profilBudi()];
    await buka(tester, jam: jam);

    final p = await db.select(db.profilAnak).getSingle();
    expect(p.lastSyncedAt?.toUtc(), jam);
  });

  testWidgets('satu kartu paket per level dengan ukuran dan status unduh',
      (tester) async {
    profil = [profilBudi(), profilSiti(), profilAndi()];
    await buka(tester);

    expect(find.text('Paket Offline Level 1'), findsOneWidget);
    expect(find.text('Untuk Budi'), findsOneWidget);
    expect(find.text('Paket Offline Level 2'), findsOneWidget);
    expect(find.text('Untuk Siti'), findsOneWidget);
    expect(find.text('Belum diunduh, sekitar 1,9 MB.'), findsNWidgets(2));
    expect(
      find.textContaining('Andi belum mengikuti asesmen awal.'),
      findsOneWidget,
    );
  });

  testWidgets('setelah diunduh, status tersimpan tetap tampil saat offline',
      (tester) async {
    profil = [profilBudi()];
    await buka(tester);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Unduh'));
    // Unduhan menulis berkas sungguhan, jadi butuh waktu nyata.
    final tersimpan = find.textContaining('Tersimpan di HP');
    for (var i = 0; i < 200 && tersimpan.evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 10)),
      );
      await tester.pump();
    }
    expect(tersimpan, findsOneWidget);

    offline = true;
    await buka(tester);

    expect(find.textContaining('Tersimpan di HP'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Unduh ulang'), findsOneWidget);
    expect(
      find.textContaining('Data terakhir di HP tetap bisa dipakai.'),
      findsOneWidget,
    );
  });

  testWidgets('profil yang dicabut server hilang dengan pemberitahuan netral, '
      'percobaan tertundanya tetap ada', (tester) async {
    await buka(tester);
    await db.into(db.antreanLatihan).insert(
          AntreanLatihanCompanion.insert(
            idPercobaanLokal: 'u1',
            idSiswa: idBudi,
            idBab: 'b9',
            idPendamping: _idWali,
            skor: 90,
            waktuKerjaAsli: DateTime.utc(2026, 12, 10),
          ),
        );

    profil = [profilSiti()];
    await tester.tap(find.text('Perbarui data anak'));
    await tester.pumpAndSettle();

    expect(
      find.text('Profil Budi tidak lagi tersedia di perangkat ini.'),
      findsOneWidget,
    );
    expect(find.text('Paket Offline Level 1'), findsNothing);
    expect(await db.select(db.antreanLatihan).get(), hasLength(1));

    await tester.tap(find.byTooltip('Tutup pemberitahuan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('tidak lagi tersedia'), findsNothing);
  });

  testWidgets('saat offline, profil di HP tidak dihapus', (tester) async {
    await buka(tester);
    offline = true;
    await buka(tester);

    expect(find.text('Untuk Budi'), findsOneWidget);
    expect(find.textContaining('tidak lagi tersedia'), findsNothing);
  });
}
