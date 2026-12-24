import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:jeniuzkids_web/src/layar/dasbor_kepala_sekolah.dart';

import 'layanan_rombel_palsu.dart' show idUji;

/// Layanan palsu: menyimpan panggilan anonimisasi dan meniru server.
final class LayananSekolahPalsu implements LayananSekolah {
  LayananSekolahPalsu(this.dasbor);

  DasborSekolah dasbor;
  final anonimisasi = <(UuidValue, String)>[];
  Object? galatAnonimisasi;
  int jumlahMuat = 0;

  @override
  Future<DasborSekolah> dasborSekolah() async {
    jumlahMuat++;
    return dasbor;
  }

  @override
  Future<String> anonimkanSiswa(UuidValue idSiswa, String konfirmasi) async {
    anonimisasi.add((idSiswa, konfirmasi));
    if (galatAnonimisasi case final galat?) throw galat;
    dasbor = dasbor.copyWith(
      siswaKeluar: [
        for (final k in dasbor.siswaKeluar)
          k.idSiswa == idSiswa
              ? k.copyWith(
                  namaLengkap: 'Siswa-7F3A',
                  sudahDianonimkan: true,
                  jejakTerakhir: JejakRingkas(
                    jenisPerubahan: 'ANONIMISASI',
                    namaPelaku: 'Bapak Bambang',
                    waktu: DateTime.utc(2026, 12, 12, 12),
                  ),
                )
              : k,
      ],
    );
    return 'Siswa-7F3A';
  }
}

RombelSekolah rombelSekolah(
  int nomor,
  String nama, {
  int aktif = 26,
  int disetujui = 20,
  double persen = 76.92,
}) => RombelSekolah(
  idRombel: idUji(nomor),
  namaRombel: nama,
  tingkatKelas: 3,
  tahunAjaran: '2026/2027',
  namaGuru: 'Ibu Siti Aminah, S.Pd.',
  kuotaMaksimal: 28,
  jumlahSiswaAktif: aktif,
  kuotaDipatuhi: aktif <= 28,
  jumlahDisetujui: disetujui,
  persentasePersetujuan: persen,
  belumAsesmenAwal: 1,
  jumlahLevel1: 10,
  jumlahLevel2: 9,
  jumlahLevel3: 6,
);

SiswaKeluar siswaKeluar(
  int nomor,
  String nama, {
  StatusKeanggotaan status = StatusKeanggotaan.pindah,
  bool dianonimkan = false,
}) => SiswaKeluar(
  idSiswa: idUji(nomor),
  namaLengkap: nama,
  namaRombel: 'Kelas III-A',
  statusKeanggotaan: status.kode,
  sudahDianonimkan: dianonimkan,
  jejakTerakhir: JejakRingkas(
    jenisPerubahan: dianonimkan ? 'ANONIMISASI' : status.kode,
    namaPelaku: dianonimkan ? 'Bapak Bambang' : 'Ibu Siti Aminah',
    waktu: DateTime.utc(2026, 12, 3, 12),
  ),
);

DasborSekolah dasborUji() => DasborSekolah(
  rombel: [rombelSekolah(1, 'Kelas III-A')],
  metrik: MetrikDampak(
    jumlahPercobaanDiterima: 342,
    jumlahPerangkat: 5,
    sinkronTerakhir: DateTime.utc(2026, 12, 11, 12),
    jumlahSiapAsesmenUlang: 2,
  ),
  siswaKeluar: [
    siswaKeluar(31, 'Rina Kartika'),
    siswaKeluar(32, 'Siswa-1B2C', dianonimkan: true),
  ],
);

void main() {
  Future<void> buka(
    WidgetTester tester,
    LayananSekolahPalsu layanan, {
    Size ukuran = const Size(1200, 2000),
  }) async {
    tester.view.physicalSize = ukuran;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [layananSekolahProvider.overrideWithValue(layanan)],
        child: MaterialApp(
          theme: temaJeniuzKids(Register.pendamping),
          home: const DasborKepalaSekolah(
            sesi: Sesi(peran: Peran.kepalaSekolah, namaLengkap: 'Bambang'),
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

  Finder tombolAnonimkan(String nama) =>
      find.bySemanticsLabel('Anonimkan $nama');

  testWidgets('tabel agregat: kuota, persetujuan wali, sebaran level', (
    tester,
  ) async {
    await buka(tester, LayananSekolahPalsu(dasborUji()));

    expect(find.text('Kelas III-A (2026/2027)'), findsOneWidget);
    expect(find.text('26 / 28'), findsOneWidget);
    expect(find.text('20 dari 26 (76,92%)'), findsOneWidget);
    expect(find.text('Ibu Siti Aminah, S.Pd.'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('6'), findsOneWidget);
  });

  testWidgets('panel Metrik Dampak hanya memuat data dari server', (
    tester,
  ) async {
    await buka(tester, LayananSekolahPalsu(dasborUji()));

    expect(find.text('Metrik Dampak'), findsOneWidget);
    expect(find.textContaining('342 hasil latihan'), findsOneWidget);
    expect(find.textContaining('dari 5 HP'), findsOneWidget);
    expect(find.textContaining('11 Des 2026'), findsOneWidget);
    expect(find.textContaining('2 siswa Siap Asesmen Ulang'), findsOneWidget);
  });

  testWidgets('panel Lulus/Pindah menampilkan jejak terakhir', (tester) async {
    await buka(tester, LayananSekolahPalsu(dasborUji()));

    expect(
      find.text('Ditandai Pindah oleh Ibu Siti Aminah, 3 Des 2026'),
      findsOneWidget,
    );
    expect(
      find.text('Dianonimkan oleh Bapak Bambang, 3 Des 2026'),
      findsOneWidget,
    );
    // Siswa yang sudah dianonimkan tidak punya tombol lagi.
    expect(tombolAnonimkan('Rina Kartika'), findsOneWidget);
    expect(tombolAnonimkan('Siswa-1B2C'), findsNothing);
  });

  testWidgets('tombol Anonimkan merah; konfirmasi aktif setelah nama siswa '
      'diketik, lalu dasbor dimuat ulang', (tester) async {
    final layanan = LayananSekolahPalsu(dasborUji());
    await buka(tester, layanan);

    final tombol = tester.widget<FilledButton>(
      find.ancestor(
        of: tombolAnonimkan('Rina Kartika'),
        matching: find.byWidgetPredicate((w) => w is FilledButton),
      ),
    );
    expect(tombol.style!.backgroundColor!.resolve({}), WarnaJeniuzKids.galat);

    await ketuk(tester, tombolAnonimkan('Rina Kartika'));
    final konfirmasi = find.widgetWithText(FilledButton, 'Anonimkan selamanya');
    expect(tester.widget<FilledButton>(konfirmasi).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'Rina');
    await tester.pump();
    expect(tester.widget<FilledButton>(konfirmasi).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'rina kartika');
    await tester.pump();
    await ketuk(tester, konfirmasi);

    expect(layanan.anonimisasi, [(idUji(31), 'rina kartika')]);
    expect(find.textContaining('Siswa-7F3A'), findsWidgets);
    await ketuk(tester, find.text('Mengerti'));
    expect(layanan.jumlahMuat, 2);
    expect(tombolAnonimkan('Rina Kartika'), findsNothing);
  });

  testWidgets('Batal tidak memanggil server', (tester) async {
    final layanan = LayananSekolahPalsu(dasborUji());
    await buka(tester, layanan);

    await ketuk(tester, tombolAnonimkan('Rina Kartika'));
    await ketuk(tester, find.text('Batal'));

    expect(layanan.anonimisasi, isEmpty);
  });

  testWidgets('penolakan server ditampilkan', (tester) async {
    final layanan = LayananSekolahPalsu(dasborUji())
      ..galatAnonimisasi = GalatJeniuzKids(
        kode: 'ERR_KONFIRMASI_NAMA_TIDAK_COCOK',
        kategori: 422,
        pesan: 'Nama yang diketik tidak sama dengan nama siswa.',
      );
    await buka(tester, layanan);

    await ketuk(tester, tombolAnonimkan('Rina Kartika'));
    await tester.enterText(find.byType(TextField), 'Rina Kartika');
    await tester.pump();
    await ketuk(
      tester,
      find.widgetWithText(FilledButton, 'Anonimkan selamanya'),
    );

    expect(
      find.text('Nama yang diketik tidak sama dengan nama siswa.'),
      findsOneWidget,
    );
  });

  testWidgets('tanpa peringkat siswa; muat di layar HP 360x640', (
    tester,
  ) async {
    await buka(
      tester,
      LayananSekolahPalsu(dasborUji()),
      ukuran: const Size(360, 640),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.textContaining(RegExp('peringkat|ranking', caseSensitive: false)),
      findsNothing,
    );
  });
}
