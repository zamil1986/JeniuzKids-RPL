/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:jeniuzkids_server/src/generated/protocol.dart' as _iz87jvfn;
import 'package:serverpod/serverpod.dart' as _is;

abstract class RiwayatAsesmen
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  RiwayatAsesmen._({
    this.id,
    required this.idSiswa,
    required this.jenisAsesmen,
    this.idSesi,
    this.idLevelDiuji,
    this.idLevelRekomendasi,
    this.idLevelHasil,
    required this.idGuruPenguji,
    this.skorObservasiLisan,
    this.skorDiagnostik,
    this.rincianSkorPerBab,
    required this.nilaiTotal,
    required this.keputusanAsesmen,
    this.catatanPedagogisGuru,
    required this.waktuMulai,
    DateTime? waktuPengesahan,
  }) : waktuPengesahan = waktuPengesahan ?? DateTime.now();

  factory RiwayatAsesmen({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required String jenisAsesmen,
    _is.UuidValue? idSesi,
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    required _is.UuidValue idGuruPenguji,
    Map<String, double>? skorObservasiLisan,
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab,
    required double nilaiTotal,
    required String keputusanAsesmen,
    String? catatanPedagogisGuru,
    required DateTime waktuMulai,
    DateTime? waktuPengesahan,
  }) = _RiwayatAsesmenImpl;

  factory RiwayatAsesmen.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiwayatAsesmen(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      jenisAsesmen: jsonSerialization['jenisAsesmen'] as String,
      idSesi: jsonSerialization['idSesi'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String?,
      idLevelRekomendasi: jsonSerialization['idLevelRekomendasi'] as String?,
      idLevelHasil: jsonSerialization['idLevelHasil'] as String?,
      idGuruPenguji: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruPenguji'],
      ),
      skorObservasiLisan: jsonSerialization['skorObservasiLisan'] == null
          ? null
          : _iz87jvfn.Protocol().deserialize<Map<String, double>>(
              jsonSerialization['skorObservasiLisan'],
            ),
      skorDiagnostik: (jsonSerialization['skorDiagnostik'] as num?)?.toDouble(),
      rincianSkorPerBab: jsonSerialization['rincianSkorPerBab'] == null
          ? null
          : _iz87jvfn.Protocol().deserialize<Map<String, double>>(
              jsonSerialization['rincianSkorPerBab'],
            ),
      nilaiTotal: (jsonSerialization['nilaiTotal'] as num).toDouble(),
      keputusanAsesmen: jsonSerialization['keputusanAsesmen'] as String,
      catatanPedagogisGuru:
          jsonSerialization['catatanPedagogisGuru'] as String?,
      waktuMulai: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuMulai'],
      ),
      waktuPengesahan: jsonSerialization['waktuPengesahan'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuPengesahan'],
            ),
    );
  }

  static final t = RiwayatAsesmenTable();

  static const db = RiwayatAsesmenRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue idSiswa;

  String jenisAsesmen;

  _is.UuidValue? idSesi;

  String? idLevelDiuji;

  String? idLevelRekomendasi;

  String? idLevelHasil;

  _is.UuidValue idGuruPenguji;

  Map<String, double>? skorObservasiLisan;

  double? skorDiagnostik;

  Map<String, double>? rincianSkorPerBab;

  double nilaiTotal;

  String keputusanAsesmen;

  String? catatanPedagogisGuru;

  DateTime waktuMulai;

  DateTime waktuPengesahan;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RiwayatAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RiwayatAsesmen copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    String? jenisAsesmen,
    _is.UuidValue? idSesi = const _is.$UndefinedUuidValue(),
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    _is.UuidValue? idGuruPenguji,
    Map<String, double>? skorObservasiLisan =
        const _is.$UndefinedMap<String, double>(),
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab =
        const _is.$UndefinedMap<String, double>(),
    double? nilaiTotal,
    String? keputusanAsesmen,
    String? catatanPedagogisGuru,
    DateTime? waktuMulai,
    DateTime? waktuPengesahan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiwayatAsesmen',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisAsesmen': jenisAsesmen,
      if (idSesi != null) 'idSesi': idSesi?.toJson(),
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelRekomendasi != null) 'idLevelRekomendasi': idLevelRekomendasi,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'idGuruPenguji': idGuruPenguji.toJson(),
      if (skorObservasiLisan != null)
        'skorObservasiLisan': skorObservasiLisan?.toJson(),
      if (skorDiagnostik != null) 'skorDiagnostik': skorDiagnostik,
      if (rincianSkorPerBab != null)
        'rincianSkorPerBab': rincianSkorPerBab?.toJson(),
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      if (catatanPedagogisGuru != null)
        'catatanPedagogisGuru': catatanPedagogisGuru,
      'waktuMulai': waktuMulai.toJson(),
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiwayatAsesmen',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisAsesmen': jenisAsesmen,
      if (idSesi != null) 'idSesi': idSesi?.toJson(),
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelRekomendasi != null) 'idLevelRekomendasi': idLevelRekomendasi,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'idGuruPenguji': idGuruPenguji.toJson(),
      if (skorObservasiLisan != null)
        'skorObservasiLisan': skorObservasiLisan?.toJson(),
      if (skorDiagnostik != null) 'skorDiagnostik': skorDiagnostik,
      if (rincianSkorPerBab != null)
        'rincianSkorPerBab': rincianSkorPerBab?.toJson(),
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      if (catatanPedagogisGuru != null)
        'catatanPedagogisGuru': catatanPedagogisGuru,
      'waktuMulai': waktuMulai.toJson(),
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  static RiwayatAsesmenInclude include() {
    return RiwayatAsesmenInclude._();
  }

  static RiwayatAsesmenIncludeList includeList({
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    RiwayatAsesmenInclude? include,
  }) {
    return RiwayatAsesmenIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RiwayatAsesmenImpl extends RiwayatAsesmen {
  _RiwayatAsesmenImpl({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required String jenisAsesmen,
    _is.UuidValue? idSesi,
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    required _is.UuidValue idGuruPenguji,
    Map<String, double>? skorObservasiLisan,
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab,
    required double nilaiTotal,
    required String keputusanAsesmen,
    String? catatanPedagogisGuru,
    required DateTime waktuMulai,
    DateTime? waktuPengesahan,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         jenisAsesmen: jenisAsesmen,
         idSesi: idSesi,
         idLevelDiuji: idLevelDiuji,
         idLevelRekomendasi: idLevelRekomendasi,
         idLevelHasil: idLevelHasil,
         idGuruPenguji: idGuruPenguji,
         skorObservasiLisan: skorObservasiLisan,
         skorDiagnostik: skorDiagnostik,
         rincianSkorPerBab: rincianSkorPerBab,
         nilaiTotal: nilaiTotal,
         keputusanAsesmen: keputusanAsesmen,
         catatanPedagogisGuru: catatanPedagogisGuru,
         waktuMulai: waktuMulai,
         waktuPengesahan: waktuPengesahan,
       );

  /// Returns a shallow copy of this [RiwayatAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RiwayatAsesmen copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    String? jenisAsesmen,
    _is.UuidValue? idSesi = const _is.$UndefinedUuidValue(),
    Object? idLevelDiuji = _Undefined,
    Object? idLevelRekomendasi = _Undefined,
    Object? idLevelHasil = _Undefined,
    _is.UuidValue? idGuruPenguji,
    Map<String, double>? skorObservasiLisan =
        const _is.$UndefinedMap<String, double>(),
    Object? skorDiagnostik = _Undefined,
    Map<String, double>? rincianSkorPerBab =
        const _is.$UndefinedMap<String, double>(),
    double? nilaiTotal,
    String? keputusanAsesmen,
    Object? catatanPedagogisGuru = _Undefined,
    DateTime? waktuMulai,
    DateTime? waktuPengesahan,
  }) {
    return RiwayatAsesmen(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      jenisAsesmen: jenisAsesmen ?? this.jenisAsesmen,
      idSesi: idSesi is _is.UndefinedSentinel ? this.idSesi : idSesi,
      idLevelDiuji: idLevelDiuji is String? ? idLevelDiuji : this.idLevelDiuji,
      idLevelRekomendasi: idLevelRekomendasi is String?
          ? idLevelRekomendasi
          : this.idLevelRekomendasi,
      idLevelHasil: idLevelHasil is String? ? idLevelHasil : this.idLevelHasil,
      idGuruPenguji: idGuruPenguji ?? this.idGuruPenguji,
      skorObservasiLisan: skorObservasiLisan is _is.UndefinedSentinel
          ? this.skorObservasiLisan?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : skorObservasiLisan,
      skorDiagnostik: skorDiagnostik is double?
          ? skorDiagnostik
          : this.skorDiagnostik,
      rincianSkorPerBab: rincianSkorPerBab is _is.UndefinedSentinel
          ? this.rincianSkorPerBab?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : rincianSkorPerBab,
      nilaiTotal: nilaiTotal ?? this.nilaiTotal,
      keputusanAsesmen: keputusanAsesmen ?? this.keputusanAsesmen,
      catatanPedagogisGuru: catatanPedagogisGuru is String?
          ? catatanPedagogisGuru
          : this.catatanPedagogisGuru,
      waktuMulai: waktuMulai ?? this.waktuMulai,
      waktuPengesahan: waktuPengesahan ?? this.waktuPengesahan,
    );
  }
}

class RiwayatAsesmenUpdateTable extends _is.UpdateTable<RiwayatAsesmenTable> {
  RiwayatAsesmenUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idSiswa(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idSiswa,
        value,
      );

  _is.ColumnValue<String, String> jenisAsesmen(String value) => _is.ColumnValue(
    table.jenisAsesmen,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idSesi(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.idSesi,
        value,
      );

  _is.ColumnValue<String, String> idLevelDiuji(String? value) =>
      _is.ColumnValue(
        table.idLevelDiuji,
        value,
      );

  _is.ColumnValue<String, String> idLevelRekomendasi(String? value) =>
      _is.ColumnValue(
        table.idLevelRekomendasi,
        value,
      );

  _is.ColumnValue<String, String> idLevelHasil(String? value) =>
      _is.ColumnValue(
        table.idLevelHasil,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idGuruPenguji(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idGuruPenguji,
    value,
  );

  _is.ColumnValue<Map<String, double>, Map<String, double>> skorObservasiLisan(
    Map<String, double>? value,
  ) => _is.ColumnValue(
    table.skorObservasiLisan,
    value,
  );

  _is.ColumnValue<double, double> skorDiagnostik(double? value) =>
      _is.ColumnValue(
        table.skorDiagnostik,
        value,
      );

  _is.ColumnValue<Map<String, double>, Map<String, double>> rincianSkorPerBab(
    Map<String, double>? value,
  ) => _is.ColumnValue(
    table.rincianSkorPerBab,
    value,
  );

  _is.ColumnValue<double, double> nilaiTotal(double value) => _is.ColumnValue(
    table.nilaiTotal,
    value,
  );

  _is.ColumnValue<String, String> keputusanAsesmen(String value) =>
      _is.ColumnValue(
        table.keputusanAsesmen,
        value,
      );

  _is.ColumnValue<String, String> catatanPedagogisGuru(String? value) =>
      _is.ColumnValue(
        table.catatanPedagogisGuru,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> waktuMulai(DateTime value) =>
      _is.ColumnValue(
        table.waktuMulai,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> waktuPengesahan(DateTime value) =>
      _is.ColumnValue(
        table.waktuPengesahan,
        value,
      );
}

class RiwayatAsesmenTable extends _is.Table<_is.UuidValue?> {
  RiwayatAsesmenTable({super.tableRelation})
    : super(tableName: 'riwayat_asesmen') {
    updateTable = RiwayatAsesmenUpdateTable(this);
    idSiswa = _is.ColumnUuid(
      'id_siswa',
      this,
      fieldName: 'idSiswa',
    );
    jenisAsesmen = _is.ColumnString(
      'jenis_asesmen',
      this,
      fieldName: 'jenisAsesmen',
    );
    idSesi = _is.ColumnUuid(
      'id_sesi',
      this,
      fieldName: 'idSesi',
    );
    idLevelDiuji = _is.ColumnString(
      'id_level_diuji',
      this,
      fieldName: 'idLevelDiuji',
    );
    idLevelRekomendasi = _is.ColumnString(
      'id_level_rekomendasi',
      this,
      fieldName: 'idLevelRekomendasi',
    );
    idLevelHasil = _is.ColumnString(
      'id_level_hasil',
      this,
      fieldName: 'idLevelHasil',
    );
    idGuruPenguji = _is.ColumnUuid(
      'id_guru_penguji',
      this,
      fieldName: 'idGuruPenguji',
    );
    skorObservasiLisan = _is.ColumnSerializable<Map<String, double>>(
      'skor_observasi_lisan',
      this,
      fieldName: 'skorObservasiLisan',
    );
    skorDiagnostik = _is.ColumnDouble(
      'skor_diagnostik',
      this,
      fieldName: 'skorDiagnostik',
    );
    rincianSkorPerBab = _is.ColumnSerializable<Map<String, double>>(
      'rincian_skor_per_bab',
      this,
      fieldName: 'rincianSkorPerBab',
    );
    nilaiTotal = _is.ColumnDouble(
      'nilai_total',
      this,
      fieldName: 'nilaiTotal',
    );
    keputusanAsesmen = _is.ColumnString(
      'keputusan_asesmen',
      this,
      fieldName: 'keputusanAsesmen',
    );
    catatanPedagogisGuru = _is.ColumnString(
      'catatan_pedagogis_guru',
      this,
      fieldName: 'catatanPedagogisGuru',
    );
    waktuMulai = _is.ColumnDateTime(
      'waktu_mulai',
      this,
      fieldName: 'waktuMulai',
    );
    waktuPengesahan = _is.ColumnDateTime(
      'waktu_pengesahan',
      this,
      hasDefault: true,
      fieldName: 'waktuPengesahan',
    );
  }

  late final RiwayatAsesmenUpdateTable updateTable;

  late final _is.ColumnUuid idSiswa;

  late final _is.ColumnString jenisAsesmen;

  late final _is.ColumnUuid idSesi;

  late final _is.ColumnString idLevelDiuji;

  late final _is.ColumnString idLevelRekomendasi;

  late final _is.ColumnString idLevelHasil;

  late final _is.ColumnUuid idGuruPenguji;

  late final _is.ColumnSerializable<Map<String, double>> skorObservasiLisan;

  late final _is.ColumnDouble skorDiagnostik;

  late final _is.ColumnSerializable<Map<String, double>> rincianSkorPerBab;

  late final _is.ColumnDouble nilaiTotal;

  late final _is.ColumnString keputusanAsesmen;

  late final _is.ColumnString catatanPedagogisGuru;

  late final _is.ColumnDateTime waktuMulai;

  late final _is.ColumnDateTime waktuPengesahan;

  @override
  List<_is.Column> get columns => [
    id,
    idSiswa,
    jenisAsesmen,
    idSesi,
    idLevelDiuji,
    idLevelRekomendasi,
    idLevelHasil,
    idGuruPenguji,
    skorObservasiLisan,
    skorDiagnostik,
    rincianSkorPerBab,
    nilaiTotal,
    keputusanAsesmen,
    catatanPedagogisGuru,
    waktuMulai,
    waktuPengesahan,
  ];
}

class RiwayatAsesmenInclude extends _is.IncludeObject {
  RiwayatAsesmenInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => RiwayatAsesmen.t;
}

class RiwayatAsesmenIncludeList extends _is.IncludeList {
  RiwayatAsesmenIncludeList._({
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RiwayatAsesmen.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => RiwayatAsesmen.t;
}

class RiwayatAsesmenRepository {
  const RiwayatAsesmenRepository._();

  /// Returns a list of [RiwayatAsesmen]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<RiwayatAsesmen>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RiwayatAsesmen>(
      where: where?.call(RiwayatAsesmen.t),
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RiwayatAsesmen]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `RiwayatAsesmen.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<RiwayatAsesmen>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RiwayatAsesmen>(
      where: where?.call(RiwayatAsesmen.t),
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RiwayatAsesmen] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<RiwayatAsesmen?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    int? offset,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RiwayatAsesmen>(
      where: where?.call(RiwayatAsesmen.t),
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RiwayatAsesmen] by its [id] or null if no such row exists.
  Future<RiwayatAsesmen?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RiwayatAsesmen>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RiwayatAsesmen]s in the list and returns the inserted rows.
  ///
  /// The returned [RiwayatAsesmen]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> insert(
    _is.DatabaseSession session,
    List<RiwayatAsesmen> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RiwayatAsesmen>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RiwayatAsesmen] and returns the inserted row.
  ///
  /// The returned [RiwayatAsesmen] will have its `id` field set.
  Future<RiwayatAsesmen> insertRow(
    _is.DatabaseSession session,
    RiwayatAsesmen row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RiwayatAsesmen>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RiwayatAsesmen]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [RiwayatAsesmen]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> upsert(
    _is.DatabaseSession session,
    List<RiwayatAsesmen> rows, {
    required _is.ColumnSelections<RiwayatAsesmenTable> conflictColumns,
    _is.ColumnSelections<RiwayatAsesmenTable>? updateColumns,
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RiwayatAsesmen>(
      rows,
      conflictColumns: conflictColumns(RiwayatAsesmen.t),
      updateColumns: updateColumns?.call(RiwayatAsesmen.t),
      updateWhere: updateWhere?.call(RiwayatAsesmen.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RiwayatAsesmen] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [RiwayatAsesmen] will have its `id` field set.
  Future<RiwayatAsesmen?> upsertRow(
    _is.DatabaseSession session,
    RiwayatAsesmen row, {
    required _is.ColumnSelections<RiwayatAsesmenTable> conflictColumns,
    _is.ColumnSelections<RiwayatAsesmenTable>? updateColumns,
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RiwayatAsesmen>(
      row,
      conflictColumns: conflictColumns(RiwayatAsesmen.t),
      updateColumns: updateColumns?.call(RiwayatAsesmen.t),
      updateWhere: updateWhere?.call(RiwayatAsesmen.t),
      transaction: transaction,
    );
  }

  /// Updates all [RiwayatAsesmen]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> update(
    _is.DatabaseSession session,
    List<RiwayatAsesmen> rows, {
    _is.ColumnSelections<RiwayatAsesmenTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RiwayatAsesmen>(
      rows,
      columns: columns?.call(RiwayatAsesmen.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RiwayatAsesmen]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RiwayatAsesmen> updateRow(
    _is.DatabaseSession session,
    RiwayatAsesmen row, {
    _is.ColumnSelections<RiwayatAsesmenTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RiwayatAsesmen>(
      row,
      columns: columns?.call(RiwayatAsesmen.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RiwayatAsesmen] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RiwayatAsesmen?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RiwayatAsesmenUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RiwayatAsesmen>(
      id,
      columnValues: columnValues(RiwayatAsesmen.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RiwayatAsesmen]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RiwayatAsesmenUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RiwayatAsesmenTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RiwayatAsesmen>(
      columnValues: columnValues(RiwayatAsesmen.t.updateTable),
      where: where(RiwayatAsesmen.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RiwayatAsesmen]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> delete(
    _is.DatabaseSession session,
    List<RiwayatAsesmen> rows, {
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RiwayatAsesmen>(
      rows,
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RiwayatAsesmen].
  Future<RiwayatAsesmen> deleteRow(
    _is.DatabaseSession session,
    RiwayatAsesmen row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RiwayatAsesmen>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatAsesmen>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiwayatAsesmenTable> where,
    _is.OrderByBuilder<RiwayatAsesmenTable>? orderBy,
    _is.OrderByListBuilder<RiwayatAsesmenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RiwayatAsesmen>(
      where: where(RiwayatAsesmen.t),
      orderBy: orderBy?.call(RiwayatAsesmen.t),
      orderByList: orderByList?.call(RiwayatAsesmen.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatAsesmenTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RiwayatAsesmen>(
      where: where?.call(RiwayatAsesmen.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RiwayatAsesmen] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiwayatAsesmenTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RiwayatAsesmen>(
      where: where(RiwayatAsesmen.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
