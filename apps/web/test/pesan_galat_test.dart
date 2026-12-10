import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_tampilan/jeniuzkids_tampilan.dart';
import 'package:jeniuzkids_web/src/layar/pesan_galat.dart';
import 'package:jeniuzkids_web/src/pesan_galat.dart';

void main() {
  group('pesanGalat', () {
    test('galat bisnis memakai pesan dari server', () {
      final galat = GalatJeniuzKids(
        kode: 'ERR_KUOTA_ROMBEL_PENUH',
        kategori: 422,
        pesan: 'Rombel sudah penuh.',
      );

      expect(pesanGalat(galat), 'Rombel sudah penuh.');
    });

    test('token tidak berlaku lagi → minta masuk ulang', () {
      expect(
        pesanGalat(ServerpodClientUnauthorized()),
        'Sesi Anda sudah berakhir. Keluar, lalu masuk lagi.',
      );
    });

    test('server menjawab dengan gangguan → bukan salah jaringan', () {
      expect(
        pesanGalat(ServerpodClientInternalServerError()),
        'Server sekolah sedang bermasalah. Coba lagi sebentar lagi.',
      );
    });

    for (final galat in <Object>[
      const ServerpodClientNetworkException('soket tertutup'),
      TimeoutException('terlalu lama'),
    ]) {
      test('${galat.runtimeType} → periksa jaringan', () {
        expect(
          pesanGalat(galat),
          'Tidak bisa tersambung ke server sekolah. '
          'Periksa jaringan, lalu coba lagi.',
        );
      });
    }
  });

  testWidgets('PesanGalat tampil dengan ikon dan diumumkan pembaca layar', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: temaJeniuzKids(Register.pendamping),
        home: const Scaffold(body: PesanGalat('Rombel sudah penuh.')),
      ),
    );

    expect(find.byIcon(IkonJeniuzKids.galat), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Rombel sudah penuh.')),
      isSemantics(label: 'Rombel sudah penuh.', isLiveRegion: true),
    );
  });
}
