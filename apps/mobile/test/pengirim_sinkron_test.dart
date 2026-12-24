import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/pengirim_sinkron.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';

import 'bantuan_offline.dart';

const _wali = 'akun-wali';
const _idPerangkat = 'HP-7C9E6679';
const _idBab = 'b1000000-0000-4000-8000-000000000009';

/// Server sinkronisasi palsu dengan aturan idempoten yang sama seperti
/// `sinkronisasi.kirimLatihanBatch` (PRD §8.1): UUID yang sudah tersimpan
/// tidak disisipkan ulang, tetapi tetap di-ack.
class _ServerPalsu {
  /// Riwayat latihan di server; satu baris per sisipan.
  final riwayat = <PercobaanKirim>[];
  final batchDiterima = <BatchLatihan>[];

  /// Jumlah panggilan berikutnya yang menyimpan riwayat lalu putus sebelum
  /// respons sampai ke HP.
  var putusSetelahSimpan = 0;

  /// Jumlah panggilan berikutnya yang putus sebelum sampai ke server.
  var putusSebelumSampai = 0;

  final ditolak = <String, String>{};
  final dicabut = <String>{};
  final ringkasan = <String, RingkasanSiswa>{};

  Future<HasilSinkron> kirim(BatchLatihan batch) async {
    if (putusSebelumSampai > 0) {
      putusSebelumSampai--;
      throw const SocketException('jaringan putus');
    }
    batchDiterima.add(batch);
    final ack = <UuidValue>[];
    final tolak = <PercobaanDitolak>[];
    for (final p in batch.antreanPercobaan) {
      final id = p.idPercobaanLokal.toString();
      if (ditolak[id] case final kode?) {
        tolak.add(
          PercobaanDitolak(idPercobaanLokal: p.idPercobaanLokal, kode: kode),
        );
        continue;
      }
      if (!riwayat.any((r) => r.idPercobaanLokal == p.idPercobaanLokal)) {
        riwayat.add(p);
      }
      ack.add(p.idPercobaanLokal);
    }
    if (putusSetelahSimpan > 0) {
      putusSetelahSimpan--;
      throw const SocketException('jaringan putus');
    }
    final siswa = {
      for (final p in batch.antreanPercobaan) p.idSiswa.toString(),
    };
    return HasilSinkron(
      ackIds: ack,
      ditolak: tolak,
      ringkasanSiswa: [
        for (final s in siswa)
          if (!dicabut.contains(s) && ringkasan[s] != null) ringkasan[s]!,
      ],
      profilDicabut: [
        for (final s in siswa)
          if (dicabut.contains(s)) UuidValue.fromString(s),
      ],
    );
  }
}

void main() {
  late JeniuzKidsOfflineDb db;
  late PengirimSinkron pengirim;
  late _ServerPalsu server;
  final sekarang = DateTime.utc(2026, 12, 12, 8);
  var nomor = 0;

  setUp(() {
    db = JeniuzKidsOfflineDb(NativeDatabase.memory());
    pengirim = PengirimSinkron(db, SimpananProfil(db), ukuranBatch: 3);
    server = _ServerPalsu();
  });
  tearDown(() => db.close());

  Future<String> percobaan({
    String idSiswa = idBudi,
    String akun = _wali,
    double skor = 90,
    DateTime? waktu,
  }) async {
    nomor++;
    final id = '7c9e6679-7425-40de-944b-${nomor.toString().padLeft(12, '0')}';
    await db
        .into(db.antreanLatihan)
        .insert(
          AntreanLatihanCompanion.insert(
            idPercobaanLokal: id,
            idSiswa: idSiswa,
            idBab: _idBab,
            idPendamping: akun,
            skor: skor,
            waktuKerjaAsli: waktu ?? DateTime.utc(2026, 12, 11, 12, 45),
          ),
        );
    return id;
  }

  Future<Map<String, StatusAntrean>> statusAntrean() async => {
    for (final a in await db.select(db.antreanLatihan).get())
      a.idPercobaanLokal: a.status,
  };

  /// Nama profil yang diumumkan lewat `onProfilDihapus`.
  final diumumkan = <String>[];
  setUp(diumumkan.clear);

  Future<HasilKirimSinkron> kirim([KirimBatch? kirimBatch]) => pengirim.kirim(
    idPendamping: _wali,
    idPerangkat: _idPerangkat,
    kirimBatch: kirimBatch ?? server.kirim,
    sekarang: sekarang,
    onProfilDihapus: diumumkan.addAll,
  );

  /// Panggilan ke-[ke] putus sebelum sampai ke server.
  KirimBatch putusDiPanggilan(int ke) {
    var panggilan = 0;
    return (b) {
      panggilan++;
      if (panggilan == ke) server.putusSebelumSampai = 1;
      return server.kirim(b);
    };
  }

  Future<List<String>> namaProfil() async => [
    for (final p in await db.select(db.profilAnak).get()) p.namaPanggilan,
  ];

  test('jaringan putus di tengah batch, lalu dikirim ulang: 0 percobaan '
      'hilang dan 0 duplikat', () async {
    final id = [for (var i = 0; i < 7; i++) await percobaan()];
    // Batch pertama tersimpan dan di-ack; batch kedua tersimpan di server,
    // tetapi responsnya hilang.
    server.putusSetelahSimpan = 0;
    var panggilan = 0;
    Future<HasilSinkron> putusDiBatchKedua(BatchLatihan b) {
      panggilan++;
      if (panggilan == 2) server.putusSetelahSimpan = 1;
      return server.kirim(b);
    }

    await expectLater(
      pengirim.kirim(
        idPendamping: _wali,
        idPerangkat: _idPerangkat,
        kirimBatch: putusDiBatchKedua,
        sekarang: sekarang,
        onProfilDihapus: diumumkan.addAll,
      ),
      throwsA(isA<SocketException>()),
    );
    final setelahPutus = await statusAntrean();
    expect(
      [for (final i in id) setelahPutus[i]],
      [
        ...List.filled(3, StatusAntrean.diterima),
        ...List.filled(4, StatusAntrean.tertunda),
      ],
    );

    final hasil = await kirim();

    expect(hasil.diterima, 4);
    expect(
      server.riwayat.map((r) => r.idPercobaanLokal.toString()).toList(),
      id,
    );
    expect((await statusAntrean()).values.toSet(), {StatusAntrean.diterima});
  });

  test('percobaan yang ditolak berstatus DITOLAK dengan kodenya dan tidak '
      'dikirim lagi', () async {
    final diterima = await percobaan();
    final tolak = await percobaan();
    server.ditolak[tolak] = 'ERR_TIDAK_BERHAK';

    final hasil = await kirim();
    expect((hasil.diterima, hasil.ditolak), (1, 1));
    final baris = await (db.select(
      db.antreanLatihan,
    )..where((a) => a.idPercobaanLokal.equals(tolak))).getSingle();
    expect(baris.status, StatusAntrean.ditolak);
    expect(baris.kodeTolak, 'ERR_TIDAK_BERHAK');
    expect((await statusAntrean())[diterima], StatusAntrean.diterima);

    server.batchDiterima.clear();
    final lagi = await kirim();
    expect(server.batchDiterima, isEmpty);
    expect((lagi.diterima, lagi.ditolak), (0, 0));
  });

  test('hanya antrean akun yang masuk yang dikirim, termasuk milik profil '
      'yang disembunyikan karena dicabut', () async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi()],
      sekarang: sekarang,
    );
    final milikWali = await percobaan();
    await percobaan(akun: 'akun-relawan');
    // Budi dicabut saat antreannya masih tertunda: profil disembunyikan.
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: const [],
      sekarang: sekarang,
    );

    await kirim();

    expect(
      [
        for (final b in server.batchDiterima)
          for (final p in b.antreanPercobaan) p.idPercobaanLokal.toString(),
      ],
      [milikWali],
    );
    expect(server.batchDiterima.single.idPerangkat, _idPerangkat);
    expect(
      server.batchDiterima.single.antreanPercobaan.single.waktuKerjaAsli,
      DateTime.utc(2026, 12, 11, 12, 45),
    );
  });

  test('ringkasan siswa memperbarui status bab, status belajar, dan progres '
      'profil', () async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi()],
      sekarang: DateTime.utc(2026, 12, 1),
    );
    await percobaan();
    final bab = StatusBabProfil(
      idBab: UuidValue.fromString(_idBab),
      skorBab: 90,
      isTuntas: true,
      sumberTuntas: 'LATIHAN',
      wajibUlangRemedial: false,
    );
    server.ringkasan[idBudi] = RingkasanSiswa(
      idSiswa: UuidValue.fromString(idBudi),
      idLevelAktif: 'LEVEL_1',
      persentaseProgres: 90,
      statusBelajar: 'SIAP_ASESMEN_ULANG',
      statusBab: [bab],
    );

    await kirim();

    final p = await db.select(db.profilAnak).getSingle();
    expect(p.statusBelajar.kode, 'SIAP_ASESMEN_ULANG');
    expect(p.persentaseProgres, 90);
    expect(p.statusBab.single.toJson(), bab.toJson());
    expect(p.lastSyncedAt?.toUtc(), sekarang);
  });

  test('profil di profil_dicabut terhapus beserta antreannya setelah ack '
      'diterapkan', () async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi(), profilSiti()],
      sekarang: sekarang,
    );
    await percobaan();
    await percobaan();
    final milikSiti = await percobaan(idSiswa: idSiti);
    server.dicabut.add(idBudi);
    server.ringkasan[idSiti] = RingkasanSiswa(
      idSiswa: UuidValue.fromString(idSiti),
      idLevelAktif: 'LEVEL_2',
      persentaseProgres: 10,
      statusBelajar: 'BERLATIH',
      statusBab: const [],
    );

    await kirim();

    expect(diumumkan, ['Budi']);
    expect(server.riwayat, hasLength(3));
    expect(
      [for (final p in await db.select(db.profilAnak).get()) p.namaPanggilan],
      ['Siti'],
    );
    expect(await statusAntrean(), {milikSiti: StatusAntrean.diterima});
  });

  test(
    'profil yang sudah diumumkan saat disembunyikan tidak diumumkan lagi',
    () async {
      await SimpananProfil(db).terapkanDariServer(
        idPendamping: _wali,
        profil: [profilBudi()],
        sekarang: sekarang,
      );
      await percobaan();
      await SimpananProfil(db).terapkanDariServer(
        idPendamping: _wali,
        profil: const [],
        sekarang: sekarang,
      );
      server.dicabut.add(idBudi);

      await kirim();

      expect(diumumkan, isEmpty);
      expect(await db.select(db.profilAnak).get(), isEmpty);
      expect(await db.select(db.antreanLatihan).get(), isEmpty);
    },
  );

  test('jaringan putus di batch kedua: profil yang dicabut di batch pertama '
      'tetap dihapus dan diumumkan', () async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi(), profilSiti()],
      sekarang: sekarang,
    );
    final pagi = DateTime.utc(2026, 12, 11, 8);
    for (var i = 0; i < 3; i++) {
      await percobaan(waktu: pagi);
    }
    final milikSiti = [
      for (var i = 0; i < 2; i++)
        await percobaan(idSiswa: idSiti, waktu: pagi.add(Duration(hours: 1))),
    ];
    server.dicabut.add(idBudi);

    await expectLater(
      kirim(putusDiPanggilan(2)),
      throwsA(isA<SocketException>()),
    );

    expect(await namaProfil(), ['Siti']);
    expect(diumumkan, ['Budi']);
    expect(await statusAntrean(), {
      for (final id in milikSiti) id: StatusAntrean.tertunda,
    });
  });

  test('jaringan putus saat antrean profil yang dicabut belum habis: sisa '
      'antreannya tetap dikirim ulang sebelum profil dihapus', () async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _wali,
      profil: [profilBudi()],
      sekarang: sekarang,
    );
    final pagi = DateTime.utc(2026, 12, 11, 8);
    final id = [
      for (var i = 0; i < 4; i++)
        await percobaan(waktu: pagi.add(Duration(minutes: i))),
    ];
    server.dicabut.add(idBudi);

    await expectLater(
      kirim(putusDiPanggilan(2)),
      throwsA(isA<SocketException>()),
    );

    expect(await namaProfil(), ['Budi']);
    expect(diumumkan, isEmpty);
    expect((await statusAntrean())[id.last], StatusAntrean.tertunda);

    await kirim();

    expect(server.riwayat, hasLength(4));
    expect(await namaProfil(), isEmpty);
    expect(await db.select(db.antreanLatihan).get(), isEmpty);
    expect(diumumkan, ['Budi']);
  });

  test('dua permintaan sinkron serentak hanya mengirim sekali', () async {
    await percobaan();
    final tahan = Completer<void>();
    Future<HasilSinkron> lambat(BatchLatihan b) async {
      await tahan.future;
      return server.kirim(b);
    }

    Future<HasilKirimSinkron> mulai() => pengirim.kirim(
      idPendamping: _wali,
      idPerangkat: _idPerangkat,
      kirimBatch: lambat,
      sekarang: sekarang,
      onProfilDihapus: diumumkan.addAll,
    );
    final pertama = mulai();
    final kedua = mulai();
    tahan.complete();
    final hasil = await Future.wait([pertama, kedua]);

    expect(server.batchDiterima, hasLength(1));
    expect(hasil.map((h) => h.diterima), [1, 1]);
  });

  test(
    'jaringan putus sebelum sampai ke server: antrean tetap tertunda',
    () async {
      final id = await percobaan();
      server.putusSebelumSampai = 1;

      await expectLater(kirim(), throwsA(isA<SocketException>()));
      expect(await statusAntrean(), {id: StatusAntrean.tertunda});

      await kirim();
      expect(await statusAntrean(), {id: StatusAntrean.diterima});
      expect(server.riwayat, hasLength(1));
    },
  );
}
