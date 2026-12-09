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

abstract class JejakPerubahan
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  JejakPerubahan._({
    this.id,
    required this.idSiswa,
    required this.jenisPerubahan,
    required this.idPenggunaPelaku,
    DateTime? waktu,
  }) : waktu = waktu ?? DateTime.now();

  factory JejakPerubahan({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required String jenisPerubahan,
    required _is.UuidValue idPenggunaPelaku,
    DateTime? waktu,
  }) = _JejakPerubahanImpl;

  factory JejakPerubahan.fromJson(Map<String, dynamic> jsonSerialization) {
    return JejakPerubahan(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      jenisPerubahan: jsonSerialization['jenisPerubahan'] as String,
      idPenggunaPelaku: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPenggunaPelaku'],
      ),
      waktu: jsonSerialization['waktu'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['waktu']),
    );
  }

  static final t = JejakPerubahanTable();

  static const db = JejakPerubahanRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue idSiswa;

  String jenisPerubahan;

  _is.UuidValue idPenggunaPelaku;

  DateTime waktu;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [JejakPerubahan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  JejakPerubahan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    String? jenisPerubahan,
    _is.UuidValue? idPenggunaPelaku,
    DateTime? waktu,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JejakPerubahan',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisPerubahan': jenisPerubahan,
      'idPenggunaPelaku': idPenggunaPelaku.toJson(),
      'waktu': waktu.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JejakPerubahan',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisPerubahan': jenisPerubahan,
      'idPenggunaPelaku': idPenggunaPelaku.toJson(),
      'waktu': waktu.toJson(),
    };
  }

  static JejakPerubahanInclude include() {
    return JejakPerubahanInclude._();
  }

  static JejakPerubahanIncludeList includeList({
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    JejakPerubahanInclude? include,
  }) {
    return JejakPerubahanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _JejakPerubahanImpl extends JejakPerubahan {
  _JejakPerubahanImpl({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required String jenisPerubahan,
    required _is.UuidValue idPenggunaPelaku,
    DateTime? waktu,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         jenisPerubahan: jenisPerubahan,
         idPenggunaPelaku: idPenggunaPelaku,
         waktu: waktu,
       );

  /// Returns a shallow copy of this [JejakPerubahan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  JejakPerubahan copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    String? jenisPerubahan,
    _is.UuidValue? idPenggunaPelaku,
    DateTime? waktu,
  }) {
    return JejakPerubahan(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      jenisPerubahan: jenisPerubahan ?? this.jenisPerubahan,
      idPenggunaPelaku: idPenggunaPelaku ?? this.idPenggunaPelaku,
      waktu: waktu ?? this.waktu,
    );
  }
}

class JejakPerubahanUpdateTable extends _is.UpdateTable<JejakPerubahanTable> {
  JejakPerubahanUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idSiswa(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idSiswa,
        value,
      );

  _is.ColumnValue<String, String> jenisPerubahan(String value) =>
      _is.ColumnValue(
        table.jenisPerubahan,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idPenggunaPelaku(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idPenggunaPelaku,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktu(DateTime value) => _is.ColumnValue(
    table.waktu,
    value,
  );
}

class JejakPerubahanTable extends _is.Table<_is.UuidValue?> {
  JejakPerubahanTable({super.tableRelation})
    : super(tableName: 'jejak_perubahan') {
    updateTable = JejakPerubahanUpdateTable(this);
    idSiswa = _is.ColumnUuid(
      'id_siswa',
      this,
      fieldName: 'idSiswa',
    );
    jenisPerubahan = _is.ColumnString(
      'jenis_perubahan',
      this,
      fieldName: 'jenisPerubahan',
    );
    idPenggunaPelaku = _is.ColumnUuid(
      'id_pengguna_pelaku',
      this,
      fieldName: 'idPenggunaPelaku',
    );
    waktu = _is.ColumnDateTime(
      'waktu',
      this,
      hasDefault: true,
    );
  }

  late final JejakPerubahanUpdateTable updateTable;

  late final _is.ColumnUuid idSiswa;

  late final _is.ColumnString jenisPerubahan;

  late final _is.ColumnUuid idPenggunaPelaku;

  late final _is.ColumnDateTime waktu;

  @override
  List<_is.Column> get columns => [
    id,
    idSiswa,
    jenisPerubahan,
    idPenggunaPelaku,
    waktu,
  ];
}

class JejakPerubahanInclude extends _is.IncludeObject {
  JejakPerubahanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => JejakPerubahan.t;
}

class JejakPerubahanIncludeList extends _is.IncludeList {
  JejakPerubahanIncludeList._({
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(JejakPerubahan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => JejakPerubahan.t;
}

class JejakPerubahanRepository {
  const JejakPerubahanRepository._();

  /// Returns a list of [JejakPerubahan]s matching the given query parameters.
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
  Future<List<JejakPerubahan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<JejakPerubahan>(
      where: where?.call(JejakPerubahan.t),
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [JejakPerubahan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `JejakPerubahan.t`.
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
  _ida.Stream<List<JejakPerubahan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<JejakPerubahan>(
      where: where?.call(JejakPerubahan.t),
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [JejakPerubahan] matching the given query parameters.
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
  Future<JejakPerubahan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    int? offset,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<JejakPerubahan>(
      where: where?.call(JejakPerubahan.t),
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [JejakPerubahan] by its [id] or null if no such row exists.
  Future<JejakPerubahan?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<JejakPerubahan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [JejakPerubahan]s in the list and returns the inserted rows.
  ///
  /// The returned [JejakPerubahan]s will have their `id` fields set.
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
  Future<List<JejakPerubahan>> insert(
    _is.DatabaseSession session,
    List<JejakPerubahan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<JejakPerubahan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [JejakPerubahan] and returns the inserted row.
  ///
  /// The returned [JejakPerubahan] will have its `id` field set.
  Future<JejakPerubahan> insertRow(
    _is.DatabaseSession session,
    JejakPerubahan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<JejakPerubahan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [JejakPerubahan]s in the list and returns the resulting rows.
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
  /// The returned [JejakPerubahan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JejakPerubahan>> upsert(
    _is.DatabaseSession session,
    List<JejakPerubahan> rows, {
    required _is.ColumnSelections<JejakPerubahanTable> conflictColumns,
    _is.ColumnSelections<JejakPerubahanTable>? updateColumns,
    _is.WhereExpressionBuilder<JejakPerubahanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<JejakPerubahan>(
      rows,
      conflictColumns: conflictColumns(JejakPerubahan.t),
      updateColumns: updateColumns?.call(JejakPerubahan.t),
      updateWhere: updateWhere?.call(JejakPerubahan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [JejakPerubahan] and returns the resulting row.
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
  /// The returned [JejakPerubahan] will have its `id` field set.
  Future<JejakPerubahan?> upsertRow(
    _is.DatabaseSession session,
    JejakPerubahan row, {
    required _is.ColumnSelections<JejakPerubahanTable> conflictColumns,
    _is.ColumnSelections<JejakPerubahanTable>? updateColumns,
    _is.WhereExpressionBuilder<JejakPerubahanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<JejakPerubahan>(
      row,
      conflictColumns: conflictColumns(JejakPerubahan.t),
      updateColumns: updateColumns?.call(JejakPerubahan.t),
      updateWhere: updateWhere?.call(JejakPerubahan.t),
      transaction: transaction,
    );
  }

  /// Updates all [JejakPerubahan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JejakPerubahan>> update(
    _is.DatabaseSession session,
    List<JejakPerubahan> rows, {
    _is.ColumnSelections<JejakPerubahanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<JejakPerubahan>(
      rows,
      columns: columns?.call(JejakPerubahan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [JejakPerubahan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<JejakPerubahan> updateRow(
    _is.DatabaseSession session,
    JejakPerubahan row, {
    _is.ColumnSelections<JejakPerubahanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<JejakPerubahan>(
      row,
      columns: columns?.call(JejakPerubahan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JejakPerubahan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<JejakPerubahan?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<JejakPerubahanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<JejakPerubahan>(
      id,
      columnValues: columnValues(JejakPerubahan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [JejakPerubahan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<JejakPerubahan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<JejakPerubahanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<JejakPerubahanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<JejakPerubahan>(
      columnValues: columnValues(JejakPerubahan.t.updateTable),
      where: where(JejakPerubahan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [JejakPerubahan]s in the list and returns the deleted rows.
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
  Future<List<JejakPerubahan>> delete(
    _is.DatabaseSession session,
    List<JejakPerubahan> rows, {
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<JejakPerubahan>(
      rows,
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [JejakPerubahan].
  Future<JejakPerubahan> deleteRow(
    _is.DatabaseSession session,
    JejakPerubahan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<JejakPerubahan>(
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
  Future<List<JejakPerubahan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JejakPerubahanTable> where,
    _is.OrderByBuilder<JejakPerubahanTable>? orderBy,
    _is.OrderByListBuilder<JejakPerubahanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<JejakPerubahan>(
      where: where(JejakPerubahan.t),
      orderBy: orderBy?.call(JejakPerubahan.t),
      orderByList: orderByList?.call(JejakPerubahan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<JejakPerubahanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<JejakPerubahan>(
      where: where?.call(JejakPerubahan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [JejakPerubahan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<JejakPerubahanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<JejakPerubahan>(
      where: where(JejakPerubahan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
