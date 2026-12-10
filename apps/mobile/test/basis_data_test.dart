import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';
import 'package:jeniuzkids_mobile/data/basis_data.dart';

void main() {
  late JeniuzKidsOfflineDb db;

  setUp(() => db = JeniuzKidsOfflineDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('skema berisi empat tabel PRD §4.1', () async {
    final tabel = await db
        .customSelect(
          "SELECT name FROM sqlite_master WHERE type = 'table' "
          "AND name NOT LIKE 'sqlite_%' ORDER BY name",
        )
        .map((b) => b.read<String>('name'))
        .get();

    expect(
      tabel,
      ['antrean_latihan', 'paket_level', 'pin_gagal', 'profil_anak'],
    );
  });

  test('profil_anak bisa ditulis dan dibaca', () async {
    final disinkron = DateTime.utc(2026, 10, 20, 12);
    await db.into(db.profilAnak).insert(
          ProfilAnakCompanion.insert(
            idPendamping: 'p1',
            idSiswa: 'a1111111-2222-3333-4444-555555555555',
            namaPanggilan: 'Budi',
            namaRombel: 'Kelas I-A',
            levelAktif: const Value(Level.level1),
            statusBelajar: StatusBelajar.berlatih,
            persentaseProgres: 80,
            pinHash: 'ab' * 32,
            pinSalt: 'cd' * 16,
            statusPersetujuan: StatusPersetujuan.disetujui,
            izinBerbagiTbm: true,
            statusBab: [
              StatusBabProfil(
                idBab: UuidValue.fromString(
                  'b1000000-0000-4000-8000-000000000004',
                ),
                skorBab: 80,
                skorAsesmenTerakhir: 33.33,
                isTuntas: false,
                wajibUlangRemedial: true,
                waktuRemedialDitetapkan: DateTime.utc(2026, 10, 13, 8, 30),
              ),
            ],
            lastSyncedAt: Value(disinkron),
          ),
        );

    final profil = await db.select(db.profilAnak).getSingle();

    expect(profil.namaPanggilan, 'Budi');
    expect(profil.namaRombel, 'Kelas I-A');
    expect(profil.levelAktif, Level.level1);
    expect(profil.statusBelajar, StatusBelajar.berlatih);
    expect(profil.izinBerbagiTbm, isTrue);
    final bab = profil.statusBab.single;
    expect(bab.skorAsesmenTerakhir, 33.33);
    expect(bab.waktuRemedialDitetapkan, DateTime.utc(2026, 10, 13, 8, 30));
    expect(profil.lastSyncedAt!.toUtc(), disinkron);
  });

  test('profil_anak menyimpan kode domain apa adanya', () async {
    await db.into(db.profilAnak).insert(
          ProfilAnakCompanion.insert(
            idPendamping: 'p1',
            idSiswa: 's1',
            namaPanggilan: 'Sari',
            namaRombel: 'Kelas II-B',
            statusBelajar: StatusBelajar.belumAsesmenAwal,
            persentaseProgres: 0,
            pinHash: 'ab',
            pinSalt: 'cd',
            statusPersetujuan: StatusPersetujuan.menunggu,
            izinBerbagiTbm: false,
            statusBab: const [],
          ),
        );

    final baris = await db
        .customSelect('SELECT level_aktif, status_belajar FROM profil_anak')
        .getSingle();

    expect(baris.read<String?>('level_aktif'), isNull);
    expect(baris.read<String>('status_belajar'), 'BELUM_ASESMEN_AWAL');
  });

  test('paket_level bisa ditulis dan dibaca per level', () async {
    await db.into(db.paketLevel).insert(
          PaketLevelCompanion.insert(
            idLevel: Level.level2,
            isi: '{"bab":[],"soal":[]}',
            folderBerkas: '/data/paket/LEVEL_2',
            ukuranByte: 2048,
            diunduhPada: DateTime.utc(2026, 10, 19),
          ),
        );

    final paket = await db.select(db.paketLevel).getSingle();

    expect(paket.idLevel, Level.level2);
    expect(paket.isi, '{"bab":[],"soal":[]}');
    expect(paket.folderBerkas, '/data/paket/LEVEL_2');
    expect(paket.ukuranByte, 2048);
  });

  test('antrean_latihan bisa ditulis dan dibaca, status bawaan TERTUNDA',
      () async {
    final waktu = DateTime.utc(2026, 10, 20, 12, 45);
    await db.into(db.antreanLatihan).insert(
          AntreanLatihanCompanion.insert(
            idPercobaanLokal: '7c9e6679-7425-40de-944b-e07fc1f90ae7',
            idSiswa: 'a1111111-2222-3333-4444-555555555555',
            idBab: 'b1000000-0000-0000-0000-000000000009',
            idPendamping: 'p1',
            skor: 90.0,
            waktuKerjaAsli: waktu,
          ),
        );

    final percobaan = await db.select(db.antreanLatihan).getSingle();
    final mentah = await db
        .customSelect('SELECT status FROM antrean_latihan')
        .getSingle();

    expect(percobaan.skor, 90.0);
    expect(percobaan.waktuKerjaAsli.toUtc(), waktu);
    expect(percobaan.status, StatusAntrean.tertunda);
    expect(mentah.read<String>('status'), 'TERTUNDA');
  });
}
