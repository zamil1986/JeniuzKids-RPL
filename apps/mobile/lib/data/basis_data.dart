/// Penyimpanan lokal JeniuzKids: drift `jeniuzkids_offline_db` (PRD §4.1).
///
/// Empat tabel: `profil_anak`, `paket_level`, `antrean_latihan`, dan
/// `pin_gagal`. Kode domain (level, status belajar, status antrean) disimpan
/// sebagai teks kode yang sama dengan server, mis. `LEVEL_1` dan `TERTUNDA`.
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:jeniuzkids_client/jeniuzkids_client.dart' show StatusBabProfil;
import 'package:jeniuzkids_domain/jeniuzkids_domain.dart';

part 'basis_data.g.dart';

/// Status satu Percobaan Latihan di antrean HP.
enum StatusAntrean {
  /// Belum diterima server (Antrean Tertunda).
  tertunda('TERTUNDA'),

  /// Sudah di-ack server lewat `sinkronisasi.kirimLatihanBatch`.
  diterima('DITERIMA'),

  /// Ditolak server (`ditolak[]`, PRD §8.1). Tetap disimpan, tetapi tidak
  /// dikirim ulang dan tidak dihitung sebagai Antrean Tertunda.
  ditolak('DITOLAK');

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

const _konverterStatusPersetujuan = _KonverterKode<StatusPersetujuan>(
  StatusPersetujuan.values,
  _kodeStatusPersetujuan,
);

String _kodeLevel(Level e) => e.kode;
String _kodeStatusBelajar(StatusBelajar e) => e.kode;
String _kodeStatusAntrean(StatusAntrean e) => e.kode;
String _kodeStatusPersetujuan(StatusPersetujuan e) => e.kode;

/// Daftar status bab kiriman server sebagai JSON array.
class _KonverterStatusBab extends TypeConverter<List<StatusBabProfil>, String> {
  const _KonverterStatusBab();

  @override
  List<StatusBabProfil> fromSql(String fromDb) => [
        for (final s in jsonDecode(fromDb) as List)
          StatusBabProfil.fromJson(s as Map<String, dynamic>),
      ];

  @override
  String toSql(List<StatusBabProfil> value) =>
      jsonEncode([for (final s in value) s.toJson()]);
}

/// Profil Anak yang berhak di HP ini, salinan dari
/// `materiPaket.profilAnakPerangkat()`. Baca dan tulis lewat
/// `SimpananProfil`.
@DataClassName('BarisProfilAnak')
class ProfilAnak extends Table {
  /// Akun pendamping yang menerima profil ini. HP Bersama bisa dipakai lebih
  /// dari satu akun, dan Relawan TBM tidak boleh melihat profil milik wali.
  TextColumn get idPendamping => text()();
  TextColumn get idSiswa => text()();
  TextColumn get namaPanggilan => text()();
  TextColumn get namaRombel => text()();

  /// Kosong sampai asesmen awal disahkan.
  TextColumn get levelAktif => text().map(_konverterLevel).nullable()();
  TextColumn get statusBelajar => text().map(_konverterStatusBelajar)();

  /// Progres Level resmi dari server. Angka perkiraan di layar dihitung
  /// `progresPerkiraan` dari [statusBab] dan antrean.
  RealColumn get persentaseProgres => real()();
  TextColumn get pinHash => text()();
  TextColumn get pinSalt => text()();
  TextColumn get statusPersetujuan =>
      text().map(_konverterStatusPersetujuan)();
  BoolColumn get izinBerbagiTbm => boolean()();

  /// Salinan status bab level aktif dari server. Bab yang tidak ada di sini
  /// memakai `StatusBab.awal`.
  TextColumn get statusBab => text().map(const _KonverterStatusBab())();

  /// Perkiraan ukuran Paket Offline level aktif sebelum diunduh.
  IntColumn get ukuranPaketKb => integer().nullable()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  /// Terisi bila server tidak lagi mengembalikan profil ini, tetapi masih ada
  /// Antrean Tertunda. Profil disembunyikan dan baru dihapus setelah
  /// antreannya dikirim (ADR-0003: percobaan TBM sebelum izin dicabut masih
  /// diterima server).
  DateTimeColumn get dicabutPada => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {idPendamping, idSiswa};
}

/// Paket offline satu level: bab dan soal (JSON) beserta folder berkas audio
/// dan ilustrasi. Dipakai bersama oleh semua profil di level yang sama. Baca
/// dan tulis lewat `SimpananPaket`.
@DataClassName('BarisPaketLevel')
class PaketLevel extends Table {
  TextColumn get idLevel => text().map(_konverterLevel)();

  /// `PaketOffline` dari server, JSON.
  TextColumn get isi => text()();

  /// Nama folder berkas audio dan ilustrasi, di dalam folder paket aplikasi.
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

  /// `KodeGalat.kode` dari server; hanya untuk status `DITOLAK`.
  TextColumn get kodeTolak => text().nullable()();

  @override
  Set<Column> get primaryKey => {idPercobaanLokal};
}

/// Waktu PIN Profil salah per siswa (jeda 5 kali salah, PRD §5.10). Disimpan
/// agar jeda tidak hilang saat aplikasi ditutup.
@DataClassName('BarisPinGagal')
class PinGagal extends Table {
  TextColumn get idSiswa => text()();
  DateTimeColumn get waktu => dateTime()();
}

@DriftDatabase(tables: [ProfilAnak, PaketLevel, AntreanLatihan, PinGagal])
class JeniuzKidsOfflineDb extends _$JeniuzKidsOfflineDb {
  JeniuzKidsOfflineDb(super.e);

  /// Membuka basis data SQLite di folder data aplikasi.
  JeniuzKidsOfflineDb.diPerangkat()
      : super(driftDatabase(name: 'jeniuzkids_offline_db'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onUpgrade: (m, dari, ke) async {
          if (dari < 2) {
            // Profil hanya salinan server dan versi 1 tidak mencatat akun
            // penerimanya, jadi tabelnya dibuat ulang dan diisi lagi saat
            // aplikasi tersambung. Antrean tidak boleh hilang.
            await m.deleteTable('profil_anak');
            await m.createTable(profilAnak);
            await m.addColumn(antreanLatihan, antreanLatihan.kodeTolak);
            await m.createTable(pinGagal);
          }
        },
      );
}
