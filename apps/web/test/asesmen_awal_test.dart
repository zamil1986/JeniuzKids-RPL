import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:jeniuzkids_web/src/layar/dasbor_guru.dart';

import 'layanan_rombel_palsu.dart';

typedef _Pengesahan = ({
  UuidValue idSiswa,
  Map<IndikatorObservasiLisan, double> observasi,
  Map<UuidValue, String> jawaban,
  Level level,
  String catatan,
});

/// Server palsu dengan dua soal diagnostik. [galat] dilempar sekali.
class _LayananPalsu implements LayananAsesmenAwal {
  _LayananPalsu(this._rombel);

  final LayananRombelPalsu _rombel;
  Object? galat;
  _Pengesahan? terkirim;

  void _mungkinGagal() {
    final g = galat;
    galat = null;
    if (g != null) throw g;
  }

  @override
  Future<List<SoalDiagnostik>> soalDiagnostik() async {
    _mungkinGagal();
    return [
      for (final (nomor, audio) in [(1, true), (2, false)])
        SoalDiagnostik(
          id: idUji(nomor),
          jenisKompetensiSoal: 'DEKODE_KATA',
          pertanyaanTeks: 'Pertanyaan $nomor',
          adaAudio: audio,
          opsiA: 'sapi $nomor',
          opsiB: 'sapu $nomor',
          opsiC: 'sepatu $nomor',
          kunciJawaban: 'B',
        ),
    ];
  }

  @override
  Future<Uint8List> audioDiagnostik(UuidValue idSoal) async {
    _mungkinGagal();
    return Uint8List.fromList('ID3'.codeUnits);
  }

  @override
  Future<HasilAsesmenAwal> sahkan({
    required UuidValue idSiswa,
    required Map<IndikatorObservasiLisan, double> observasi,
    required Map<UuidValue, String> jawaban,
    required Level level,
    required String catatan,
    required DateTime waktuMulai,
  }) async {
    _mungkinGagal();
    terkirim = (
      idSiswa: idSiswa,
      observasi: observasi,
      jawaban: jawaban,
      level: level,
      catatan: catatan,
    );
    _rombel.siswa = [
      for (final s in _rombel.siswa)
        s.id == idSiswa
            ? s.copyWith(idLevelAktif: level.kode, statusBelajar: 'BERLATIH')
            : s,
    ];
    return HasilAsesmenAwal(
      skorDiagnostik: 50,
      skorAwal: 56,
      idLevelRekomendasi: 'LEVEL_2',
      idLevelAktif: level.kode,
      statusBelajar: 'BERLATIH',
    );
  }
}

class _PemutarPalsu implements PemutarSuara {
  final diputar = <String>[];

  @override
  Future<void> putar(Uint8List isi, {required String mime}) async =>
      diputar.add(mime);
}

/// Layar 4 bagian asesmen awal (PRD §5.2, §9; tiket 31).
void main() {
  final iA = rombelUji(1, 'Kelas I-A');
  late LayananRombelPalsu rombel;
  late _LayananPalsu layanan;
  late _PemutarPalsu pemutar;

  setUp(() {
    rombel = LayananRombelPalsu(
      rombel: [iA],
      siswa: [
        siswaUji(11, 'Andi Kurniawan', rombel: iA),
        siswaUji(12, 'Budi Raharjo', rombel: iA, level: Level.level1),
        siswaUji(
          13,
          'Dewi Lestari',
          rombel: iA,
          keanggotaan: StatusKeanggotaan.pindah,
        ),
      ],
    );
    layanan = _LayananPalsu(rombel);
    pemutar = _PemutarPalsu();
  });

  Future<void> bukaDasbor(
    WidgetTester tester, {
    Size ukuran = const Size(1200, 3000),
  }) async {
    tester.view.physicalSize = ukuran;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          layananRombelProvider.overrideWithValue(rombel),
          layananAsesmenAwalProvider.overrideWithValue(layanan),
          pemutarSuaraProvider.overrideWithValue(pemutar),
        ],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const DasborGuru(
            sesi: Sesi(peran: Peran.guruKelas, namaLengkap: 'Ibu Siti Aminah'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> ketuk(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  /// Menyentuh slider pada posisi [skor] (0–100).
  Future<void> nilai(
    WidgetTester tester,
    IndikatorObservasiLisan indikator,
    double skor,
  ) async {
    final slider = find.byKey(ValueKey(indikator));
    await tester.ensureVisible(slider);
    await tester.pumpAndSettle();
    // Jalur slider Material berjarak 24 dp dari tepi kiri dan kanan.
    final kotak = tester.getRect(slider).deflate(24);
    await tester.tapAt(
      Offset(kotak.left + kotak.width * skor / 100, kotak.center.dy),
    );
    await tester.pumpAndSettle();
  }

  /// Observasi 70/60/65 dan satu dari dua soal benar → 56 → Level 2.
  Future<void> isiContohPrd(WidgetTester tester) async {
    await ketuk(tester, find.text('Asesmen Awal'));
    await nilai(tester, IndikatorObservasiLisan.ketepatanBunyi, 70);
    await nilai(tester, IndikatorObservasiLisan.kelancaranDekode, 60);
    await nilai(tester, IndikatorObservasiLisan.pemahamanMakna, 65);
    await ketuk(tester, find.text('B. sapu 1'));
    await ketuk(tester, find.text('A. sapi 2'));
  }

  bool bisaDitekan(WidgetTester tester, String label) => tester
      .widget<FilledButton>(find.widgetWithText(FilledButton, label))
      .enabled;

  testWidgets('tombol hanya ada untuk siswa aktif yang belum asesmen awal', (
    tester,
  ) async {
    await bukaDasbor(tester);

    expect(find.text('Asesmen Awal'), findsOneWidget);
    expect(find.bySemanticsLabel('Asesmen Awal Andi Kurniawan'), findsOne);
  });

  testWidgets('rekomendasi berubah saat guru mengisi; pengesahan sesuai '
      'rekomendasi memuat ulang dasbor', (tester) async {
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Asesmen Awal'));
    expect(bisaDitekan(tester, 'Sahkan'), isFalse);
    expect(find.text('Belum dinilai'), findsNWidgets(3));

    await nilai(tester, IndikatorObservasiLisan.ketepatanBunyi, 70);
    await nilai(tester, IndikatorObservasiLisan.kelancaranDekode, 60);
    expect(bisaDitekan(tester, 'Sahkan'), isFalse);
    await nilai(tester, IndikatorObservasiLisan.pemahamanMakna, 65);
    expect(find.text('Skor awal 26'), findsOneWidget);
    expect(bisaDitekan(tester, 'Sahkan Level 1'), isTrue);

    await ketuk(tester, find.text('B. sapu 1'));
    expect(find.text('Skor awal 56'), findsOneWidget);
    expect(
      find.text('Skor soal diagnostik 50 (1 dari 2 soal terjawab)'),
      findsOneWidget,
    );

    await ketuk(tester, find.text('Sahkan Level 2'));
    final kirim = layanan.terkirim!;
    expect(kirim.idSiswa, idUji(11));
    expect(kirim.observasi, {
      IndikatorObservasiLisan.ketepatanBunyi: 70,
      IndikatorObservasiLisan.kelancaranDekode: 60,
      IndikatorObservasiLisan.pemahamanMakna: 65,
    });
    expect(kirim.jawaban, {idUji(1): 'B'});
    expect(kirim.level, Level.level2);
    expect(
      find.text('Andi sekarang di Level 2 dan sudah bisa berlatih.'),
      findsOneWidget,
    );
    expect(find.text('Level 2, Progres Level 0%'), findsOneWidget);
    expect(find.text('Asesmen Awal'), findsNothing);
  });

  testWidgets('skor 0 bisa dipilih, dan jawaban bisa dibatalkan', (
    tester,
  ) async {
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Asesmen Awal'));

    for (final i in IndikatorObservasiLisan.values) {
      await nilai(tester, i, 0);
    }
    expect(find.text('Belum dinilai'), findsNothing);
    expect(find.text('Skor awal 0'), findsOneWidget);

    await ketuk(tester, find.text('B. sapu 1'));
    expect(find.text('Skor awal 30'), findsOneWidget);
    await ketuk(tester, find.text('B. sapu 1'));
    expect(find.text('Skor awal 0'), findsOneWidget);
  });

  testWidgets('level berbeda dari saran wajib bercatatan, dan istilah klinis '
      'langsung memblokir Sahkan', (tester) async {
    await bukaDasbor(tester);
    await isiContohPrd(tester);
    expect(bisaDitekan(tester, 'Sahkan Level 2'), isTrue);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Level 1'));
    expect(
      find.text('Levelnya berbeda dari saran. Tulis alasannya.'),
      findsOneWidget,
    );
    expect(bisaDitekan(tester, 'Sahkan Level 1'), isFalse);

    final catatan = find.widgetWithText(TextField, 'Catatan pedagogis');
    await tester.enterText(catatan, 'Sepertinya Disleksia');
    await tester.pumpAndSettle();
    expect(find.textContaining('istilah diagnosis ini: disleksia'), findsOne);
    expect(bisaDitekan(tester, 'Sahkan Level 1'), isFalse);

    await tester.enterText(catatan, 'Masih mengeja suku kata.');
    await tester.pumpAndSettle();
    await ketuk(tester, find.text('Sahkan Level 1'));
    expect(layanan.terkirim!.level, Level.level1);
    expect(layanan.terkirim!.catatan, 'Masih mengeja suku kata.');
  });

  testWidgets('penolakan server tampil dan isian tidak hilang', (tester) async {
    await bukaDasbor(tester);
    await isiContohPrd(tester);

    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_PREREQUISITE_NOT_MET',
      kategori: 422,
      pesan: 'Langkah ini belum bisa dilakukan.',
    );
    await ketuk(tester, find.text('Sahkan Level 2'));
    expect(find.text('Langkah ini belum bisa dilakukan.'), findsOneWidget);
    expect(find.text('Skor awal 56'), findsOneWidget);

    await ketuk(tester, find.byTooltip('Kembali'));
    expect(find.text('Tutup tanpa menyimpan?'), findsOneWidget);
    await ketuk(tester, find.text('Tutup'));
    expect(layanan.terkirim, isNull);
    expect(find.text('Dasbor Guru'), findsOneWidget);
  });

  testWidgets('rekaman suara soal diputar; galatnya tampil di soal itu', (
    tester,
  ) async {
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Asesmen Awal'));
    expect(find.text('Dengarkan'), findsOneWidget);

    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_TIDAK_BERHAK',
      kategori: 403,
      pesan: 'Rekaman tidak bisa dibuka.',
    );
    await ketuk(tester, find.text('Dengarkan'));
    expect(find.text('Rekaman tidak bisa dibuka.'), findsOneWidget);

    await ketuk(tester, find.text('Dengarkan'));
    expect(pemutar.diputar, ['audio/mpeg']);
    expect(find.text('Rekaman tidak bisa dibuka.'), findsNothing);
  });

  testWidgets('soal yang gagal dimuat bisa dicoba lagi', (tester) async {
    await bukaDasbor(tester);
    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_TIDAK_BERHAK',
      kategori: 403,
      pesan: 'Soal tidak bisa dibuka.',
    );
    await ketuk(tester, find.text('Asesmen Awal'));
    expect(find.text('Soal tidak bisa dibuka.'), findsOneWidget);

    await ketuk(tester, find.text('Coba lagi'));
    expect(find.text('1. Pertanyaan 1'), findsOneWidget);
  });

  testWidgets('layar muat di HP 360x640', (tester) async {
    await bukaDasbor(tester, ukuran: const Size(360, 640));
    await isiContohPrd(tester);
    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Level 3'));

    expect(find.text('Skor awal 56'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
