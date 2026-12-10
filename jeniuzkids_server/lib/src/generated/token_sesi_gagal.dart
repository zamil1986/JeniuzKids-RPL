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

abstract class TokenSesiGagal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TokenSesiGagal._({
    this.id,
    required this.idPerangkat,
    required this.waktu,
  });

  factory TokenSesiGagal({
    int? id,
    required _is.UuidValue idPerangkat,
    required DateTime waktu,
  }) = _TokenSesiGagalImpl;

  factory TokenSesiGagal.fromJson(Map<String, dynamic> jsonSerialization) {
    return TokenSesiGagal(
      id: jsonSerialization['id'] as int?,
      idPerangkat: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPerangkat'],
      ),
      waktu: _is.DateTimeJsonExtension.fromJson(jsonSerialization['waktu']),
    );
  }

  static final t = TokenSesiGagalTable();

  static const db = TokenSesiGagalRepository._();

  @override
  int? id;

  _is.UuidValue idPerangkat;

  DateTime waktu;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TokenSesiGagal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TokenSesiGagal copyWith({
    int? id,
    _is.UuidValue? idPerangkat,
    DateTime? waktu,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TokenSesiGagal',
      if (id != null) 'id': id,
      'idPerangkat': idPerangkat.toJson(),
      'waktu': waktu.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static TokenSesiGagalInclude include() {
    return TokenSesiGagalInclude._();
  }

  static TokenSesiGagalIncludeList includeList({
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    TokenSesiGagalInclude? include,
  }) {
    return TokenSesiGagalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TokenSesiGagalImpl extends TokenSesiGagal {
  _TokenSesiGagalImpl({
    int? id,
    required _is.UuidValue idPerangkat,
    required DateTime waktu,
  }) : super._(
         id: id,
         idPerangkat: idPerangkat,
         waktu: waktu,
       );

  /// Returns a shallow copy of this [TokenSesiGagal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TokenSesiGagal copyWith({
    Object? id = _Undefined,
    _is.UuidValue? idPerangkat,
    DateTime? waktu,
  }) {
    return TokenSesiGagal(
      id: id is int? ? id : this.id,
      idPerangkat: idPerangkat ?? this.idPerangkat,
      waktu: waktu ?? this.waktu,
    );
  }
}

class TokenSesiGagalUpdateTable extends _is.UpdateTable<TokenSesiGagalTable> {
  TokenSesiGagalUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idPerangkat(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idPerangkat,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktu(DateTime value) => _is.ColumnValue(
    table.waktu,
    value,
  );
}

class TokenSesiGagalTable extends _is.Table<int?> {
  TokenSesiGagalTable({super.tableRelation})
    : super(tableName: 'token_sesi_gagal') {
    updateTable = TokenSesiGagalUpdateTable(this);
    idPerangkat = _is.ColumnUuid(
      'id_perangkat',
      this,
      fieldName: 'idPerangkat',
    );
    waktu = _is.ColumnDateTime(
      'waktu',
      this,
    );
  }

  late final TokenSesiGagalUpdateTable updateTable;

  late final _is.ColumnUuid idPerangkat;

  late final _is.ColumnDateTime waktu;

  @override
  List<_is.Column> get columns => [
    id,
    idPerangkat,
    waktu,
  ];
}

class TokenSesiGagalInclude extends _is.IncludeObject {
  TokenSesiGagalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TokenSesiGagal.t;
}

class TokenSesiGagalIncludeList extends _is.IncludeList {
  TokenSesiGagalIncludeList._({
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TokenSesiGagal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TokenSesiGagal.t;
}

class TokenSesiGagalRepository {
  const TokenSesiGagalRepository._();

  /// Returns a list of [TokenSesiGagal]s matching the given query parameters.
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
  Future<List<TokenSesiGagal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TokenSesiGagal>(
      where: where?.call(TokenSesiGagal.t),
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TokenSesiGagal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TokenSesiGagal.t`.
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
  _ida.Stream<List<TokenSesiGagal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TokenSesiGagal>(
      where: where?.call(TokenSesiGagal.t),
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TokenSesiGagal] matching the given query parameters.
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
  Future<TokenSesiGagal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    int? offset,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TokenSesiGagal>(
      where: where?.call(TokenSesiGagal.t),
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TokenSesiGagal] by its [id] or null if no such row exists.
  Future<TokenSesiGagal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TokenSesiGagal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TokenSesiGagal]s in the list and returns the inserted rows.
  ///
  /// The returned [TokenSesiGagal]s will have their `id` fields set.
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
  Future<List<TokenSesiGagal>> insert(
    _is.DatabaseSession session,
    List<TokenSesiGagal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TokenSesiGagal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TokenSesiGagal] and returns the inserted row.
  ///
  /// The returned [TokenSesiGagal] will have its `id` field set.
  Future<TokenSesiGagal> insertRow(
    _is.DatabaseSession session,
    TokenSesiGagal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TokenSesiGagal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TokenSesiGagal]s in the list and returns the resulting rows.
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
  /// The returned [TokenSesiGagal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TokenSesiGagal>> upsert(
    _is.DatabaseSession session,
    List<TokenSesiGagal> rows, {
    required _is.ColumnSelections<TokenSesiGagalTable> conflictColumns,
    _is.ColumnSelections<TokenSesiGagalTable>? updateColumns,
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TokenSesiGagal>(
      rows,
      conflictColumns: conflictColumns(TokenSesiGagal.t),
      updateColumns: updateColumns?.call(TokenSesiGagal.t),
      updateWhere: updateWhere?.call(TokenSesiGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TokenSesiGagal] and returns the resulting row.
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
  /// The returned [TokenSesiGagal] will have its `id` field set.
  Future<TokenSesiGagal?> upsertRow(
    _is.DatabaseSession session,
    TokenSesiGagal row, {
    required _is.ColumnSelections<TokenSesiGagalTable> conflictColumns,
    _is.ColumnSelections<TokenSesiGagalTable>? updateColumns,
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TokenSesiGagal>(
      row,
      conflictColumns: conflictColumns(TokenSesiGagal.t),
      updateColumns: updateColumns?.call(TokenSesiGagal.t),
      updateWhere: updateWhere?.call(TokenSesiGagal.t),
      transaction: transaction,
    );
  }

  /// Updates all [TokenSesiGagal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TokenSesiGagal>> update(
    _is.DatabaseSession session,
    List<TokenSesiGagal> rows, {
    _is.ColumnSelections<TokenSesiGagalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TokenSesiGagal>(
      rows,
      columns: columns?.call(TokenSesiGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TokenSesiGagal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TokenSesiGagal> updateRow(
    _is.DatabaseSession session,
    TokenSesiGagal row, {
    _is.ColumnSelections<TokenSesiGagalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TokenSesiGagal>(
      row,
      columns: columns?.call(TokenSesiGagal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TokenSesiGagal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TokenSesiGagal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TokenSesiGagalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TokenSesiGagal>(
      id,
      columnValues: columnValues(TokenSesiGagal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TokenSesiGagal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TokenSesiGagal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TokenSesiGagalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TokenSesiGagalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TokenSesiGagal>(
      columnValues: columnValues(TokenSesiGagal.t.updateTable),
      where: where(TokenSesiGagal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TokenSesiGagal]s in the list and returns the deleted rows.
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
  Future<List<TokenSesiGagal>> delete(
    _is.DatabaseSession session,
    List<TokenSesiGagal> rows, {
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TokenSesiGagal>(
      rows,
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TokenSesiGagal].
  Future<TokenSesiGagal> deleteRow(
    _is.DatabaseSession session,
    TokenSesiGagal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TokenSesiGagal>(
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
  Future<List<TokenSesiGagal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TokenSesiGagalTable> where,
    _is.OrderByBuilder<TokenSesiGagalTable>? orderBy,
    _is.OrderByListBuilder<TokenSesiGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TokenSesiGagal>(
      where: where(TokenSesiGagal.t),
      orderBy: orderBy?.call(TokenSesiGagal.t),
      orderByList: orderByList?.call(TokenSesiGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TokenSesiGagalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TokenSesiGagal>(
      where: where?.call(TokenSesiGagal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TokenSesiGagal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TokenSesiGagalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TokenSesiGagal>(
      where: where(TokenSesiGagal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
