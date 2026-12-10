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
import 'jawaban_sesi.dart' as _ik4bshbc;

abstract class SesiAsesmenUlang
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  SesiAsesmenUlang._({
    this.id,
    required this.idSiswa,
    required this.idRombel,
    required this.idLevelDiuji,
    required this.idGuruPembuat,
    required this.token,
    required this.kedaluwarsaPada,
    String? statusSesi,
    this.idPerangkatPengguna,
    this.jawaban,
    this.waktuMulai,
    this.waktuDikirim,
  }) : statusSesi = statusSesi ?? 'MENUNGGU';

  factory SesiAsesmenUlang({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idRombel,
    required String idLevelDiuji,
    required _is.UuidValue idGuruPembuat,
    required String token,
    required DateTime kedaluwarsaPada,
    String? statusSesi,
    _is.UuidValue? idPerangkatPengguna,
    List<_ik4bshbc.JawabanSesi>? jawaban,
    DateTime? waktuMulai,
    DateTime? waktuDikirim,
  }) = _SesiAsesmenUlangImpl;

  factory SesiAsesmenUlang.fromJson(Map<String, dynamic> jsonSerialization) {
    return SesiAsesmenUlang(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idRombel: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String,
      idGuruPembuat: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruPembuat'],
      ),
      token: jsonSerialization['token'] as String,
      kedaluwarsaPada: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['kedaluwarsaPada'],
      ),
      statusSesi: jsonSerialization['statusSesi'] as String?,
      idPerangkatPengguna: jsonSerialization['idPerangkatPengguna'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['idPerangkatPengguna'],
            ),
      jawaban: jsonSerialization['jawaban'] == null
          ? null
          : _iz87jvfn.Protocol().deserialize<List<_ik4bshbc.JawabanSesi>>(
              jsonSerialization['jawaban'],
            ),
      waktuMulai: jsonSerialization['waktuMulai'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['waktuMulai']),
      waktuDikirim: jsonSerialization['waktuDikirim'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuDikirim'],
            ),
    );
  }

  static final t = SesiAsesmenUlangTable();

  static const db = SesiAsesmenUlangRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue idSiswa;

  _is.UuidValue idRombel;

  String idLevelDiuji;

  _is.UuidValue idGuruPembuat;

  String token;

  DateTime kedaluwarsaPada;

  String statusSesi;

  _is.UuidValue? idPerangkatPengguna;

  List<_ik4bshbc.JawabanSesi>? jawaban;

  DateTime? waktuMulai;

  DateTime? waktuDikirim;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [SesiAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SesiAsesmenUlang copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    _is.UuidValue? idRombel,
    String? idLevelDiuji,
    _is.UuidValue? idGuruPembuat,
    String? token,
    DateTime? kedaluwarsaPada,
    String? statusSesi,
    _is.UuidValue? idPerangkatPengguna = const _is.$UndefinedUuidValue(),
    List<_ik4bshbc.JawabanSesi>? jawaban =
        const _is.$UndefinedList<_ik4bshbc.JawabanSesi>(),
    DateTime? waktuMulai = const _is.$UndefinedDateTime(),
    DateTime? waktuDikirim = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SesiAsesmenUlang',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idRombel': idRombel.toJson(),
      'idLevelDiuji': idLevelDiuji,
      'idGuruPembuat': idGuruPembuat.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      'statusSesi': statusSesi,
      if (idPerangkatPengguna != null)
        'idPerangkatPengguna': idPerangkatPengguna?.toJson(),
      if (jawaban != null)
        'jawaban': jawaban?.toJson(valueToJson: (v) => v.toJson()),
      if (waktuMulai != null) 'waktuMulai': waktuMulai?.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SesiAsesmenUlang',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idRombel': idRombel.toJson(),
      'idLevelDiuji': idLevelDiuji,
      'idGuruPembuat': idGuruPembuat.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      'statusSesi': statusSesi,
      if (idPerangkatPengguna != null)
        'idPerangkatPengguna': idPerangkatPengguna?.toJson(),
      if (jawaban != null)
        'jawaban': jawaban?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (waktuMulai != null) 'waktuMulai': waktuMulai?.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
    };
  }

  static SesiAsesmenUlangInclude include() {
    return SesiAsesmenUlangInclude._();
  }

  static SesiAsesmenUlangIncludeList includeList({
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    SesiAsesmenUlangInclude? include,
  }) {
    return SesiAsesmenUlangIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _SesiAsesmenUlangImpl extends SesiAsesmenUlang {
  _SesiAsesmenUlangImpl({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idRombel,
    required String idLevelDiuji,
    required _is.UuidValue idGuruPembuat,
    required String token,
    required DateTime kedaluwarsaPada,
    String? statusSesi,
    _is.UuidValue? idPerangkatPengguna,
    List<_ik4bshbc.JawabanSesi>? jawaban,
    DateTime? waktuMulai,
    DateTime? waktuDikirim,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         idRombel: idRombel,
         idLevelDiuji: idLevelDiuji,
         idGuruPembuat: idGuruPembuat,
         token: token,
         kedaluwarsaPada: kedaluwarsaPada,
         statusSesi: statusSesi,
         idPerangkatPengguna: idPerangkatPengguna,
         jawaban: jawaban,
         waktuMulai: waktuMulai,
         waktuDikirim: waktuDikirim,
       );

  /// Returns a shallow copy of this [SesiAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SesiAsesmenUlang copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    _is.UuidValue? idRombel,
    String? idLevelDiuji,
    _is.UuidValue? idGuruPembuat,
    String? token,
    DateTime? kedaluwarsaPada,
    String? statusSesi,
    _is.UuidValue? idPerangkatPengguna = const _is.$UndefinedUuidValue(),
    List<_ik4bshbc.JawabanSesi>? jawaban =
        const _is.$UndefinedList<_ik4bshbc.JawabanSesi>(),
    DateTime? waktuMulai = const _is.$UndefinedDateTime(),
    DateTime? waktuDikirim = const _is.$UndefinedDateTime(),
  }) {
    return SesiAsesmenUlang(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      idRombel: idRombel ?? this.idRombel,
      idLevelDiuji: idLevelDiuji ?? this.idLevelDiuji,
      idGuruPembuat: idGuruPembuat ?? this.idGuruPembuat,
      token: token ?? this.token,
      kedaluwarsaPada: kedaluwarsaPada ?? this.kedaluwarsaPada,
      statusSesi: statusSesi ?? this.statusSesi,
      idPerangkatPengguna: idPerangkatPengguna is _is.UndefinedSentinel
          ? this.idPerangkatPengguna
          : idPerangkatPengguna,
      jawaban: jawaban is _is.UndefinedSentinel
          ? this.jawaban?.map((e0) => e0.copyWith()).toList()
          : jawaban,
      waktuMulai: waktuMulai is _is.UndefinedSentinel
          ? this.waktuMulai
          : waktuMulai,
      waktuDikirim: waktuDikirim is _is.UndefinedSentinel
          ? this.waktuDikirim
          : waktuDikirim,
    );
  }
}

class SesiAsesmenUlangUpdateTable
    extends _is.UpdateTable<SesiAsesmenUlangTable> {
  SesiAsesmenUlangUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idSiswa(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idSiswa,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idRombel(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idRombel,
        value,
      );

  _is.ColumnValue<String, String> idLevelDiuji(String value) => _is.ColumnValue(
    table.idLevelDiuji,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idGuruPembuat(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idGuruPembuat,
    value,
  );

  _is.ColumnValue<String, String> token(String value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> kedaluwarsaPada(DateTime value) =>
      _is.ColumnValue(
        table.kedaluwarsaPada,
        value,
      );

  _is.ColumnValue<String, String> statusSesi(String value) => _is.ColumnValue(
    table.statusSesi,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idPerangkatPengguna(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.idPerangkatPengguna,
    value,
  );

  _is.ColumnValue<List<_ik4bshbc.JawabanSesi>, List<_ik4bshbc.JawabanSesi>>
  jawaban(List<_ik4bshbc.JawabanSesi>? value) => _is.ColumnValue(
    table.jawaban,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktuMulai(DateTime? value) =>
      _is.ColumnValue(
        table.waktuMulai,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> waktuDikirim(DateTime? value) =>
      _is.ColumnValue(
        table.waktuDikirim,
        value,
      );
}

class SesiAsesmenUlangTable extends _is.Table<_is.UuidValue?> {
  SesiAsesmenUlangTable({super.tableRelation})
    : super(tableName: 'sesi_asesmen_ulang') {
    updateTable = SesiAsesmenUlangUpdateTable(this);
    idSiswa = _is.ColumnUuid(
      'id_siswa',
      this,
      fieldName: 'idSiswa',
    );
    idRombel = _is.ColumnUuid(
      'id_rombel',
      this,
      fieldName: 'idRombel',
    );
    idLevelDiuji = _is.ColumnString(
      'id_level_diuji',
      this,
      fieldName: 'idLevelDiuji',
    );
    idGuruPembuat = _is.ColumnUuid(
      'id_guru_pembuat',
      this,
      fieldName: 'idGuruPembuat',
    );
    token = _is.ColumnString(
      'token',
      this,
    );
    kedaluwarsaPada = _is.ColumnDateTime(
      'kedaluwarsa_pada',
      this,
      fieldName: 'kedaluwarsaPada',
    );
    statusSesi = _is.ColumnString(
      'status_sesi',
      this,
      hasDefault: true,
      fieldName: 'statusSesi',
    );
    idPerangkatPengguna = _is.ColumnUuid(
      'id_perangkat_pengguna',
      this,
      fieldName: 'idPerangkatPengguna',
    );
    jawaban = _is.ColumnSerializable<List<_ik4bshbc.JawabanSesi>>(
      'jawaban',
      this,
    );
    waktuMulai = _is.ColumnDateTime(
      'waktu_mulai',
      this,
      fieldName: 'waktuMulai',
    );
    waktuDikirim = _is.ColumnDateTime(
      'waktu_dikirim',
      this,
      fieldName: 'waktuDikirim',
    );
  }

  late final SesiAsesmenUlangUpdateTable updateTable;

  late final _is.ColumnUuid idSiswa;

  late final _is.ColumnUuid idRombel;

  late final _is.ColumnString idLevelDiuji;

  late final _is.ColumnUuid idGuruPembuat;

  late final _is.ColumnString token;

  late final _is.ColumnDateTime kedaluwarsaPada;

  late final _is.ColumnString statusSesi;

  late final _is.ColumnUuid idPerangkatPengguna;

  late final _is.ColumnSerializable<List<_ik4bshbc.JawabanSesi>> jawaban;

  late final _is.ColumnDateTime waktuMulai;

  late final _is.ColumnDateTime waktuDikirim;

  @override
  List<_is.Column> get columns => [
    id,
    idSiswa,
    idRombel,
    idLevelDiuji,
    idGuruPembuat,
    token,
    kedaluwarsaPada,
    statusSesi,
    idPerangkatPengguna,
    jawaban,
    waktuMulai,
    waktuDikirim,
  ];
}

class SesiAsesmenUlangInclude extends _is.IncludeObject {
  SesiAsesmenUlangInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => SesiAsesmenUlang.t;
}

class SesiAsesmenUlangIncludeList extends _is.IncludeList {
  SesiAsesmenUlangIncludeList._({
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SesiAsesmenUlang.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => SesiAsesmenUlang.t;
}

class SesiAsesmenUlangRepository {
  const SesiAsesmenUlangRepository._();

  /// Returns a list of [SesiAsesmenUlang]s matching the given query parameters.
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
  Future<List<SesiAsesmenUlang>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SesiAsesmenUlang>(
      where: where?.call(SesiAsesmenUlang.t),
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SesiAsesmenUlang]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SesiAsesmenUlang.t`.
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
  _ida.Stream<List<SesiAsesmenUlang>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SesiAsesmenUlang>(
      where: where?.call(SesiAsesmenUlang.t),
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SesiAsesmenUlang] matching the given query parameters.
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
  Future<SesiAsesmenUlang?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    int? offset,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SesiAsesmenUlang>(
      where: where?.call(SesiAsesmenUlang.t),
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SesiAsesmenUlang] by its [id] or null if no such row exists.
  Future<SesiAsesmenUlang?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SesiAsesmenUlang>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SesiAsesmenUlang]s in the list and returns the inserted rows.
  ///
  /// The returned [SesiAsesmenUlang]s will have their `id` fields set.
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
  Future<List<SesiAsesmenUlang>> insert(
    _is.DatabaseSession session,
    List<SesiAsesmenUlang> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SesiAsesmenUlang>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SesiAsesmenUlang] and returns the inserted row.
  ///
  /// The returned [SesiAsesmenUlang] will have its `id` field set.
  Future<SesiAsesmenUlang> insertRow(
    _is.DatabaseSession session,
    SesiAsesmenUlang row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SesiAsesmenUlang>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SesiAsesmenUlang]s in the list and returns the resulting rows.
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
  /// The returned [SesiAsesmenUlang]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SesiAsesmenUlang>> upsert(
    _is.DatabaseSession session,
    List<SesiAsesmenUlang> rows, {
    required _is.ColumnSelections<SesiAsesmenUlangTable> conflictColumns,
    _is.ColumnSelections<SesiAsesmenUlangTable>? updateColumns,
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SesiAsesmenUlang>(
      rows,
      conflictColumns: conflictColumns(SesiAsesmenUlang.t),
      updateColumns: updateColumns?.call(SesiAsesmenUlang.t),
      updateWhere: updateWhere?.call(SesiAsesmenUlang.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SesiAsesmenUlang] and returns the resulting row.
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
  /// The returned [SesiAsesmenUlang] will have its `id` field set.
  Future<SesiAsesmenUlang?> upsertRow(
    _is.DatabaseSession session,
    SesiAsesmenUlang row, {
    required _is.ColumnSelections<SesiAsesmenUlangTable> conflictColumns,
    _is.ColumnSelections<SesiAsesmenUlangTable>? updateColumns,
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SesiAsesmenUlang>(
      row,
      conflictColumns: conflictColumns(SesiAsesmenUlang.t),
      updateColumns: updateColumns?.call(SesiAsesmenUlang.t),
      updateWhere: updateWhere?.call(SesiAsesmenUlang.t),
      transaction: transaction,
    );
  }

  /// Updates all [SesiAsesmenUlang]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SesiAsesmenUlang>> update(
    _is.DatabaseSession session,
    List<SesiAsesmenUlang> rows, {
    _is.ColumnSelections<SesiAsesmenUlangTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SesiAsesmenUlang>(
      rows,
      columns: columns?.call(SesiAsesmenUlang.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SesiAsesmenUlang]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SesiAsesmenUlang> updateRow(
    _is.DatabaseSession session,
    SesiAsesmenUlang row, {
    _is.ColumnSelections<SesiAsesmenUlangTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SesiAsesmenUlang>(
      row,
      columns: columns?.call(SesiAsesmenUlang.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SesiAsesmenUlang] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SesiAsesmenUlang?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<SesiAsesmenUlangUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SesiAsesmenUlang>(
      id,
      columnValues: columnValues(SesiAsesmenUlang.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SesiAsesmenUlang]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SesiAsesmenUlang>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SesiAsesmenUlangUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<SesiAsesmenUlangTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SesiAsesmenUlang>(
      columnValues: columnValues(SesiAsesmenUlang.t.updateTable),
      where: where(SesiAsesmenUlang.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SesiAsesmenUlang]s in the list and returns the deleted rows.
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
  Future<List<SesiAsesmenUlang>> delete(
    _is.DatabaseSession session,
    List<SesiAsesmenUlang> rows, {
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SesiAsesmenUlang>(
      rows,
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SesiAsesmenUlang].
  Future<SesiAsesmenUlang> deleteRow(
    _is.DatabaseSession session,
    SesiAsesmenUlang row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SesiAsesmenUlang>(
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
  Future<List<SesiAsesmenUlang>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SesiAsesmenUlangTable> where,
    _is.OrderByBuilder<SesiAsesmenUlangTable>? orderBy,
    _is.OrderByListBuilder<SesiAsesmenUlangTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SesiAsesmenUlang>(
      where: where(SesiAsesmenUlang.t),
      orderBy: orderBy?.call(SesiAsesmenUlang.t),
      orderByList: orderByList?.call(SesiAsesmenUlang.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SesiAsesmenUlangTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SesiAsesmenUlang>(
      where: where?.call(SesiAsesmenUlang.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SesiAsesmenUlang] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SesiAsesmenUlangTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SesiAsesmenUlang>(
      where: where(SesiAsesmenUlang.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
