import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';

import 'bantuan_offline.dart';

const _wali = 'akun-wali';
const _relawan = 'akun-relawan';

void main() {
  late JeniuzKidsOfflineDb db;
  late SimpananProfil simpanan;
  final sekarang = DateTime.utc(2026, 12, 10, 8);

  setUp(() {
    db = JeniuzKidsOfflineDb(NativeDatabase.memory());
    simpanan = SimpananProfil(db);
  });
  tearDown(() => db.close());

  Future<List<String>> tampil(String akun) async =>
      [for (final p in await simpanan.pantau(akun).first) p.namaPanggilan];

  Future<void> percobaan(
    String id, {
    String akun = _relawan,
    String? idSiswa,
    StatusAntrean status = StatusAntrean.tertunda,
  }) =>
      db.into(db.antreanLatihan).insert(
            AntreanLatihanCompanion.insert(
              idPercobaanLokal: id,
              idSiswa: idSiswa ?? idBudi,
              idBab: 'b9',
              idPendamping: akun,
              skor: 90,
              waktuKerjaAsli: sekarang,
              status: Value(status),
            ),
          );

  Future<List<String>> antrean() async => [
        for (final a in await db.select(db.antreanLatihan).get())
          a.idPercobaanLokal,
      ];

  test('profil dari server tersimpan, dan diperbarui tanpa menggandakan',
      () async {
    await simpanan.terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi(), profilSiti()],
      sekarang: sekarang,
    );
    await simpanan.terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi(statusBelajar: 'SIAP_ASESMEN_ULANG'), profilSiti()],
      sekarang: sekarang,
    );

    final profil = await simpanan.pantau(_wali).first;
    expect([for (final p in profil) p.namaPanggilan], ['Budi', 'Siti']);
    expect(profil.first.statusBelajar.kode, 'SIAP_ASESMEN_ULANG');
    expect(profil.first.lastSyncedAt!.toUtc(), sekarang);
  });

  test('setiap akun di HP Bersama hanya melihat profilnya sendiri', () async {
    await simpanan.terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi(), profilSiti()],
      sekarang: sekarang,
    );
    final dicabut = await simpanan.terapkanDariServer(
      idPendamping: _relawan,
      profil: [profilBudi()],
      sekarang: sekarang,
    );

    expect(dicabut, isEmpty);
    expect(await tampil(_relawan), ['Budi']);
    expect(await tampil(_wali), ['Budi', 'Siti']);
  });

  group('profil yang tidak lagi dikembalikan server', () {
    setUp(
      () => simpanan.terapkanDariServer(
        idPendamping: _relawan,
        profil: [profilBudi(), profilSiti()],
        sekarang: sekarang,
      ),
    );

    Future<List<String>> tanpaBudi() => simpanan.terapkanDariServer(
          idPendamping: _relawan,
          profil: [profilSiti()],
          sekarang: sekarang,
        );

    test('tanpa Antrean Tertunda: profil dan antreannya dihapus', () async {
      await percobaan('diterima', status: StatusAntrean.diterima);
      await percobaan('ditolak', status: StatusAntrean.ditolak);
      await percobaan('milik-wali', akun: _wali);
      await percobaan('milik-siti', idSiswa: idSiti);

      expect(await tanpaBudi(), ['Budi']);

      expect(await tampil(_relawan), ['Siti']);
      expect(await db.select(db.profilAnak).get(), hasLength(1));
      expect(await antrean(), ['milik-wali', 'milik-siti']);
    });

    test('dengan Antrean Tertunda: profil disembunyikan, percobaan tetap ada '
        'sampai dikirim', () async {
      await percobaan('tertunda');

      expect(await tanpaBudi(), ['Budi']);
      expect(await tampil(_relawan), ['Siti']);
      expect(await antrean(), ['tertunda']);

      // Pembaruan berikutnya tidak mengumumkan lagi dan tetap menahan.
      expect(await tanpaBudi(), isEmpty);
      expect(await antrean(), ['tertunda']);

      // Setelah server menjawab percobaan itu, sisanya dibersihkan.
      await db.update(db.antreanLatihan).write(
            const AntreanLatihanCompanion(
              status: Value(StatusAntrean.diterima),
            ),
          );
      expect(await tanpaBudi(), isEmpty);
      expect(await antrean(), isEmpty);
      expect(await db.select(db.profilAnak).get(), hasLength(1));
    });

    test('profil yang disembunyikan tampil lagi bila izinnya kembali',
        () async {
      await percobaan('tertunda');
      await tanpaBudi();

      await simpanan.terapkanDariServer(
        idPendamping: _relawan,
        profil: [profilBudi(), profilSiti()],
        sekarang: sekarang,
      );

      expect(await tampil(_relawan), ['Budi', 'Siti']);
      expect(await antrean(), ['tertunda']);
    });

    test('hapus: profil dan seluruh antreannya hilang; nama dikembalikan '
        'hanya bila belum diumumkan', () async {
      await percobaan('tertunda');

      expect(await simpanan.hapus(_relawan, idBudi), 'Budi');
      expect(await antrean(), isEmpty);
      expect(await simpanan.hapus(_relawan, idBudi), isNull);
    });
  });
}
