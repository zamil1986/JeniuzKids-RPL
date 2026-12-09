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
import 'package:serverpod/serverpod.dart' as _is;

abstract class RiwayatLatihan
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  RiwayatLatihan._({
    this.id,
    required this.idPercobaanLokal,
    required this.idSiswa,
    required this.idBab,
    this.idPendamping,
    required this.idPerangkat,
    required this.skorLatihan,
    required this.isTuntas,
    required this.waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) : waktuSinkronServer = waktuSinkronServer ?? DateTime.now();

  factory RiwayatLatihan({
    _is.UuidValue? id,
    required _is.UuidValue idPercobaanLokal,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idBab,
    _is.UuidValue? idPendamping,
    required String idPerangkat,
    required double skorLatihan,
    required bool isTuntas,
    required DateTime waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) = _RiwayatLatihanImpl;

  factory RiwayatLatihan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiwayatLatihan(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idPercobaanLokal: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPercobaanLokal'],
      ),
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idBab: _is.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      idPendamping: jsonSerialization['idPendamping'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['idPendamping'],
            ),
      idPerangkat: jsonSerialization['idPerangkat'] as String,
      skorLatihan: (jsonSerialization['skorLatihan'] as num).toDouble(),
      isTuntas: _is.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      waktuKerjaAsli: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuKerjaAsli'],
      ),
      waktuSinkronServer: jsonSerialization['waktuSinkronServer'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuSinkronServer'],
            ),
    );
  }

  static final t = RiwayatLatihanTable();

  static const db = RiwayatLatihanRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue idPercobaanLokal;

  _is.UuidValue idSiswa;

  _is.UuidValue idBab;

  _is.UuidValue? idPendamping;

  String idPerangkat;

  double skorLatihan;

  bool isTuntas;

  DateTime waktuKerjaAsli;

  DateTime waktuSinkronServer;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [RiwayatLatihan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  RiwayatLatihan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idPercobaanLokal,
    _is.UuidValue? idSiswa,
    _is.UuidValue? idBab,
    _is.UuidValue? idPendamping = const _is.$UndefinedUuidValue(),
    String? idPerangkat,
    double? skorLatihan,
    bool? isTuntas,
    DateTime? waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiwayatLatihan',
      if (id != null) 'id': id?.toJson(),
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (idPendamping != null) 'idPendamping': idPendamping?.toJson(),
      'idPerangkat': idPerangkat,
      'skorLatihan': skorLatihan,
      'isTuntas': isTuntas,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
      'waktuSinkronServer': waktuSinkronServer.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiwayatLatihan',
      if (id != null) 'id': id?.toJson(),
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (idPendamping != null) 'idPendamping': idPendamping?.toJson(),
      'idPerangkat': idPerangkat,
      'skorLatihan': skorLatihan,
      'isTuntas': isTuntas,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
      'waktuSinkronServer': waktuSinkronServer.toJson(),
    };
  }

  static RiwayatLatihanInclude include() {
    return RiwayatLatihanInclude._();
  }

  static RiwayatLatihanIncludeList includeList({
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    RiwayatLatihanInclude? include,
  }) {
    return RiwayatLatihanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RiwayatLatihanImpl extends RiwayatLatihan {
  _RiwayatLatihanImpl({
    _is.UuidValue? id,
    required _is.UuidValue idPercobaanLokal,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idBab,
    _is.UuidValue? idPendamping,
    required String idPerangkat,
    required double skorLatihan,
    required bool isTuntas,
    required DateTime waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) : super._(
         id: id,
         idPercobaanLokal: idPercobaanLokal,
         idSiswa: idSiswa,
         idBab: idBab,
         idPendamping: idPendamping,
         idPerangkat: idPerangkat,
         skorLatihan: skorLatihan,
         isTuntas: isTuntas,
         waktuKerjaAsli: waktuKerjaAsli,
         waktuSinkronServer: waktuSinkronServer,
       );

  /// Returns a shallow copy of this [RiwayatLatihan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  RiwayatLatihan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idPercobaanLokal,
    _is.UuidValue? idSiswa,
    _is.UuidValue? idBab,
    _is.UuidValue? idPendamping = const _is.$UndefinedUuidValue(),
    String? idPerangkat,
    double? skorLatihan,
    bool? isTuntas,
    DateTime? waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) {
    return RiwayatLatihan(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      idPendamping: idPendamping is _is.UndefinedSentinel
          ? this.idPendamping
          : idPendamping,
      idPerangkat: idPerangkat ?? this.idPerangkat,
      skorLatihan: skorLatihan ?? this.skorLatihan,
      isTuntas: isTuntas ?? this.isTuntas,
      waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
      waktuSinkronServer: waktuSinkronServer ?? this.waktuSinkronServer,
    );
  }
}

class RiwayatLatihanUpdateTable extends _is.UpdateTable<RiwayatLatihanTable> {
  RiwayatLatihanUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idPercobaanLokal(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idPercobaanLokal,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idSiswa(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idSiswa,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idBab(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idBab,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idPendamping(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.idPendamping,
    value,
  );

  _is.ColumnValue<String, String> idPerangkat(String value) => _is.ColumnValue(
    table.idPerangkat,
    value,
  );

  _is.ColumnValue<double, double> skorLatihan(double value) => _is.ColumnValue(
    table.skorLatihan,
    value,
  );

  _is.ColumnValue<bool, bool> isTuntas(bool value) => _is.ColumnValue(
    table.isTuntas,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktuKerjaAsli(DateTime value) =>
      _is.ColumnValue(
        table.waktuKerjaAsli,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> waktuSinkronServer(DateTime value) =>
      _is.ColumnValue(
        table.waktuSinkronServer,
        value,
      );
}

class RiwayatLatihanTable extends _is.Table<_is.UuidValue?> {
  RiwayatLatihanTable({super.tableRelation})
    : super(tableName: 'riwayat_latihan') {
    updateTable = RiwayatLatihanUpdateTable(this);
    idPercobaanLokal = _is.ColumnUuid(
      'id_percobaan_lokal',
      this,
      fieldName: 'idPercobaanLokal',
    );
    idSiswa = _is.ColumnUuid(
      'id_siswa',
      this,
      fieldName: 'idSiswa',
    );
    idBab = _is.ColumnUuid(
      'id_bab',
      this,
      fieldName: 'idBab',
    );
    idPendamping = _is.ColumnUuid(
      'id_pendamping',
      this,
      fieldName: 'idPendamping',
    );
    idPerangkat = _is.ColumnString(
      'id_perangkat',
      this,
      fieldName: 'idPerangkat',
    );
    skorLatihan = _is.ColumnDouble(
      'skor_latihan',
      this,
      fieldName: 'skorLatihan',
    );
    isTuntas = _is.ColumnBool(
      'is_tuntas',
      this,
      fieldName: 'isTuntas',
    );
    waktuKerjaAsli = _is.ColumnDateTime(
      'waktu_kerja_asli',
      this,
      fieldName: 'waktuKerjaAsli',
    );
    waktuSinkronServer = _is.ColumnDateTime(
      'waktu_sinkron_server',
      this,
      hasDefault: true,
      fieldName: 'waktuSinkronServer',
    );
  }

  late final RiwayatLatihanUpdateTable updateTable;

  late final _is.ColumnUuid idPercobaanLokal;

  late final _is.ColumnUuid idSiswa;

  late final _is.ColumnUuid idBab;

  late final _is.ColumnUuid idPendamping;

  late final _is.ColumnString idPerangkat;

  late final _is.ColumnDouble skorLatihan;

  late final _is.ColumnBool isTuntas;

  late final _is.ColumnDateTime waktuKerjaAsli;

  late final _is.ColumnDateTime waktuSinkronServer;

  @override
  List<_is.Column> get columns => [
    id,
    idPercobaanLokal,
    idSiswa,
    idBab,
    idPendamping,
    idPerangkat,
    skorLatihan,
    isTuntas,
    waktuKerjaAsli,
    waktuSinkronServer,
  ];
}

class RiwayatLatihanInclude extends _is.IncludeObject {
  RiwayatLatihanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => RiwayatLatihan.t;
}

class RiwayatLatihanIncludeList extends _is.IncludeList {
  RiwayatLatihanIncludeList._({
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RiwayatLatihan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => RiwayatLatihan.t;
}

class RiwayatLatihanRepository {
  const RiwayatLatihanRepository._();

  /// Returns a list of [RiwayatLatihan]s matching the given query parameters.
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
  Future<List<RiwayatLatihan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RiwayatLatihan>(
      where: where?.call(RiwayatLatihan.t),
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [RiwayatLatihan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `RiwayatLatihan.t`.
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
  _ida.Stream<List<RiwayatLatihan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<RiwayatLatihan>(
      where: where?.call(RiwayatLatihan.t),
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [RiwayatLatihan] matching the given query parameters.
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
  Future<RiwayatLatihan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    int? offset,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RiwayatLatihan>(
      where: where?.call(RiwayatLatihan.t),
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RiwayatLatihan] by its [id] or null if no such row exists.
  Future<RiwayatLatihan?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RiwayatLatihan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RiwayatLatihan]s in the list and returns the inserted rows.
  ///
  /// The returned [RiwayatLatihan]s will have their `id` fields set.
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
  Future<List<RiwayatLatihan>> insert(
    _is.DatabaseSession session,
    List<RiwayatLatihan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<RiwayatLatihan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [RiwayatLatihan] and returns the inserted row.
  ///
  /// The returned [RiwayatLatihan] will have its `id` field set.
  Future<RiwayatLatihan> insertRow(
    _is.DatabaseSession session,
    RiwayatLatihan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<RiwayatLatihan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [RiwayatLatihan]s in the list and returns the resulting rows.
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
  /// The returned [RiwayatLatihan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatLatihan>> upsert(
    _is.DatabaseSession session,
    List<RiwayatLatihan> rows, {
    required _is.ColumnSelections<RiwayatLatihanTable> conflictColumns,
    _is.ColumnSelections<RiwayatLatihanTable>? updateColumns,
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<RiwayatLatihan>(
      rows,
      conflictColumns: conflictColumns(RiwayatLatihan.t),
      updateColumns: updateColumns?.call(RiwayatLatihan.t),
      updateWhere: updateWhere?.call(RiwayatLatihan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [RiwayatLatihan] and returns the resulting row.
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
  /// The returned [RiwayatLatihan] will have its `id` field set.
  Future<RiwayatLatihan?> upsertRow(
    _is.DatabaseSession session,
    RiwayatLatihan row, {
    required _is.ColumnSelections<RiwayatLatihanTable> conflictColumns,
    _is.ColumnSelections<RiwayatLatihanTable>? updateColumns,
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<RiwayatLatihan>(
      row,
      conflictColumns: conflictColumns(RiwayatLatihan.t),
      updateColumns: updateColumns?.call(RiwayatLatihan.t),
      updateWhere: updateWhere?.call(RiwayatLatihan.t),
      transaction: transaction,
    );
  }

  /// Updates all [RiwayatLatihan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatLatihan>> update(
    _is.DatabaseSession session,
    List<RiwayatLatihan> rows, {
    _is.ColumnSelections<RiwayatLatihanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<RiwayatLatihan>(
      rows,
      columns: columns?.call(RiwayatLatihan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [RiwayatLatihan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RiwayatLatihan> updateRow(
    _is.DatabaseSession session,
    RiwayatLatihan row, {
    _is.ColumnSelections<RiwayatLatihanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<RiwayatLatihan>(
      row,
      columns: columns?.call(RiwayatLatihan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RiwayatLatihan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RiwayatLatihan?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RiwayatLatihanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<RiwayatLatihan>(
      id,
      columnValues: columnValues(RiwayatLatihan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RiwayatLatihan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<RiwayatLatihan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RiwayatLatihanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RiwayatLatihanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<RiwayatLatihan>(
      columnValues: columnValues(RiwayatLatihan.t.updateTable),
      where: where(RiwayatLatihan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [RiwayatLatihan]s in the list and returns the deleted rows.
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
  Future<List<RiwayatLatihan>> delete(
    _is.DatabaseSession session,
    List<RiwayatLatihan> rows, {
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<RiwayatLatihan>(
      rows,
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [RiwayatLatihan].
  Future<RiwayatLatihan> deleteRow(
    _is.DatabaseSession session,
    RiwayatLatihan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RiwayatLatihan>(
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
  Future<List<RiwayatLatihan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiwayatLatihanTable> where,
    _is.OrderByBuilder<RiwayatLatihanTable>? orderBy,
    _is.OrderByListBuilder<RiwayatLatihanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<RiwayatLatihan>(
      where: where(RiwayatLatihan.t),
      orderBy: orderBy?.call(RiwayatLatihan.t),
      orderByList: orderByList?.call(RiwayatLatihan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RiwayatLatihanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<RiwayatLatihan>(
      where: where?.call(RiwayatLatihan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RiwayatLatihan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RiwayatLatihanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RiwayatLatihan>(
      where: where(RiwayatLatihan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
