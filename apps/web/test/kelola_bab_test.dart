import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:jeniuzkids_web/src/layar/kelola_bab.dart';

import 'layanan_rombel_palsu.dart';

RingkasanBab _ringkasan(int nomor, Level level, Kompetensi k, String judul) =>
    RingkasanBab(
      id: idUji(nomor),
      idLevel: level.kode,
      kategoriKompetensi: k.kode,
      nomorUrutBab: nomor % 100,
      judulBab: judul,
      ukuranPaketKb: 190,
    );

IsianSoal _soal(int nomor, {bool latihan = true, String? audio}) => IsianSoal(
  id: idUji(500 + nomor),
  peruntukanSoal: latihan ? 'LATIHAN_BAB' : 'ASESMEN_ULANG',
  jenisKompetensiSoal: 'PEMAHAMAN_ISI',
  pertanyaanTeks: 'Pertanyaan $nomor',
  kunciAudio: audio,
  opsiA: 'Sawah',
  opsiB: 'Pasar',
  opsiC: 'Sungai',
  kunciJawaban: 'A',
);

/// Server palsu. [galat] dilempar sekali oleh penyimpanan berikutnya.
class _LayananMateriPalsu implements LayananMateri {
  _LayananMateriPalsu({this.bab = const [], this.detail});

  List<RingkasanBab> bab;
  BabLengkap? detail;
  Object? galat;
  (IsianBab, List<IsianSoal>)? babTerkirim;
  IsianSoal? soalTerkirim;
  final unggahan = <JenisBerkasSoal>[];

  void _mungkinGagal() {
    final g = galat;
    galat = null;
    if (g != null) throw g;
  }

  @override
  Future<List<RingkasanBab>> daftarBab() async => bab;

  @override
  Future<BabLengkap> detailBab(UuidValue idBab) async => detail!;

  @override
  Future<BabLengkap> simpanBab(IsianBab bab, List<IsianSoal> soal) async {
    babTerkirim = (bab, [...soal]);
    _mungkinGagal();
    return BabLengkap(bab: bab, soal: soal, ukuranPaketKb: 12);
  }

  @override
  Future<BabLengkap> simpanSoal(IsianSoal soal) async {
    soalTerkirim = soal;
    _mungkinGagal();
    return detail!;
  }

  @override
  Future<String> unggahBerkas(JenisBerkasSoal jenis, Uint8List isi) async {
    unggahan.add(jenis);
    return 'materi/baru.mp3';
  }

  @override
  Future<Uint8List> berkas(String kunci) async =>
      Uint8List.fromList('ID3$kunci'.codeUnits);
}

class _PemutarPalsu implements PemutarSuara {
  final diputar = <(String, String)>[];

  @override
  Future<void> putar(Uint8List isi, {required String mime}) async =>
      diputar.add((String.fromCharCodes(isi), mime));
}

/// Kelola Bab & Soal (tiket 32, PRD §5.13).
void main() {
  final layananAwal = [
    _ringkasan(1, Level.level1, Kompetensi.literasi, 'Huruf Vokal'),
    _ringkasan(10, Level.level1, Kompetensi.numerasi, 'Menghitung Ayam'),
    _ringkasan(101, Level.level2, Kompetensi.literasi, 'Pergi ke Pasar'),
  ];
  final babLevel1 = BabLengkap(
    bab: IsianBab(
      id: idUji(1),
      idLevel: 'LEVEL_1',
      kategoriKompetensi: 'LITERASI',
      nomorUrutBab: 1,
      judulBab: 'Huruf Vokal',
    ),
    soal: [
      for (var i = 1; i <= 10; i++) _soal(i, audio: 'konten/$i.mp3'),
      _soal(11, latihan: false, audio: 'konten/11.mp3'),
      _soal(12, latihan: false, audio: 'konten/12.mp3'),
    ],
    ukuranPaketKb: 190,
  );

  late _LayananMateriPalsu layanan;
  late _PemutarPalsu pemutar;
  Uint8List? berkasDipilih;

  Future<void> buka(
    WidgetTester tester, {
    Size ukuran = const Size(1200, 3000),
  }) async {
    tester.view.physicalSize = ukuran;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          layananMateriProvider.overrideWithValue(layanan),
          pemutarSuaraProvider.overrideWithValue(pemutar),
          pemilihBerkasProvider.overrideWithValue((_) async => berkasDipilih),
        ],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const LayarKelolaBab(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  setUp(() {
    layanan = _LayananMateriPalsu(bab: layananAwal, detail: babLevel1);
    pemutar = _PemutarPalsu();
    berkasDipilih = null;
  });

  Future<void> ketuk(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> isi(WidgetTester tester, String label, String teks) =>
      tester.enterText(find.widgetWithText(TextFormField, label), teks);

  Future<void> isiSoalBaru(WidgetTester tester) async {
    await ketuk(
      tester,
      find.byType(DropdownButtonFormField<JenisKompetensiSoal>),
    );
    await ketuk(tester, find.text('Pemahaman Isi').last);
    await isi(tester, 'Pertanyaan', 'Ke mana Budi?');
    await isi(tester, 'Pilihan A', 'Sawah');
    await isi(tester, 'Pilihan B', 'Pasar');
    await isi(tester, 'Pilihan C', 'Sungai');
    await ketuk(tester, find.byType(DropdownButtonFormField<String>));
    await ketuk(tester, find.text('Pilihan B').last);
  }

  testWidgets('bab dikelompokkan per level dan kompetensi', (tester) async {
    await buka(tester);

    expect(find.text('Bab 1: Huruf Vokal'), findsOneWidget);
    expect(find.text('Bab 10: Menghitung Ayam'), findsOneWidget);
    expect(find.text('Bab 1: Pergi ke Pasar'), findsNothing);

    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Level 2'));
    expect(find.text('Bab 1: Pergi ke Pasar'), findsOneWidget);
    expect(find.text('Belum ada bab Numerasi di level ini.'), findsOneWidget);
  });

  testWidgets('bab baru: nomor diusulkan, soal dari formulir soal ikut '
      'terkirim, dan penolakan server tampil', (tester) async {
    await buka(tester);
    await ketuk(tester, find.widgetWithText(ChoiceChip, 'Level 2'));
    await ketuk(tester, find.text('Tambah Bab'));
    expect(find.widgetWithText(TextFormField, '2'), findsOneWidget);

    await isi(tester, 'Judul bab', 'Budi ke Sawah');
    await ketuk(tester, find.text('Tambah soal latihan'));
    await isiSoalBaru(tester);
    await ketuk(tester, find.text('Masukkan ke Bab'));
    expect(find.text('Soal latihan (1 dari 10)'), findsOneWidget);
    expect(find.text('1. Ke mana Budi?'), findsOneWidget);
    expect(layanan.soalTerkirim, isNull);

    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_JUMLAH_SOAL_TIDAK_SAH',
      kategori: 422,
      pesan: 'Satu bab berisi 10 soal latihan.',
    );
    await ketuk(tester, find.text('Simpan Bab'));
    expect(find.text('Satu bab berisi 10 soal latihan.'), findsOneWidget);

    await ketuk(tester, find.text('Simpan Bab'));
    final (bab, soal) = layanan.babTerkirim!;
    expect(bab.id, isNull);
    expect(bab.idLevel, 'LEVEL_2');
    expect(bab.nomorUrutBab, 2);
    expect(bab.judulBab, 'Budi ke Sawah');
    expect(bab.teksBacaan, isNull);
    expect(soal.single.kunciJawaban, 'B');
    expect(soal.single.peruntukanSoal, 'LATIHAN_BAB');
    expect(find.textContaining('sudah tersimpan (12 KB)'), findsOneWidget);
  });

  testWidgets('mengubah soal tersimpan langsung memakai simpanSoal', (
    tester,
  ) async {
    await buka(tester);
    await ketuk(tester, find.text('Bab 1: Huruf Vokal'));
    await ketuk(tester, find.text('3. Pertanyaan 3'));

    await ketuk(tester, find.text('Dengarkan'));
    expect(pemutar.diputar, [('ID3konten/3.mp3', 'audio/mpeg')]);

    await isi(tester, 'Pertanyaan', 'Huruf apa ini?');
    await ketuk(tester, find.text('Simpan Soal'));
    expect(layanan.soalTerkirim!.id, idUji(503));
    expect(layanan.soalTerkirim!.pertanyaanTeks, 'Huruf apa ini?');
    expect(find.text('3. Huruf apa ini?'), findsOneWidget);

    // Tidak ada yang belum tersimpan, jadi formulir bab bisa langsung ditutup.
    await ketuk(tester, find.byTooltip('Kembali'));
    expect(find.text('Bab 10: Menghitung Ayam'), findsOneWidget);
  });

  testWidgets('soal Level 1 tanpa rekaman suara ditahan; berkas salah jenis '
      'atau terlalu besar tidak diunggah', (tester) async {
    await buka(tester);
    await ketuk(tester, find.text('Bab 1: Huruf Vokal'));
    await ketuk(tester, find.text('1. Pertanyaan 1'));

    await ketuk(tester, find.text('Lepas rekaman suara'));
    await ketuk(tester, find.text('Simpan Soal'));
    expect(
      find.text('Soal Level 1 wajib punya rekaman suara.'),
      findsOneWidget,
    );
    expect(layanan.soalTerkirim, isNull);

    berkasDipilih = Uint8List.fromList('bukan audio'.codeUnits);
    await ketuk(tester, find.text('Pilih rekaman suara'));
    expect(find.textContaining('harus berupa berkas MP3'), findsOneWidget);

    berkasDipilih = Uint8List(51201)..setAll(0, 'ID3'.codeUnits);
    await ketuk(tester, find.text('Pilih rekaman suara'));
    expect(find.textContaining('paling besar 50 KB. Pakai'), findsOneWidget);
    expect(layanan.unggahan, isEmpty);

    berkasDipilih = Uint8List(1024)..setAll(0, 'ID3'.codeUnits);
    await ketuk(tester, find.text('Pilih rekaman suara'));
    expect(layanan.unggahan, [JenisBerkasSoal.audio]);
    await ketuk(tester, find.text('Simpan Soal'));
    expect(layanan.soalTerkirim!.kunciAudio, 'materi/baru.mp3');
  });

  testWidgets('pilihan kembar dan istilah klinis ditahan di formulir', (
    tester,
  ) async {
    await buka(tester);
    await ketuk(tester, find.text('Bab 1: Huruf Vokal'));
    await ketuk(tester, find.text('1. Pertanyaan 1'));

    await isi(tester, 'Pilihan B', 'Sawah');
    await isi(tester, 'Pertanyaan', 'Anak autisme');
    await ketuk(tester, find.text('Simpan Soal'));

    expect(find.text('Ketiga pilihan jawaban harus berbeda.'), findsOneWidget);
    expect(find.textContaining('istilah diagnosis'), findsOneWidget);
    expect(layanan.soalTerkirim, isNull);
  });

  testWidgets('menutup formulir yang belum disimpan minta konfirmasi', (
    tester,
  ) async {
    await buka(tester);
    await ketuk(tester, find.text('Bab 1: Huruf Vokal'));
    await ketuk(tester, find.byTooltip('Hapus soal asesmen ulang 2'));

    await ketuk(tester, find.byTooltip('Kembali'));
    expect(find.text('Tutup tanpa menyimpan?'), findsOneWidget);
    await ketuk(tester, find.text('Lanjut Mengisi'));
    expect(find.text('Simpan Bab'), findsOneWidget);

    await ketuk(tester, find.byTooltip('Kembali'));
    await ketuk(tester, find.text('Tutup'));
    expect(find.text('Simpan Bab'), findsNothing);
    expect(layanan.babTerkirim, isNull);
  });

  testWidgets('layar dan formulir muat di HP 360x640', (tester) async {
    await buka(tester, ukuran: const Size(360, 640));
    await ketuk(tester, find.text('Bab 1: Huruf Vokal'));
    await ketuk(tester, find.text('1. Pertanyaan 1'));
    expect(find.text('Simpan Soal'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
