import 'dart:io';
import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/simpanan_paket.dart';

import 'bantuan_offline.dart';

void main() {
  late Directory akar;
  late JeniuzKidsOfflineDb db;
  late SimpananPaket simpanan;
  var terputus = false;
  var audio = Uint8List.fromList([1, 2, 3]);
  final sekarang = DateTime.utc(2026, 12, 10, 8);

  final klien = Client(
    'http://uji/',
    httpClientOverride: MockClient((req) async {
      switch (methodRpc(req)) {
        case 'paketOffline':
          return jawabRpc(paketLevel1());
        case 'audioSoal' when !terputus:
          return jawabRpc(ByteData.sublistView(audio));
        default:
          throw const SocketException('tidak ada jaringan');
      }
    }),
  );

  setUp(() async {
    terputus = false;
    audio = Uint8List.fromList([1, 2, 3]);
    akar = await Directory.systemTemp.createTemp('paket_uji');
    db = JeniuzKidsOfflineDb(NativeDatabase.memory());
    simpanan = SimpananPaket(db, () async => akar);
  });
  tearDown(() async {
    await db.close();
    await akar.delete(recursive: true);
  });

  Future<void> unduh({void Function(int, int)? onKemajuan}) => simpanan.unduh(
        klien.materiPaket,
        level: Level.level1,
        idSiswa: idBudi,
        sekarang: sekarang,
        onKemajuan: onKemajuan,
      );

  test('setelah diunduh, paket dan audio terbaca tanpa jaringan', () async {
    final kemajuan = <(int, int)>[];
    await unduh(onKemajuan: (selesai, total) => kemajuan.add((selesai, total)));
    terputus = true;

    final paket = (await simpanan.baca(Level.level1))!;
    final soal = paket.isi.bab.single.soal;

    expect(paket.isi.bab.single.judulBab, 'Huruf di Sawah');
    expect(soal.first.kunciJawaban, 'B');
    expect(await paket.audio(soal.first)!.readAsBytes(), [1, 2, 3]);
    expect(paket.audio(soal.last), isNull);
    expect(kemajuan, [(0, 1), (1, 1)]);
    final baris = await db.select(db.paketLevel).getSingle();
    expect(baris.ukuranByte, greaterThan(3));
    expect(baris.diunduhPada.toUtc(), sekarang);
  });

  test('level yang belum diunduh → null', () async {
    expect(await simpanan.baca(Level.level2), isNull);
  });

  test('unduhan terputus tidak meninggalkan paket setengah jadi', () async {
    terputus = true;

    await expectLater(unduh(), throwsA(isA<Exception>()));

    expect(await simpanan.baca(Level.level1), isNull);
    expect(await akar.list().toList(), isEmpty);
  });

  test('unduh ulang yang terputus mempertahankan paket lama', () async {
    await unduh();
    terputus = true;
    await expectLater(unduh(), throwsA(isA<Exception>()));

    final paket = (await simpanan.baca(Level.level1))!;
    final soal = paket.isi.bab.single.soal.first;
    expect(await paket.audio(soal)!.readAsBytes(), [1, 2, 3]);
  });

  test('unduh ulang mengganti isi dan menghapus folder lama', () async {
    await unduh();
    audio = Uint8List.fromList([9]);
    await unduh();

    final paket = (await simpanan.baca(Level.level1))!;
    final soal = paket.isi.bab.single.soal.first;
    expect(await paket.audio(soal)!.readAsBytes(), [9]);
    expect(await akar.list().toList(), hasLength(1));
  });

  test('respons HTTP tanpa isi paket dianggap gagal', () async {
    final rusak = Client(
      'http://uji/',
      httpClientOverride: MockClient((_) async => http.Response('', 500)),
    );
    await expectLater(
      simpanan.unduh(
        rusak.materiPaket,
        level: Level.level1,
        idSiswa: idBudi,
        sekarang: sekarang,
      ),
      throwsA(isA<Exception>()),
    );
  });
}
