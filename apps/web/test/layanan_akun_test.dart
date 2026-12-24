import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_web/aplikasi.dart';
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    show AuthSuccess;

/// Server palsu untuk [LayananAkunServerpod]: menjawab `akun.login` dan
/// mencatat permintaan lain (mis. pencabutan token).
class _ServerPalsu {
  bool mati = false;
  final permintaan = <http.Request>[];

  http.Client get klien => MockClient((req) async {
    if (mati) throw const SocketException('tidak ada jaringan');
    permintaan.add(req);
    if (req.body.contains('kataSandi')) {
      final hasil = HasilLogin(
        token: AuthSuccess(
          authStrategy: 'jwt',
          token: 'token-akses',
          refreshToken: 'token-refresh',
          authUserId: UuidValue.fromString(
            '11111111-2222-4333-8444-555555555555',
          ),
          scopeNames: {'GURU_KELAS'},
        ),
        peran: 'GURU_KELAS',
        namaLengkap: 'Sari Wulandari',
      );
      return http.Response(SerializationManager.encode(hasil), 200);
    }
    return http.Response('null', 200);
  });
}

void main() {
  late _ServerPalsu server;
  late PenyimpananSesiMemori penyimpanan;
  late LayananAkunServerpod layanan;

  setUp(() async {
    server = _ServerPalsu();
    penyimpanan = PenyimpananSesiMemori();
    layanan = LayananAkunServerpod(
      'http://sekolah.lokal:8080/',
      penyimpanan,
      httpKlien: server.klien,
    );
    await layanan.masuk('bu.sari', 'rahasia123');
    expect(penyimpanan.isi[kunciToken], isNotNull);
  });

  test('klien untuk endpoint lain membawa token hasil login', () async {
    await layanan.klien.asesmen.kirimJawaban(
      UuidValue.fromString('22222222-2222-4333-8444-555555555555'),
      const [],
    );

    expect(
      server.permintaan.last.headers['authorization'],
      contains('token-akses'),
    );
  });

  test('keluar mencabut token di server lalu menghapusnya', () async {
    await layanan.keluar();

    final cabut = server.permintaan.where(
      (r) => '${r.url} ${r.body}'.contains('signOutDevice'),
    );
    expect(cabut, hasLength(1));
    expect(cabut.single.headers['authorization'], contains('token-akses'));
    expect(penyimpanan.isi, isNot(contains(kunciToken)));
  });

  test('server tak terjangkau: token tetap dihapus di peramban', () async {
    server.mati = true;

    await layanan.keluar();

    expect(penyimpanan.isi, isNot(contains(kunciToken)));
  });
}
