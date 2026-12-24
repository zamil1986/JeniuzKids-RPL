import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart' show Level;
import 'package:jeniuzkids_mobile/aplikasi.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';
import 'package:jeniuzkids_mobile/data/penyimpanan_lokal.dart';
import 'package:jeniuzkids_mobile/data/simpanan_paket.dart';
import 'package:jeniuzkids_mobile/data/simpanan_profil.dart';
import 'package:jeniuzkids_mobile/keadaan/jaringan.dart';
import 'package:jeniuzkids_mobile/keadaan/klien.dart';
import 'package:jeniuzkids_mobile/keadaan/paket.dart';
import 'package:jeniuzkids_mobile/keadaan/sinkronisasi.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'bantuan_offline.dart';

const _idWali = '11111111-2222-4333-8444-555555555555';
const _idBab = 'b1000000-0000-4000-8000-000000000001';

/// Layar 2 dengan akun wali yang sudah masuk: banner Antrean Tertunda,
/// sinkronisasi otomatis dan manual, serta daftar bab.
void main() {
  late JeniuzKidsOfflineDb db;
  late Directory folder;
  late StreamController<bool> jaringan;
  late bool serverTerjangkau;
  late Set<String> riwayatServer;
  late List<BatchLatihan> batchMasuk;
  late Map<String, String> ditolakServer;
  late Set<String> dicabutServer;
  late List<ProfilAnakPerangkat> profilServer;
  var nomor = 0;

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'sesi': jsonEncode({
        'idPengguna': _idWali,
        'peran': 'ORANG_TUA',
        'namaLengkap': 'Pak Slamet',
        'username': 'wali_slamet',
      }),
    });
    db = basisDataUji();
    folder = Directory.systemTemp.createTempSync('sinkron_uji');
    jaringan = StreamController<bool>.broadcast();
    serverTerjangkau = true;
    riwayatServer = {};
    batchMasuk = [];
    ditolakServer = {};
    dicabutServer = {};
    profilServer = [profilBudi(), profilSiti()];
  });
  tearDown(() async {
    await jaringan.close();
    await db.close();
    folder.deleteSync(recursive: true);
  });

  final server = MockClient((req) async {
    if (!serverTerjangkau) throw const SocketException('tidak ada jaringan');
    return jawabRpc(switch (methodRpc(req)) {
      'profilAnakPerangkat' => profilServer,
      'kirimLatihanBatch' => () {
        final isi = jsonDecode(req.body) as Map<String, dynamic>;
        final batch = BatchLatihan.fromJson(
          isi['batch'] as Map<String, dynamic>,
        );
        batchMasuk.add(batch);
        final ack = <UuidValue>[];
        final tolak = <PercobaanDitolak>[];
        for (final p in batch.antreanPercobaan) {
          final id = p.idPercobaanLokal.toString();
          if (ditolakServer[id] case final kode?) {
            tolak.add(
              PercobaanDitolak(
                idPercobaanLokal: p.idPercobaanLokal,
                kode: kode,
              ),
            );
          } else {
            riwayatServer.add(id);
            ack.add(p.idPercobaanLokal);
          }
        }
        final siswa = {for (final p in batch.antreanPercobaan) p.idSiswa};
        return HasilSinkron(
          ackIds: ack,
          ditolak: tolak,
          ringkasanSiswa: [
            for (final s in siswa)
              if (!dicabutServer.contains(s.toString()))
                RingkasanSiswa(
                  idSiswa: s,
                  idLevelAktif: 'LEVEL_1',
                  persentaseProgres: 10,
                  statusBelajar: 'BERLATIH',
                  statusBab: [
                    StatusBabProfil(
                      idBab: UuidValue.fromString(_idBab),
                      skorBab: 90,
                      isTuntas: true,
                      sumberTuntas: 'LATIHAN',
                      wajibUlangRemedial: false,
                    ),
                  ],
                ),
          ],
          profilDicabut: [
            for (final s in siswa)
              if (dicabutServer.contains(s.toString())) s,
          ],
        );
      }(),
      final lain => throw StateError('method tidak dikenal: $lain'),
    });
  });

  Future<String> percobaan({String idSiswa = idBudi, double skor = 90}) async {
    nomor++;
    final id = '7c9e6679-7425-40de-944b-${nomor.toString().padLeft(12, '0')}';
    await db
        .into(db.antreanLatihan)
        .insert(
          AntreanLatihanCompanion.insert(
            idPercobaanLokal: id,
            idSiswa: idSiswa,
            idBab: _idBab,
            idPendamping: _idWali,
            skor: skor,
            waktuKerjaAsli: DateTime.utc(2026, 12, 11, 12),
          ),
        );
    return id;
  }

  Future<void> buka(WidgetTester tester, {required bool online}) async {
    tester.view.physicalSize = const Size(800, 3200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const SizedBox());
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          penyimpananProvider.overrideWithValue(PenyimpananLokal(prefs)),
          alamatBawaanProvider.overrideWithValue('http://uji/'),
          httpKlienProvider.overrideWithValue(server),
          basisDataProvider.overrideWithValue(db),
          simpananPaketProvider.overrideWithValue(
            SimpananPaket(db, () async => folder),
          ),
          tersambungProvider.overrideWith((ref) async* {
            yield online;
            yield* jaringan.stream;
          }),
        ],
        child: const JeniuzKidsApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> sambungkan(WidgetTester tester) async {
    serverTerjangkau = true;
    jaringan.add(true);
    await tester.pumpAndSettle();
  }

  final banner = find.textContaining('belum terkirim ke server');

  testWidgets('banner tampil selama ada antrean tertunda dan hilang setelah '
      'semua di-ack lewat "Sinkronkan Sekarang"', (tester) async {
    await percobaan();
    await percobaan();
    serverTerjangkau = false;
    await buka(tester, online: false);

    expect(
      find.text('2 percobaan latihan belum terkirim ke server.'),
      findsOneWidget,
    );

    await tester.tap(find.text('Sinkronkan Sekarang'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Percobaan tetap tersimpan di HP'),
      findsOneWidget,
    );
    expect(banner, findsOneWidget);

    serverTerjangkau = true;
    await tester.tap(find.text('Sinkronkan Sekarang'));
    await tester.pumpAndSettle();

    expect(banner, findsNothing);
    expect(riwayatServer, hasLength(2));
    expect(
      (await db.select(db.antreanLatihan).get()).map((a) => a.status).toSet(),
      {StatusAntrean.diterima},
    );
  });

  testWidgets('sinkron otomatis saat HP tersambung, dengan id perangkat '
      'yang tetap', (tester) async {
    await percobaan();
    serverTerjangkau = false;
    await buka(tester, online: false);
    expect(banner, findsOneWidget);

    await sambungkan(tester);

    expect(banner, findsNothing);
    expect(riwayatServer, hasLength(1));
    final idPerangkat = batchMasuk.single.idPerangkat;
    expect(idPerangkat, matches(RegExp(r'^HP-[0-9A-F]{8}$')));

    // Percobaan baru saat tersambung langsung dikirim, dari HP yang sama.
    await percobaan();
    await tester.pumpAndSettle();
    expect(riwayatServer, hasLength(2));
    expect(batchMasuk.last.idPerangkat, idPerangkat);
  });

  testWidgets('percobaan yang ditolak tidak dihitung di banner dan diberi '
      'pemberitahuan netral', (tester) async {
    final tolak = await percobaan();
    await percobaan();
    ditolakServer[tolak] = 'ERR_TIDAK_BERHAK';
    serverTerjangkau = false;
    await buka(tester, online: false);
    await sambungkan(tester);

    expect(banner, findsNothing);
    expect(
      find.text(
        '1 percobaan tidak diterima server, jadi tidak dikirim lagi. '
        'Percobaan lain tetap tercatat.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('ERR_'), findsNothing);

    await tester.tap(find.byTooltip('Tutup pemberitahuan percobaan ditolak'));
    await tester.pumpAndSettle();
    expect(find.textContaining('tidak diterima server'), findsNothing);
  });

  testWidgets('profil di profil_dicabut terhapus dari HP beserta antreannya, '
      'dengan pemberitahuan netral', (tester) async {
    await SimpananProfil(db).terapkanDariServer(
      idPendamping: _idWali,
      profil: [profilBudi(), profilSiti()],
      sekarang: DateTime.utc(2026, 12, 11),
    );
    await percobaan();
    dicabutServer.add(idBudi);
    serverTerjangkau = false;
    await buka(tester, online: false);
    await sambungkan(tester);

    expect(
      find.text('Profil Budi tidak lagi tersedia di perangkat ini.'),
      findsOneWidget,
    );
    expect(riwayatServer, hasLength(1));
    expect(
      [for (final p in await db.select(db.profilAnak).get()) p.namaPanggilan],
      ['Siti'],
    );
    expect(await db.select(db.antreanLatihan).get(), isEmpty);
  });

  testWidgets('daftar bab menampilkan kompetensi, Skor Bab, status kiriman, '
      'Wajib Ulang, dan tombol Dampingi Latihan', (tester) async {
    profilServer = [
      ProfilAnakPerangkat(
        idSiswa: UuidValue.fromString(idBudi),
        namaPanggilan: 'Budi',
        namaRombel: 'Kelas I-A',
        idLevelAktif: 'LEVEL_1',
        statusBelajar: 'REMEDIAL_BAB',
        persentaseProgres: 0,
        pinHash: 'ab',
        pinSalt: 'cd',
        statusPersetujuan: 'DISETUJUI',
        izinBerbagiTbm: true,
        statusBab: [
          StatusBabProfil(
            idBab: UuidValue.fromString(_idBab),
            skorBab: 50,
            skorAsesmenTerakhir: 50,
            isTuntas: false,
            wajibUlangRemedial: true,
            waktuRemedialDitetapkan: DateTime.utc(2026, 12, 12),
          ),
        ],
        ukuranPaketKb: 1901,
      ),
    ];
    await db
        .into(db.paketLevel)
        .insert(
          PaketLevelCompanion.insert(
            idLevel: Level.level1,
            isi: jsonEncode(paketLevel1().toJson()),
            folderBerkas: 'paket-uji',
            ukuranByte: 1,
            diunduhPada: DateTime.utc(2026, 12, 11),
          ),
        );
    serverTerjangkau = false;
    await buka(tester, online: false);
    serverTerjangkau = true;
    await tester.tap(find.text('Perbarui data anak'));
    await tester.pumpAndSettle();
    serverTerjangkau = false;

    final bab = find.byKey(const ValueKey('bab-$_idBab'));
    Finder di(Finder f) => find.descendant(of: bab, matching: f);
    expect(di(find.text('Literasi · Bab 1: Huruf di Sawah')), findsOneWidget);
    expect(di(find.text('Skor Bab 50')), findsOneWidget);
    expect(di(find.text('Wajib Ulang')), findsOneWidget);
    expect(di(find.text('Dampingi Latihan')), findsOneWidget);

    // Percobaan lama (sebelum remedial) tertunda: skor naik, Wajib Ulang tetap.
    await percobaan(skor: 70);
    await tester.pumpAndSettle();
    expect(di(find.text('1 percobaan tertunda')), findsOneWidget);
    expect(di(find.text('Skor Bab 70')), findsOneWidget);
    expect(di(find.text('Wajib Ulang')), findsOneWidget);

    await sambungkan(tester);
    expect(di(find.text('Diterima server')), findsOneWidget);
    expect(di(find.textContaining('tertunda')), findsNothing);

    await tester.tap(di(find.text('Dampingi Latihan')));
    await tester.pumpAndSettle();
    expect(find.text('Ganti Profil Anak'), findsWidgets);
  });

  test('id perangkat dibentuk dari uuid acak', () {
    expect(
      buatIdPerangkat('7c9e6679-7425-40de-944b-e07fc1f90ae7'),
      'HP-7C9E6679',
    );
  });
}
