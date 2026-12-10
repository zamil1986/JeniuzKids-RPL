/// Penyimpanan lokal JeniuzKids: drift `jeniuzkids_offline_db` (PRD §4.1).
///
/// Tiga tabel: `profil_anak`, `paket_level`, dan `antrean_latihan`. Kode
/// domain (level, status belajar, status antrean) disimpan sebagai teks kode
/// yang sama dengan server, mis. `LEVEL_1` dan `TERTUNDA`.
library;

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

part 'basis_data.g.dart';

/// Status satu Percobaan Latihan di antrean HP.
enum StatusAntrean {
  /// Belum diterima server (Antrean Tertunda).
  tertunda('TERTUNDA'),

  /// Sudah di-ack server lewat `sinkronisasi.kirimLatihanBatch`.
  diterima('DITERIMA');

  const StatusAntrean(this.kode);
  final String kode;
}

class _KonverterKode<T extends Enum> extends TypeConverter<T, String> {
  const _KonverterKode(this._nilai, this._kode);

  final List<T> _nilai;
  final String Function(T) _kode;

  @override
  T fromSql(String fromDb) => _nilai.firstWhere((e) => _kode(e) == fromDb);

  @override
  String toSql(T value) => _kode(value);
}

const _konverterLevel = _KonverterKode<Level>(Level.values, _kodeLevel);
const _konverterStatusBelajar =
    _KonverterKode<StatusBelajar>(StatusBelajar.values, _kodeStatusBelajar);
const _konverterStatusAntrean =
    _KonverterKode<StatusAntrean>(StatusAntrean.values, _kodeStatusAntrean);

String _kodeLevel(Level e) => e.kode;
String _kodeStatusBelajar(StatusBelajar e) => e.kode;
String _kodeStatusAntrean(StatusAntrean e) => e.kode;

/// Profil Anak yang berhak di HP ini, salinan dari
/// `materiPaket.profilAnakPerangkat()`.
@DataClassName('BarisProfilAnak')
class ProfilAnak extends Table {
  TextColumn get idSiswa => text()();
  TextColumn get namaPanggilan => text()();
  TextColumn get namaRombel => text()();

  /// Kosong sampai asesmen awal disahkan.
  TextColumn get levelAktif => text().map(_konverterLevel).nullable()();
  TextColumn get statusBelajar => text().map(_konverterStatusBelajar)();
  TextColumn get pinHash => text()();
  TextColumn get pinSalt => text()();
  BoolColumn get izinBerbagiTbm => boolean()();

  /// Salinan status bab dari server, JSON array.
  TextColumn get statusBab => text()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {idSiswa};
}

/// Paket offline satu level: bab, soal, dan ilustrasi (JSON) beserta folder
/// berkas audio. Dipakai bersama oleh semua profil di level yang sama.
@DataClassName('BarisPaketLevel')
class PaketLevel extends Table {
  TextColumn get idLevel => text().map(_konverterLevel)();

  /// Bab, soal, dan ilustrasi level ini, JSON.
  TextColumn get isi => text()();

  /// Folder lokal tempat file audio soal diunduh.
  TextColumn get folderBerkas => text()();
  IntColumn get ukuranByte => integer()();
  DateTimeColumn get diunduhPada => dateTime()();

  @override
  Set<Column> get primaryKey => {idLevel};
}

/// Percobaan Latihan yang menunggu atau sudah diterima server.
@DataClassName('BarisAntreanLatihan')
class AntreanLatihan extends Table {
  /// UUID v4 buatan HP; kunci idempoten sinkronisasi (ADR-0003).
  TextColumn get idPercobaanLokal => text()();
  TextColumn get idSiswa => text()();
  TextColumn get idBab => text()();
  TextColumn get idPendamping => text()();
  RealColumn get skor => real()();
  DateTimeColumn get waktuKerjaAsli => dateTime()();
  TextColumn get status => text()
      .map(_konverterStatusAntrean)
      .withDefault(Constant(StatusAntrean.tertunda.kode))();

  @override
  Set<Column> get primaryKey => {idPercobaanLokal};
}

@DriftDatabase(tables: [ProfilAnak, PaketLevel, AntreanLatihan])
class JeniuzKidsOfflineDb extends _$JeniuzKidsOfflineDb {
  JeniuzKidsOfflineDb(super.e);

  /// Membuka basis data SQLite di folder data aplikasi.
  JeniuzKidsOfflineDb.diPerangkat()
      : super(driftDatabase(name: 'jeniuzkids_offline_db'));

  @override
  int get schemaVersion => 1;
}
