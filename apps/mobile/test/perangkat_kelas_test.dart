import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/keadaan/jam.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/pemutar_audio.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _idSesi = UuidValue.fromString('d1000000-0000-4000-8000-000000000001');
final _idSoal1 = UuidValue.fromString('c1000000-0000-4000-8000-000000000001');
final _idSoal2 = UuidValue.fromString('c1000000-0000-4000-8000-000000000002');
const _tokenBenar = '4821';

SoalAsesmenUlang _soal(
  UuidValue id,
  String pertanyaan, {
  String? audio,
  String? bacaan,
}) =>
    SoalAsesmenUlang(
      id: id,
      idBab: UuidValue.fromString('b1000000-0000-4000-8000-000000000001'),
      nomorUrutBab: 1,
      kategoriKompetensi: 'LITERASI',
      teksBacaan: bacaan,
      pertanyaanTeks: pertanyaan,
      urlAudioPrompt: audio,
      opsiA: 'sapi',
      opsiB: 'padi',
      opsiC: 'topi',
    );

/// Server palsu untuk tiga RPC Layar 6. Memanggil method lain (mis. daftar
/// siswa) menggagalkan uji.
class _Server {
  bool offline = false;
  int permintaanAudio = 0;
  final tokenDicoba = <String>[];
  final kiriman = <Map<String, dynamic>>[];

  /// Bila diisi, `masukSesi` / `kirimJawaban` ditolak dengan galat ini.
  GalatJeniuzKids? galatMasuk;
  GalatJeniuzKids? galatKirim;

  /// Bila diisi, jawaban `audioSoal` menunggu ini selesai.
  Completer<void>? tahanAudio;

  late final klien = MockClient((req) async {
    if (offline) throw const SocketException('tidak ada jaringan');
    final isi = jsonDecode(req.body) as Map<String, dynamic>;
    switch (req.url.pathSegments.last) {
      case 'masukSesi':
        final token = isi['token'] as String;
        tokenDicoba.add(token);
        if (galatMasuk case final galat?) return _galat(galat);
        if (token != _tokenBenar) {
          return _galat(_galatKode('ERR_PREREQUISITE_NOT_MET', 422));
        }
        return _jawab(
          SesiAsesmenMasuk(
            idSesi: _idSesi,
            namaPanggilan: 'Budi',
            soal: [
              _soal(_idSoal1, 'Mana hewan?', audio: 'konten/audio/1.mp3'),
              _soal(
                _idSoal2,
                'Mana tanaman?',
                bacaan: 'Pak Darto menanam padi di sawah.',
              ),
            ],
          ),
        );
      case 'audioSoal':
        permintaanAudio++;
        await tahanAudio?.future;
        return _jawab(ByteData.sublistView(Uint8List.fromList([7, 8, 9])));
      case 'kirimJawaban':
        if (galatKirim case final galat?) return _galat(galat);
        kiriman.add(isi);
        return _jawab(null);
      case final lain:
        throw StateError('method tidak dikenal: $lain');
    }
  });

  static http.Response _jawab(Object? isi) => http.Response.bytes(
        utf8.encode(SerializationManager.encode(isi)),
        200,
      );

  static http.Response _galat(GalatJeniuzKids galat) =>
      http.Response(Protocol().encodeWithType(galat), 400);
}

GalatJeniuzKids _galatKode(String kode, int kategori) =>
    GalatJeniuzKids(kode: kode, kategori: kategori, pesan: 'pesan server');

class _PemutarPalsu implements PemutarAudio {
  final diputar = <List<int>>[];
  int dihentikan = 0;
  bool rusak = false;

  @override
  Future<void> putar(SumberAudio sumber) async {
    if (rusak) throw const GagalMemutarAudio('rusak');
    diputar.add((sumber as AudioByte).isi);
  }

  @override
  Future<void> berhenti() async => dihentikan++;
}

void main() {
  late _Server server;
  late _PemutarPalsu pemutar;
  late DateTime sekarang;

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'sesi': jsonEncode({
        'idPengguna': '11111111-2222-4333-8444-555555555555',
        'peran': 'PERANGKAT_KELAS',
        'namaLengkap': 'Tablet Kelas III-A',
        'username': 'perangkat_3a',
      }),
    });
    server = _Server();
    pemutar = _PemutarPalsu();
    sekarang = DateTime.utc(2026, 12, 10, 8);
  });

  Future<void> buka(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server.klien),
          pemutarAudioProvider.overrideWithValue(pemutar),
          jamProvider.overrideWithValue(() => sekarang),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> ketikToken(WidgetTester tester, String token) async {
    for (final angka in token.characters) {
      final tombol = find.widgetWithText(OutlinedButton, angka);
      await tester.ensureVisible(tombol);
      await tester.tap(tombol);
      await tester.pump();
    }
    await tester.pumpAndSettle();
  }

  Future<void> ketuk(WidgetTester tester, String teks) async {
    final target = find.text(teks);
    await tester.ensureVisible(target);
    await tester.tap(target);
    await tester.pumpAndSettle();
  }

  Future<void> bukaSoalPertama(WidgetTester tester) async {
    await buka(tester);
    await ketikToken(tester, _tokenBenar);
    await ketuk(tester, 'Mulai');
  }

  bool tombolAktif(WidgetTester tester, String teks) => tester
      .widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text(teks),
          matching: find.bySubtype<ButtonStyleButton>(),
        ),
      )
      .enabled;

  testWidgets('token → sapaan → soal → jawaban terkirim → numpad kosong lagi',
      (tester) async {
    await buka(tester);
    await ketikToken(tester, _tokenBenar);
    expect(find.text('Halo, Budi! Siap mulai?'), findsOneWidget);

    await ketuk(tester, 'Mulai');
    expect(find.text('Soal 1 dari 2'), findsOneWidget);
    expect(find.text('Mana hewan?'), findsOneWidget);
    expect(tombolAktif(tester, 'Lanjut'), isFalse);

    // Pilihan masih bisa diganti sebelum lanjut.
    await ketuk(tester, 'topi');
    await ketuk(tester, 'sapi');
    await ketuk(tester, 'Lanjut');
    expect(find.text('Soal 2 dari 2'), findsOneWidget);
    await ketuk(tester, 'padi');
    await ketuk(tester, 'Kirim jawaban');

    expect(server.kiriman, hasLength(1));
    expect(server.kiriman.single['idSesi'], _idSesi.uuid);
    expect(
      {
        for (final j in server.kiriman.single['jawaban'] as List)
          (j as Map)['idSoal']: j['jawaban'],
      },
      {_idSoal1.uuid: 'A', _idSoal2.uuid: 'B'},
    );
    expect(
      find.text('Jawaban terkirim, kembalikan ke Bu Guru'),
      findsOneWidget,
    );

    await ketuk(tester, 'Selesai');
    expect(find.text('Ketik token dari Bu Guru'), findsOneWidget);
    expect(find.textContaining('Budi'), findsNothing);
    expect(tester.widget<Numpad>(find.byType(Numpad)).isi, isEmpty);
  });

  testWidgets('teks bacaan tampil di atas pertanyaan yang membutuhkannya',
      (tester) async {
    await bukaSoalPertama(tester);
    final bacaan = find.text('Pak Darto menanam padi di sawah.');
    expect(bacaan, findsNothing);

    await ketuk(tester, 'sapi');
    await ketuk(tester, 'Lanjut');
    expect(bacaan, findsOneWidget);
    expect(
      tester.getBottomLeft(bacaan).dy,
      lessThan(tester.getTopLeft(find.text('Mana tanaman?')).dy),
    );
  });

  testWidgets('di HP kecil, soal berikutnya dibuka dari bacaannya',
      (tester) async {
    tester.view
      ..physicalSize = const Size(360, 640)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await bukaSoalPertama(tester);
    await ketuk(tester, 'sapi');
    await ketuk(tester, 'Lanjut');

    expect(
      find.text('Pak Darto menanam padi di sawah.').hitTestable(),
      findsOneWidget,
    );
    expect(find.text('Soal 2 dari 2').hitTestable(), findsOneWidget);
  });

  testWidgets(
      'di setiap tahap: tanpa skor, dan semua tombol minimal 64 × 64 dp',
      (tester) async {
    tester.view
      ..physicalSize = const Size(360, 640)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    void periksaLayar(String tahap) {
      final tombol = find.bySubtype<ButtonStyleButton>();
      expect(tombol, findsWidgets, reason: tahap);
      for (final e in tombol.evaluate()) {
        final ukuran = e.size!;
        expect(ukuran.width, greaterThanOrEqualTo(64), reason: tahap);
        expect(ukuran.height, greaterThanOrEqualTo(64), reason: tahap);
      }
      expect(
        find.textContaining(
          RegExp(r'skor|nilai|benar|salah|bintang|\d+ ?%', caseSensitive: false),
        ),
        findsNothing,
        reason: tahap,
      );
    }

    await buka(tester);
    periksaLayar('numpad');
    await ketikToken(tester, _tokenBenar);
    periksaLayar('sapaan');
    await ketuk(tester, 'Mulai');
    periksaLayar('soal beraudio');
    await ketuk(tester, 'sapi');
    await ketuk(tester, 'Lanjut');
    await ketuk(tester, 'padi');
    periksaLayar('soal terakhir');
    await ketuk(tester, 'Kirim jawaban');
    periksaLayar('terkirim');
  });

  group('Token salah', () {
    testWidgets('5 kali salah → numpad terkunci 60 detik dengan hitung mundur',
        (tester) async {
      await buka(tester);
      for (var i = 0; i < 4; i++) {
        await ketikToken(tester, '0000');
        expect(find.textContaining('Token belum benar'), findsOneWidget);
      }
      await ketikToken(tester, '0000');
      expect(find.textContaining('Tunggu 60 detik'), findsOneWidget);
      expect(tombolAktif(tester, '4'), isFalse);

      sekarang = sekarang.add(const Duration(seconds: 25));
      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining('Tunggu 35 detik'), findsOneWidget);

      // Menutup aplikasi tidak menghapus jeda.
      await buka(tester);
      expect(find.textContaining('Tunggu 35 detik'), findsOneWidget);

      sekarang = sekarang.add(const Duration(seconds: 35));
      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining('Tunggu'), findsNothing);
      expect(server.tokenDicoba, hasLength(5));
      await ketikToken(tester, _tokenBenar);
      expect(find.text('Halo, Budi! Siap mulai?'), findsOneWidget);
    });

    testWidgets('penguncian dari server (429) juga mengunci numpad',
        (tester) async {
      server.galatMasuk = _galatKode('ERR_TERLALU_BANYAK_PERCOBAAN', 429);
      await buka(tester);
      await ketikToken(tester, _tokenBenar);

      expect(find.textContaining('Tunggu 60 detik'), findsOneWidget);
      expect(tombolAktif(tester, '4'), isFalse);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('saat offline, token tidak dihitung salah', (tester) async {
      await buka(tester);
      server.offline = true;
      for (var i = 0; i < 6; i++) {
        await ketikToken(tester, _tokenBenar);
        expect(
          find.textContaining('Perangkat belum tersambung ke server'),
          findsOneWidget,
        );
      }

      server.offline = false;
      await ketikToken(tester, _tokenBenar);
      expect(find.text('Halo, Budi! Siap mulai?'), findsOneWidget);
    });
  });

  group('Kirim jawaban', () {
    Future<void> jawabSemua(WidgetTester tester) async {
      await bukaSoalPertama(tester);
      await ketuk(tester, 'sapi');
      await ketuk(tester, 'Lanjut');
      await ketuk(tester, 'padi');
    }

    testWidgets('offline → pesan jelas, jawaban tetap ada, bisa dikirim lagi',
        (tester) async {
      await jawabSemua(tester);
      server.offline = true;
      await ketuk(tester, 'Kirim jawaban');

      expect(
        find.textContaining('Perangkat belum tersambung ke server'),
        findsOneWidget,
      );
      expect(find.textContaining('Jawabanmu tetap aman'), findsOneWidget);
      expect(find.text('Ketik token lain'), findsNothing);

      server.offline = false;
      await ketuk(tester, 'Kirim jawaban');
      expect(
        [
          for (final j in server.kiriman.single['jawaban'] as List)
            (j as Map)['jawaban'],
        ],
        ['A', 'B'],
      );
      expect(find.textContaining('Jawaban terkirim'), findsOneWidget);
    });

    testWidgets('ditolak server → panggil Bu Guru, dan bisa ke token lain',
        (tester) async {
      await jawabSemua(tester);
      server.galatKirim = _galatKode('ERR_PREREQUISITE_NOT_MET', 422);
      await ketuk(tester, 'Kirim jawaban');

      expect(
        find.text('Jawaban belum bisa diterima. Panggil Bu Guru.'),
        findsOneWidget,
      );
      await ketuk(tester, 'Ketik token lain');
      expect(find.text('Ketik token dari Bu Guru'), findsOneWidget);
    });
  });

  group('Audio soal', () {
    testWidgets('"Dengarkan" memutar audio soal dan bisa diulang saat offline',
        (tester) async {
      await bukaSoalPertama(tester);
      await ketuk(tester, 'Dengarkan');
      expect(pemutar.diputar, [
        [7, 8, 9],
      ]);

      server.offline = true;
      await ketuk(tester, 'Dengarkan');
      expect(pemutar.diputar, hasLength(2));
      expect(server.permintaanAudio, 1);
    });

    testWidgets('soal tanpa audio tidak menampilkan tombol; pindah soal '
        'menghentikan audio', (tester) async {
      await bukaSoalPertama(tester);
      await ketuk(tester, 'sapi');
      await ketuk(tester, 'Lanjut');

      expect(pemutar.dihentikan, 1);
      expect(find.text('Dengarkan'), findsNothing);
    });

    testWidgets('audio yang datang setelah pindah soal tidak diputar',
        (tester) async {
      server.tahanAudio = Completer();
      await bukaSoalPertama(tester);
      await ketuk(tester, 'Dengarkan');
      await ketuk(tester, 'sapi');
      await ketuk(tester, 'Lanjut');
      server.tahanAudio!.complete();
      await tester.pumpAndSettle();

      expect(pemutar.diputar, isEmpty);
      expect(find.text('Soal 2 dari 2'), findsOneWidget);
    });

    testWidgets('gagal diambil atau diputar → pesan, pilihan tidak hilang',
        (tester) async {
      await bukaSoalPertama(tester);
      await ketuk(tester, 'sapi');
      server.offline = true;
      await ketuk(tester, 'Dengarkan');
      expect(find.textContaining('Suara belum bisa diambil'), findsOneWidget);
      expect(tombolAktif(tester, 'Lanjut'), isTrue);

      server.offline = false;
      pemutar.rusak = true;
      await ketuk(tester, 'Dengarkan');
      expect(find.textContaining('Suara belum bisa diputar'), findsOneWidget);
      expect(tombolAktif(tester, 'Lanjut'), isTrue);
    });
  });
}
