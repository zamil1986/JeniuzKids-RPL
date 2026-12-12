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
  UuidValue idSesi,
  Map<IndikatorObservasiLisan, double> observasi,
  String catatan,
});

/// Server palsu: satu sesi per siswa. [status] dan [skorPerBab] diatur uji
/// untuk meniru Perangkat Kelas. [galat] dilempar sekali.
class _LayananPalsu implements LayananAsesmenUlang {
  _LayananPalsu(this._rombel);

  final LayananRombelPalsu _rombel;
  Object? galat;
  String status = 'MENUNGGU';
  Level level = Level.level2;
  List<SkorBabSesi> skorPerBab = const [];
  int jumlahToken = 0;
  int jumlahTinjauan = 0;
  _Pengesahan? terkirim;
  HasilAsesmenUlang? hasil;

  void _mungkinGagal() {
    final g = galat;
    galat = null;
    if (g != null) throw g;
  }

  @override
  Future<TokenSesiAsesmen> buatToken(UuidValue idSiswa) async {
    _mungkinGagal();
    jumlahToken++;
    status = 'MENUNGGU';
    return TokenSesiAsesmen(
      idSesi: idUji(900 + jumlahToken),
      token: jumlahToken == 1 ? '4821' : '7310',
      kedaluwarsaPada: DateTime.now().toUtc().add(masaBerlakuTokenSesi),
    );
  }

  @override
  Future<TinjauanSesiAsesmen> tinjauan(UuidValue idSesi) async {
    _mungkinGagal();
    jumlahTinjauan++;
    return TinjauanSesiAsesmen(
      idSesi: idSesi,
      idSiswa: idUji(12),
      namaPanggilan: 'Budi',
      idLevelDiuji: level.kode,
      statusSesi: status,
      kedaluwarsaPada: DateTime.now().toUtc().add(masaBerlakuTokenSesi),
      skorPerBab: status == 'DIKIRIM' || status == 'DISAHKAN'
          ? skorPerBab
          : const [],
    );
  }

  @override
  Future<HasilAsesmenUlang> sahkan(
    UuidValue idSesi, {
    required Map<IndikatorObservasiLisan, double> observasi,
    required String catatan,
  }) async {
    _mungkinGagal();
    terkirim = (idSesi: idSesi, observasi: {...observasi}, catatan: catatan);
    final h = hasil!;
    _rombel.siswa = [
      for (final s in _rombel.siswa)
        s.id == idUji(12)
            ? s.copyWith(
                idLevelAktif: h.idLevelAktifBaru,
                statusBelajar: h.statusBelajarBaru,
                persentaseProgres: 0,
                perluPendampinganKhusus: h.perluPendampinganKhusus,
              )
            : s,
    ];
    return h;
  }
}

SkorBabSesi _bab(int nomor, double skor) => SkorBabSesi(
  idBab: idUji(100 + nomor),
  nomorUrutBab: nomor,
  kategoriKompetensi: 'LITERASI',
  judulBab: 'Judul $nomor',
  skor: skor,
);

/// Layar 4 bagian asesmen ulang (PRD §5.6, §5.7, §9; tiket 42).
void main() {
  final iA = rombelUji(1, 'Kelas I-A');
  late LayananRombelPalsu rombel;
  late _LayananPalsu layanan;

  SiswaRombel budi({Level level = Level.level2, SesiAsesmenRingkas? sesi}) =>
      siswaUji(
        12,
        'Budi Raharjo',
        rombel: iA,
        level: level,
        statusBelajar: StatusBelajar.siapAsesmenUlang,
        progres: 90,
      ).copyWith(sesiAsesmenTerakhir: sesi);

  setUp(() {
    rombel = LayananRombelPalsu(
      rombel: [iA],
      siswa: [
        siswaUji(11, 'Andi Kurniawan', rombel: iA, level: Level.level1),
        budi(),
        siswaUji(
          13,
          'Dewi Lestari',
          rombel: iA,
          level: Level.level1,
          statusBelajar: StatusBelajar.siapAsesmenUlang,
          keanggotaan: StatusKeanggotaan.pindah,
        ),
      ],
    );
    layanan = _LayananPalsu(rombel);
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
          layananAsesmenUlangProvider.overrideWithValue(layanan),
        ],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const DasborGuru(
            sesi: Sesi(peran: Peran.guruKelas, namaLengkap: 'Ibu Siti Aminah'),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
  }

  /// Layar ini berpolling, jadi `pumpAndSettle` tidak pernah selesai.
  Future<void> tunggu(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> ketuk(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tunggu(tester);
    await tester.tap(finder);
    await tunggu(tester);
  }

  /// Perangkat Kelas berpindah ke [status]; layar mengetahuinya pada
  /// pemeriksaan berikutnya.
  Future<void> perangkat(WidgetTester tester, String status) async {
    layanan.status = status;
    await tester.pump(jedaPeriksaSesi);
    await tunggu(tester);
  }

  bool bisaDitekan(WidgetTester tester, String label) => tester
      .widget<FilledButton>(find.widgetWithText(FilledButton, label))
      .enabled;

  testWidgets('Buat Token hanya untuk siswa aktif yang Siap Asesmen Ulang; '
      'token tampil besar dengan hitung mundur 60 menit', (tester) async {
    await bukaDasbor(tester);
    expect(find.text('Buat Token'), findsOneWidget);
    expect(find.bySemanticsLabel('Buat Token Budi Raharjo'), findsOne);

    await ketuk(tester, find.text('Buat Token'));
    expect(layanan.jumlahToken, 1);
    expect(find.text('4821'), findsOneWidget);
    expect(find.text('Berlaku 60 menit lagi'), findsOneWidget);
    expect(find.textContaining('Perangkat Kelas'), findsWidgets);
  });

  testWidgets('status sesi diperbarui lewat polling: Menunggu → Dikerjakan '
      '→ Dikirim, lalu polling berhenti', (tester) async {
    layanan.skorPerBab = [_bab(1, 90), _bab(2, 55)];
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    expect(find.text('Menunggu siswa memasukkan token'), findsOneWidget);

    await perangkat(tester, 'DIKERJAKAN');
    expect(find.text('Siswa sedang mengerjakan soal'), findsOneWidget);
    expect(find.text('4821'), findsNothing);

    await perangkat(tester, 'DIKIRIM');
    expect(find.text('Nilai Total 72,5'), findsOneWidget);
    final sesudahDikirim = layanan.jumlahTinjauan;
    await tester.pump(jedaPeriksaSesi * 3);
    expect(layanan.jumlahTinjauan, sesudahDikirim);
  });

  testWidgets('Level 2 gagal: rincian skor per bab, Nilai Total, bab yang '
      'akan Remedial Bab, lalu pengesahan memuat ulang dasbor', (tester) async {
    layanan.skorPerBab = [_bab(1, 90), _bab(2, 55)];
    layanan.hasil = HasilAsesmenUlang(
      nilaiTotal: 72.5,
      keputusanAsesmen: 'TETAP_PADA_LEVEL_REMEDIAL',
      idLevelAktifBaru: 'LEVEL_2',
      statusBelajarBaru: 'REMEDIAL_BAB',
      rincianSkorPerBab: {idUji(101).uuid: 90, idUji(102).uuid: 55},
      daftarBabRemedial: [idUji(102)],
      perluPendampinganKhusus: false,
    );
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    await perangkat(tester, 'DIKIRIM');

    expect(find.text('Literasi Bab 1: Judul 1'), findsOneWidget);
    expect(find.text('90'), findsOneWidget);
    expect(find.text('55'), findsOneWidget);
    expect(find.text('Nilai Total 72,5'), findsOneWidget);
    expect(
      find.text('Belum lulus. Remedial Bab: Literasi Bab 2.'),
      findsOneWidget,
    );
    expect(find.text('Membaca lisan'), findsNothing);

    await tester.enterText(
      find.widgetWithText(TextField, 'Catatan pedagogis'),
      'Bab 2 perlu latihan suku kata tertutup.',
    );
    await ketuk(tester, find.text('Sahkan Remedial Bab'));
    expect(layanan.terkirim!.idSesi, idUji(901));
    expect(layanan.terkirim!.observasi, isEmpty);
    expect(
      layanan.terkirim!.catatan,
      'Bab 2 perlu latihan suku kata tertutup.',
    );
    expect(find.text('Asesmen ulang Budi disahkan: Remedial Bab.'), findsOne);
    expect(find.text('Buat Token'), findsNothing);
  });

  testWidgets('Level 1: observasi lisan wajib sebelum Nilai Total dan Sahkan; '
      'lulus → Sahkan Naik ke Level 2', (tester) async {
    rombel.siswa = [budi(level: Level.level1)];
    layanan
      ..level = Level.level1
      ..skorPerBab = [_bab(1, 85), _bab(2, 85)]
      ..hasil = HasilAsesmenUlang(
        nilaiTotal: 85,
        keputusanAsesmen: 'NAIK_LEVEL',
        idLevelAktifBaru: 'LEVEL_2',
        statusBelajarBaru: 'BERLATIH',
        rincianSkorPerBab: {idUji(101).uuid: 85, idUji(102).uuid: 85},
        daftarBabRemedial: const [],
        perluPendampinganKhusus: false,
      );
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    await perangkat(tester, 'DIKIRIM');

    expect(find.text('Membaca lisan'), findsOneWidget);
    expect(
      find.text('Isi ketiga penilaian membaca lisan dulu.'),
      findsOneWidget,
    );
    expect(bisaDitekan(tester, 'Sahkan'), isFalse);

    for (final i in IndikatorObservasiLisan.values) {
      final slider = find.byKey(ValueKey(i));
      await tester.ensureVisible(slider);
      await tunggu(tester);
      final kotak = tester.getRect(slider).deflate(24);
      await tester.tapAt(
        Offset(kotak.left + kotak.width * 0.85, kotak.center.dy),
      );
      await tunggu(tester);
    }
    expect(find.text('Nilai Total 85'), findsOneWidget);
    expect(find.text('Lulus. Budi naik ke Level 2.'), findsOneWidget);

    await ketuk(tester, find.text('Sahkan Naik ke Level 2'));
    expect(layanan.terkirim!.observasi, {
      for (final i in IndikatorObservasiLisan.values) i: 85.0,
    });
    expect(
      find.text('Asesmen ulang Budi disahkan: naik ke Level 2.'),
      findsOne,
    );
  });

  testWidgets('catatan dengan istilah klinis langsung memblokir Sahkan', (
    tester,
  ) async {
    layanan.skorPerBab = [_bab(1, 90), _bab(2, 55)];
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    await perangkat(tester, 'DIKIRIM');

    await tester.enterText(
      find.widgetWithText(TextField, 'Catatan pedagogis'),
      'Sepertinya Disleksia',
    );
    await tunggu(tester);
    expect(find.textContaining('istilah diagnosis ini: disleksia'), findsOne);
    expect(bisaDitekan(tester, 'Sahkan Remedial Bab'), isFalse);
  });

  testWidgets('penolakan server tampil di layar', (tester) async {
    layanan.skorPerBab = [_bab(1, 90), _bab(2, 55)];
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    await perangkat(tester, 'DIKIRIM');

    layanan.galat = GalatJeniuzKids(
      kode: 'ERR_PREREQUISITE_NOT_MET',
      kategori: 422,
      pesan: 'Langkah ini belum bisa dilakukan.',
    );
    await ketuk(tester, find.text('Sahkan Remedial Bab'));
    expect(find.text('Langkah ini belum bisa dilakukan.'), findsOneWidget);
    expect(layanan.terkirim, isNull);
  });

  testWidgets('setelah dimuat ulang, sesi yang sudah dikerjakan bisa '
      'ditinjau tanpa token baru', (tester) async {
    layanan
      ..status = 'DIKIRIM'
      ..skorPerBab = [_bab(1, 90), _bab(2, 55)];
    rombel.siswa = [
      budi(
        sesi: SesiAsesmenRingkas(
          idSesi: idUji(950),
          statusSesi: 'DIKIRIM',
          kedaluwarsaPada: DateTime.now().toUtc(),
        ),
      ),
    ];
    await bukaDasbor(tester);
    expect(find.text('Buat Token'), findsNothing);

    await ketuk(tester, find.text('Tinjau Asesmen Ulang'));
    expect(layanan.jumlahToken, 0);
    expect(find.text('Nilai Total 72,5'), findsOneWidget);
  });

  testWidgets('token kedaluwarsa → Buat Token Baru', (tester) async {
    await bukaDasbor(tester);
    await ketuk(tester, find.text('Buat Token'));
    await perangkat(tester, 'KEDALUWARSA');

    expect(find.text('4821'), findsNothing);
    await ketuk(tester, find.text('Buat Token Baru'));
    expect(layanan.jumlahToken, 2);
    expect(find.text('7310'), findsOneWidget);
  });

  testWidgets('layar muat di HP 360x640', (tester) async {
    layanan.skorPerBab = [_bab(1, 90), _bab(2, 55)];
    await bukaDasbor(tester, ukuran: const Size(360, 640));
    await ketuk(tester, find.text('Buat Token'));
    expect(tester.takeException(), isNull);
    await perangkat(tester, 'DIKIRIM');
    expect(tester.takeException(), isNull);
  });
}
