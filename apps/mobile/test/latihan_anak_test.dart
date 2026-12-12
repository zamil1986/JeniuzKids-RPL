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
import 'package:jeniuzkids_mobile/data/simpanan_paket.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';
import 'package:jeniuzkids_mobile/keadaan/jam.dart';
import 'package:jeniuzkids_mobile/keadaan/jaringan.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/paket.dart';
import 'package:jeniuzkids_mobile/keadaan/pemutar_audio.dart';
import 'package:jeniuzkids_mobile/keadaan/profil_anak_aktif.dart';
import 'package:jeniuzkids_mobile/layar/layar_latihan_anak.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idWali = '11111111-2222-4333-8444-555555555555';
const _salt = '0a1b2c3d4e5f60718293a4b5c6d7e8f9';
const _folderPaket = 'LEVEL_1-uji';

String _idBab(int nomor) =>
    'b1000000-0000-4000-8000-${nomor.toString().padLeft(12, '0')}';
String _idSoal(int bab, int soal) =>
    'c1000000-0000-4000-8${bab.toString().padLeft(3, '0')}-'
    '${soal.toString().padLeft(12, '0')}';

/// Level 1 dengan 10 bab x 10 soal. Kunci soal ke-n: A, B, C bergiliran.
/// Hanya soal pertama tiap bab yang beraudio.
PaketOffline _paket10Bab() => PaketOffline(
  idLevel: 'LEVEL_1',
  bab: [
    for (var b = 1; b <= 10; b++)
      BabPaket(
        id: UuidValue.fromString(_idBab(b)),
        kategoriKompetensi: b.isOdd ? 'LITERASI' : 'NUMERASI',
        nomorUrutBab: b,
        judulBab: 'Cerita $b',
        teksBacaan: b == 9 ? 'Budi pergi ke sawah bersama ayah.' : null,
        ambangLulusBab: 80,
        soal: [
          for (var s = 1; s <= 10; s++)
            SoalPaket(
              id: UuidValue.fromString(_idSoal(b, s)),
              jenisKompetensiSoal: 'PEMAHAMAN_ISI',
              pertanyaanTeks: 'Bab $b soal $s?',
              berkasAudio: s == 1 ? 'audio-${_idSoal(b, s)}.mp3' : null,
              opsiA: 'jawab a',
              opsiB: 'jawab b',
              opsiC: 'jawab c',
              kunciJawaban: _kunci(s),
            ),
        ],
      ),
  ],
);

String _kunci(int soal) => const ['A', 'B', 'C'][(soal - 1) % 3];

StatusBabProfil _tuntas(int nomor) => StatusBabProfil(
  idBab: UuidValue.fromString(_idBab(nomor)),
  skorBab: 90,
  isTuntas: true,
  sumberTuntas: 'LATIHAN',
  wajibUlangRemedial: false,
);

class _PemutarPalsu implements PemutarAudio {
  final diputar = <String>[];
  var dihentikan = 0;

  @override
  Future<void> putar(SumberAudio sumber) async {
    diputar.add((sumber as AudioBerkas).path);
  }

  @override
  Future<void> berhenti() async => dihentikan++;
}

/// Layar 1 (Latihan Anak) dengan HP tanpa jaringan.
void main() {
  late JeniuzKidsOfflineDb db;
  late DateTime sekarang;
  late _PemutarPalsu pemutar;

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
    sekarang = DateTime.utc(2026, 12, 12, 8, 30);
    pemutar = _PemutarPalsu();
  });
  tearDown(() => db.close());

  final server = MockClient(
    (req) async => throw const SocketException('tidak ada jaringan'),
  );

  /// Budi (PIN 1234): Bab 1–8 tuntas di server.
  Future<void> isiData({bool denganPaket = true}) async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _idWali,
      profil: [
        profilBudi().copyWith(
          pinSalt: _salt,
          pinHash: hashPin(pin: '1234', saltHex: _salt),
          persentaseProgres: 80,
          statusBab: [for (var i = 1; i <= 8; i++) _tuntas(i)],
        ),
      ],
      sekarang: sekarang,
    );
    if (!denganPaket) return;
    await db
        .into(db.paketLevel)
        .insert(
          PaketLevelCompanion.insert(
            idLevel: Level.level1,
            isi: jsonEncode(_paket10Bab().toJson()),
            folderBerkas: _folderPaket,
            ukuranByte: 1,
            diunduhPada: sekarang,
          ),
        );
  }

  /// Membuka aplikasi lalu profil Budi lewat Layar 0. Mengembalikan jumlah
  /// ketukan sejak memilih profil, tanpa ketukan numpad PIN.
  Future<int> bukaBudi(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server),
          basisDataProvider.overrideWithValue(db),
          jamProvider.overrideWithValue(() => sekarang),
          pemeriksaPinProvider.overrideWithValue(
            (pin, salt, hash) async =>
                verifikasiPin(pin: pin, saltHex: salt, hashHex: hash),
          ),
          simpananPaketProvider.overrideWithValue(
            SimpananPaket(db, () async => Directory('/paket-uji')),
          ),
          pemutarAudioProvider.overrideWithValue(pemutar),
          tersambungProvider.overrideWith((ref) => Stream.value(false)),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Ganti Profil Anak'));
    await tester.pumpAndSettle();
    final kartu = find.byKey(const ValueKey('kartu-profil-Budi'));
    await tester.ensureVisible(kartu);
    await tester.tap(kartu);
    await tester.pump();
    await tester.pump();
    for (final angka in '1234'.characters) {
      await tester.tap(find.widgetWithText(OutlinedButton, angka));
      await tester.pump();
    }
    await tester.pumpAndSettle();
    expect(find.text('Halo, Budi!'), findsOneWidget);
    return 1;
  }

  Future<void> ketuk(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await tester.tap(f);
    await tester.pumpAndSettle();
  }

  /// Menjawab 10 soal bab yang terbuka; [benar] soal pertama dijawab benar.
  Future<void> jawabSemua(WidgetTester tester, {required int benar}) async {
    for (var s = 1; s <= 10; s++) {
      final kunci = _kunci(s);
      final huruf = s <= benar ? kunci : (kunci == 'A' ? 'B' : 'A');
      await ketuk(tester, find.byKey(ValueKey('jawaban-$huruf')));
      await ketuk(tester, find.text(s == 10 ? 'Selesai' : 'Lanjut'));
    }
  }

  testWidgets('peta bab: sapaan, lencana, Offline, progres, dan Bab 9 '
      'disarankan', (tester) async {
    await isiData();
    await bukaBudi(tester);

    expect(find.text('Level 1 · Jenjang A'), findsOneWidget);
    expect(find.text('Offline'), findsOneWidget);
    expect(find.text('Ganti Teman'), findsOneWidget);
    expect(
      find.text('8 dari 10 bab tuntas — 1 bab lagi menuju Siap Asesmen Ulang'),
      findsOneWidget,
    );
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, 0.8);
    expect(find.text('Tuntas'), findsNWidgets(8));
    expect(find.text('Siap Dikerjakan'), findsNWidgets(2));
    final mulai = find.widgetWithText(FilledButton, 'Mulai');
    expect(mulai, findsOneWidget);
    expect(
      find.descendant(of: find.byKey(const ValueKey('bab-9')), matching: mulai),
      findsOneWidget,
    );
  });

  testWidgets('AT-4: latihan offline masuk antrean TERTUNDA dan progres '
      'perkiraan naik tanpa jaringan', (tester) async {
    await isiData();
    await bukaBudi(tester);

    await ketuk(tester, find.widgetWithText(FilledButton, 'Mulai'));
    expect(find.text('Bab 9: Cerita 9'), findsOneWidget);
    expect(find.text('Budi pergi ke sawah bersama ayah.'), findsOneWidget);
    expect(find.text('Soal 1 dari 10'), findsOneWidget);
    await jawabSemua(tester, benar: 10);

    expect(find.text('Skor 100'), findsOneWidget);
    expect(find.byIcon(IkonJeniuzKids.bintang), findsNWidgets(3));
    final antrean = await db.select(db.antreanLatihan).get();
    expect(antrean, hasLength(1));
    final a = antrean.single;
    expect(isUuidV4(a.idPercobaanLokal), isTrue);
    expect(a.waktuKerjaAsli.toUtc(), sekarang);
    expect(a.status, StatusAntrean.tertunda);
    expect(a.idPendamping, _idWali);
    expect(a.idSiswa, idBudi);
    expect(a.idBab, _idBab(9));
    expect(a.skor, 100);

    await ketuk(tester, find.text('Kembali ke Peta Bab'));
    expect(
      find.text('9 dari 10 bab tuntas — Siap Asesmen Ulang'),
      findsOneWidget,
    );
    expect(find.text('1 latihan menunggu dikirim.'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('bab-10')),
        matching: find.widgetWithText(FilledButton, 'Mulai'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('pengulangan tanpa batas; skor rendah tidak menaikkan progres', (
    tester,
  ) async {
    await isiData();
    await bukaBudi(tester);

    await ketuk(tester, find.widgetWithText(FilledButton, 'Mulai'));
    await jawabSemua(tester, benar: 4);
    expect(find.text('Skor 40'), findsOneWidget);
    expect(find.byIcon(IkonJeniuzKids.bintang), findsOneWidget);
    expect(find.byIcon(IkonJeniuzKids.bintangKosong), findsNWidgets(2));

    await ketuk(tester, find.text('Ulangi Bab Ini'));
    expect(find.text('Soal 1 dari 10'), findsOneWidget);
    await jawabSemua(tester, benar: 7);
    expect(find.text('Skor 70'), findsOneWidget);

    await ketuk(tester, find.text('Kembali ke Peta Bab'));
    expect(
      find.text('8 dari 10 bab tuntas — 1 bab lagi menuju Siap Asesmen Ulang'),
      findsOneWidget,
    );
    expect(await db.select(db.antreanLatihan).get(), hasLength(2));
  });

  testWidgets('≤ 3 ketukan dari pilih profil sampai audio soal berbunyi', (
    tester,
  ) async {
    await isiData();
    var ketukan = await bukaBudi(tester);

    await ketuk(tester, find.widgetWithText(FilledButton, 'Mulai'));
    ketukan++;
    await ketuk(tester, find.text('Dengarkan'));
    ketukan++;

    expect(ketukan, lessThanOrEqualTo(3));
    expect(pemutar.diputar, [
      '/paket-uji/$_folderPaket/audio-${_idSoal(9, 1)}.mp3',
    ]);

    // Soal tanpa audio: tombol disembunyikan, audio lama dihentikan.
    final berhentiSebelum = pemutar.dihentikan;
    await ketuk(tester, find.byKey(const ValueKey('jawaban-A')));
    await ketuk(tester, find.text('Lanjut'));
    expect(find.text('Dengarkan'), findsNothing);
    expect(pemutar.dihentikan, greaterThan(berhentiSebelum));
  });

  testWidgets('kembali ke peta bab di tengah latihan tidak menyimpan '
      'percobaan', (tester) async {
    await isiData();
    await bukaBudi(tester);
    await ketuk(tester, find.widgetWithText(FilledButton, 'Mulai'));
    await ketuk(tester, find.byKey(const ValueKey('jawaban-A')));
    await ketuk(tester, find.text('Peta Bab'));
    expect(find.widgetWithText(FilledButton, 'Mulai'), findsOneWidget);
    expect(await db.select(db.antreanLatihan).get(), isEmpty);
  });

  testWidgets('paket belum diunduh: anak diminta memanggil pendamping', (
    tester,
  ) async {
    await isiData(denganPaket: false);
    await bukaBudi(tester);
    expect(
      find.text(
        'Latihan belum ada di HP ini. Minta pendamping mengunduh paket '
        'di dasbor.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('target sentuh ≥ 64 dp dan tanpa animasi berulang', (
    tester,
  ) async {
    await isiData();
    await bukaBudi(tester);

    void periksaTombol() {
      final tombol = find
          .descendant(
            of: find.byType(LayarLatihanAnak),
            matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
          )
          .evaluate()
          .toList();
      expect(tombol, isNotEmpty);
      for (final t in tombol) {
        final ukuran = tester.getSize(find.byWidget(t.widget));
        expect(
          ukuran.height,
          greaterThanOrEqualTo(TargetSentuh.anak),
          reason: '${t.widget} $ukuran',
        );
        expect(
          ukuran.width,
          greaterThanOrEqualTo(TargetSentuh.anak),
          reason: '${t.widget} $ukuran',
        );
      }
      // Bar progres tidak berjalan sendiri; pumpAndSettle selesai berarti tidak
      // ada animasi yang terus berulang.
      for (final bar in tester.widgetList<ProgressIndicator>(
        find.byType(ProgressIndicator),
      )) {
        expect(bar.value, isNotNull);
      }
      expect(tester.hasRunningAnimations, isFalse);
    }

    periksaTombol();
    await ketuk(tester, find.widgetWithText(FilledButton, 'Mulai'));
    await ketuk(tester, find.byKey(const ValueKey('jawaban-A')));
    periksaTombol();
    await jawabSemua(tester, benar: 10);
    periksaTombol();
  });
}
