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

abstract class LevelPembelajaran
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  LevelPembelajaran._({
    this.id,
    required this.idLevel,
    required this.kodeJenjangBskap,
    required this.namaLevelLapangan,
    required this.urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) : syaratProgresLatihan = syaratProgresLatihan ?? 85.0,
       syaratNilaiAsesmen = syaratNilaiAsesmen ?? 80.0;

  factory LevelPembelajaran({
    _is.UuidValue? id,
    required String idLevel,
    required String kodeJenjangBskap,
    required String namaLevelLapangan,
    required int urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) = _LevelPembelajaranImpl;

  factory LevelPembelajaran.fromJson(Map<String, dynamic> jsonSerialization) {
    return LevelPembelajaran(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kodeJenjangBskap: jsonSerialization['kodeJenjangBskap'] as String,
      namaLevelLapangan: jsonSerialization['namaLevelLapangan'] as String,
      urutanLevel: jsonSerialization['urutanLevel'] as int,
      syaratProgresLatihan: (jsonSerialization['syaratProgresLatihan'] as num?)
          ?.toDouble(),
      syaratNilaiAsesmen: (jsonSerialization['syaratNilaiAsesmen'] as num?)
          ?.toDouble(),
    );
  }

  static final t = LevelPembelajaranTable();

  static const db = LevelPembelajaranRepository._();

  @override
  _is.UuidValue? id;

  String idLevel;

  String kodeJenjangBskap;

  String namaLevelLapangan;

  int urutanLevel;

  double syaratProgresLatihan;

  double syaratNilaiAsesmen;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [LevelPembelajaran]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LevelPembelajaran copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? idLevel,
    String? kodeJenjangBskap,
    String? namaLevelLapangan,
    int? urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LevelPembelajaran',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kodeJenjangBskap': kodeJenjangBskap,
      'namaLevelLapangan': namaLevelLapangan,
      'urutanLevel': urutanLevel,
      'syaratProgresLatihan': syaratProgresLatihan,
      'syaratNilaiAsesmen': syaratNilaiAsesmen,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LevelPembelajaran',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kodeJenjangBskap': kodeJenjangBskap,
      'namaLevelLapangan': namaLevelLapangan,
      'urutanLevel': urutanLevel,
      'syaratProgresLatihan': syaratProgresLatihan,
      'syaratNilaiAsesmen': syaratNilaiAsesmen,
    };
  }

  static LevelPembelajaranInclude include() {
    return LevelPembelajaranInclude._();
  }

  static LevelPembelajaranIncludeList includeList({
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    LevelPembelajaranInclude? include,
  }) {
    return LevelPembelajaranIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _LevelPembelajaranImpl extends LevelPembelajaran {
  _LevelPembelajaranImpl({
    _is.UuidValue? id,
    required String idLevel,
    required String kodeJenjangBskap,
    required String namaLevelLapangan,
    required int urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) : super._(
         id: id,
         idLevel: idLevel,
         kodeJenjangBskap: kodeJenjangBskap,
         namaLevelLapangan: namaLevelLapangan,
         urutanLevel: urutanLevel,
         syaratProgresLatihan: syaratProgresLatihan,
         syaratNilaiAsesmen: syaratNilaiAsesmen,
       );

  /// Returns a shallow copy of this [LevelPembelajaran]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LevelPembelajaran copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? idLevel,
    String? kodeJenjangBskap,
    String? namaLevelLapangan,
    int? urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) {
    return LevelPembelajaran(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idLevel: idLevel ?? this.idLevel,
      kodeJenjangBskap: kodeJenjangBskap ?? this.kodeJenjangBskap,
      namaLevelLapangan: namaLevelLapangan ?? this.namaLevelLapangan,
      urutanLevel: urutanLevel ?? this.urutanLevel,
      syaratProgresLatihan: syaratProgresLatihan ?? this.syaratProgresLatihan,
      syaratNilaiAsesmen: syaratNilaiAsesmen ?? this.syaratNilaiAsesmen,
    );
  }
}

class LevelPembelajaranUpdateTable
    extends _is.UpdateTable<LevelPembelajaranTable> {
  LevelPembelajaranUpdateTable(super.table);

  _is.ColumnValue<String, String> idLevel(String value) => _is.ColumnValue(
    table.idLevel,
    value,
  );

  _is.ColumnValue<String, String> kodeJenjangBskap(String value) =>
      _is.ColumnValue(
        table.kodeJenjangBskap,
        value,
      );

  _is.ColumnValue<String, String> namaLevelLapangan(String value) =>
      _is.ColumnValue(
        table.namaLevelLapangan,
        value,
      );

  _is.ColumnValue<int, int> urutanLevel(int value) => _is.ColumnValue(
    table.urutanLevel,
    value,
  );

  _is.ColumnValue<double, double> syaratProgresLatihan(double value) =>
      _is.ColumnValue(
        table.syaratProgresLatihan,
        value,
      );

  _is.ColumnValue<double, double> syaratNilaiAsesmen(double value) =>
      _is.ColumnValue(
        table.syaratNilaiAsesmen,
        value,
      );
}

class LevelPembelajaranTable extends _is.Table<_is.UuidValue?> {
  LevelPembelajaranTable({super.tableRelation})
    : super(tableName: 'level_pembelajaran') {
    updateTable = LevelPembelajaranUpdateTable(this);
    idLevel = _is.ColumnString(
      'id_level',
      this,
      fieldName: 'idLevel',
    );
    kodeJenjangBskap = _is.ColumnString(
      'kode_jenjang_bskap',
      this,
      fieldName: 'kodeJenjangBskap',
    );
    namaLevelLapangan = _is.ColumnString(
      'nama_level_lapangan',
      this,
      fieldName: 'namaLevelLapangan',
    );
    urutanLevel = _is.ColumnInt(
      'urutan_level',
      this,
      fieldName: 'urutanLevel',
    );
    syaratProgresLatihan = _is.ColumnDouble(
      'syarat_progres_latihan',
      this,
      hasDefault: true,
      fieldName: 'syaratProgresLatihan',
    );
    syaratNilaiAsesmen = _is.ColumnDouble(
      'syarat_nilai_asesmen',
      this,
      hasDefault: true,
      fieldName: 'syaratNilaiAsesmen',
    );
  }

  late final LevelPembelajaranUpdateTable updateTable;

  late final _is.ColumnString idLevel;

  late final _is.ColumnString kodeJenjangBskap;

  late final _is.ColumnString namaLevelLapangan;

  late final _is.ColumnInt urutanLevel;

  late final _is.ColumnDouble syaratProgresLatihan;

  late final _is.ColumnDouble syaratNilaiAsesmen;

  @override
  List<_is.Column> get columns => [
    id,
    idLevel,
    kodeJenjangBskap,
    namaLevelLapangan,
    urutanLevel,
    syaratProgresLatihan,
    syaratNilaiAsesmen,
  ];
}

class LevelPembelajaranInclude extends _is.IncludeObject {
  LevelPembelajaranInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => LevelPembelajaran.t;
}

class LevelPembelajaranIncludeList extends _is.IncludeList {
  LevelPembelajaranIncludeList._({
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LevelPembelajaran.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => LevelPembelajaran.t;
}

class LevelPembelajaranRepository {
  const LevelPembelajaranRepository._();

  /// Returns a list of [LevelPembelajaran]s matching the given query parameters.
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
  Future<List<LevelPembelajaran>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LevelPembelajaran>(
      where: where?.call(LevelPembelajaran.t),
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LevelPembelajaran]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LevelPembelajaran.t`.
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
  _ida.Stream<List<LevelPembelajaran>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LevelPembelajaran>(
      where: where?.call(LevelPembelajaran.t),
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LevelPembelajaran] matching the given query parameters.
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
  Future<LevelPembelajaran?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    int? offset,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LevelPembelajaran>(
      where: where?.call(LevelPembelajaran.t),
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LevelPembelajaran] by its [id] or null if no such row exists.
  Future<LevelPembelajaran?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LevelPembelajaran>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LevelPembelajaran]s in the list and returns the inserted rows.
  ///
  /// The returned [LevelPembelajaran]s will have their `id` fields set.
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
  Future<List<LevelPembelajaran>> insert(
    _is.DatabaseSession session,
    List<LevelPembelajaran> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LevelPembelajaran>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LevelPembelajaran] and returns the inserted row.
  ///
  /// The returned [LevelPembelajaran] will have its `id` field set.
  Future<LevelPembelajaran> insertRow(
    _is.DatabaseSession session,
    LevelPembelajaran row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LevelPembelajaran>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LevelPembelajaran]s in the list and returns the resulting rows.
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
  /// The returned [LevelPembelajaran]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LevelPembelajaran>> upsert(
    _is.DatabaseSession session,
    List<LevelPembelajaran> rows, {
    required _is.ColumnSelections<LevelPembelajaranTable> conflictColumns,
    _is.ColumnSelections<LevelPembelajaranTable>? updateColumns,
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LevelPembelajaran>(
      rows,
      conflictColumns: conflictColumns(LevelPembelajaran.t),
      updateColumns: updateColumns?.call(LevelPembelajaran.t),
      updateWhere: updateWhere?.call(LevelPembelajaran.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LevelPembelajaran] and returns the resulting row.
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
  /// The returned [LevelPembelajaran] will have its `id` field set.
  Future<LevelPembelajaran?> upsertRow(
    _is.DatabaseSession session,
    LevelPembelajaran row, {
    required _is.ColumnSelections<LevelPembelajaranTable> conflictColumns,
    _is.ColumnSelections<LevelPembelajaranTable>? updateColumns,
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LevelPembelajaran>(
      row,
      conflictColumns: conflictColumns(LevelPembelajaran.t),
      updateColumns: updateColumns?.call(LevelPembelajaran.t),
      updateWhere: updateWhere?.call(LevelPembelajaran.t),
      transaction: transaction,
    );
  }

  /// Updates all [LevelPembelajaran]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LevelPembelajaran>> update(
    _is.DatabaseSession session,
    List<LevelPembelajaran> rows, {
    _is.ColumnSelections<LevelPembelajaranTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LevelPembelajaran>(
      rows,
      columns: columns?.call(LevelPembelajaran.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LevelPembelajaran]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LevelPembelajaran> updateRow(
    _is.DatabaseSession session,
    LevelPembelajaran row, {
    _is.ColumnSelections<LevelPembelajaranTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LevelPembelajaran>(
      row,
      columns: columns?.call(LevelPembelajaran.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LevelPembelajaran] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LevelPembelajaran?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<LevelPembelajaranUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LevelPembelajaran>(
      id,
      columnValues: columnValues(LevelPembelajaran.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LevelPembelajaran]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LevelPembelajaran>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LevelPembelajaranUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LevelPembelajaranTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LevelPembelajaran>(
      columnValues: columnValues(LevelPembelajaran.t.updateTable),
      where: where(LevelPembelajaran.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LevelPembelajaran]s in the list and returns the deleted rows.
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
  Future<List<LevelPembelajaran>> delete(
    _is.DatabaseSession session,
    List<LevelPembelajaran> rows, {
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LevelPembelajaran>(
      rows,
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LevelPembelajaran].
  Future<LevelPembelajaran> deleteRow(
    _is.DatabaseSession session,
    LevelPembelajaran row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LevelPembelajaran>(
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
  Future<List<LevelPembelajaran>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LevelPembelajaranTable> where,
    _is.OrderByBuilder<LevelPembelajaranTable>? orderBy,
    _is.OrderByListBuilder<LevelPembelajaranTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LevelPembelajaran>(
      where: where(LevelPembelajaran.t),
      orderBy: orderBy?.call(LevelPembelajaran.t),
      orderByList: orderByList?.call(LevelPembelajaran.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LevelPembelajaranTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LevelPembelajaran>(
      where: where?.call(LevelPembelajaran.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LevelPembelajaran] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LevelPembelajaranTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LevelPembelajaran>(
      where: where(LevelPembelajaran.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
