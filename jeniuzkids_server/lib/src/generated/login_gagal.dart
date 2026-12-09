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

abstract class LoginGagal
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LoginGagal._({
    this.id,
    required this.username,
    required this.waktu,
  });

  factory LoginGagal({
    int? id,
    required String username,
    required DateTime waktu,
  }) = _LoginGagalImpl;

  factory LoginGagal.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoginGagal(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      waktu: _is.DateTimeJsonExtension.fromJson(jsonSerialization['waktu']),
    );
  }

  static final t = LoginGagalTable();

  static const db = LoginGagalRepository._();

  @override
  int? id;

  String username;

  DateTime waktu;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LoginGagal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LoginGagal copyWith({
    int? id,
    String? username,
    DateTime? waktu,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoginGagal',
      if (id != null) 'id': id,
      'username': username,
      'waktu': waktu.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {};
  }

  static LoginGagalInclude include() {
    return LoginGagalInclude._();
  }

  static LoginGagalIncludeList includeList({
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    LoginGagalInclude? include,
  }) {
    return LoginGagalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LoginGagalImpl extends LoginGagal {
  _LoginGagalImpl({
    int? id,
    required String username,
    required DateTime waktu,
  }) : super._(
         id: id,
         username: username,
         waktu: waktu,
       );

  /// Returns a shallow copy of this [LoginGagal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LoginGagal copyWith({
    Object? id = _Undefined,
    String? username,
    DateTime? waktu,
  }) {
    return LoginGagal(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      waktu: waktu ?? this.waktu,
    );
  }
}

class LoginGagalUpdateTable extends _is.UpdateTable<LoginGagalTable> {
  LoginGagalUpdateTable(super.table);

  _is.ColumnValue<String, String> username(String value) => _is.ColumnValue(
    table.username,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktu(DateTime value) => _is.ColumnValue(
    table.waktu,
    value,
  );
}

class LoginGagalTable extends _is.Table<int?> {
  LoginGagalTable({super.tableRelation}) : super(tableName: 'login_gagal') {
    updateTable = LoginGagalUpdateTable(this);
    username = _is.ColumnString(
      'username',
      this,
    );
    waktu = _is.ColumnDateTime(
      'waktu',
      this,
    );
  }

  late final LoginGagalUpdateTable updateTable;

  late final _is.ColumnString username;

  late final _is.ColumnDateTime waktu;

  @override
  List<_is.Column> get columns => [
    id,
    username,
    waktu,
  ];
}

class LoginGagalInclude extends _is.IncludeObject {
  LoginGagalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LoginGagal.t;
}

class LoginGagalIncludeList extends _is.IncludeList {
  LoginGagalIncludeList._({
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LoginGagal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LoginGagal.t;
}

class LoginGagalRepository {
  const LoginGagalRepository._();

  /// Returns a list of [LoginGagal]s matching the given query parameters.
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
  Future<List<LoginGagal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LoginGagal>(
      where: where?.call(LoginGagal.t),
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LoginGagal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LoginGagal.t`.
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
  _ida.Stream<List<LoginGagal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LoginGagal>(
      where: where?.call(LoginGagal.t),
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LoginGagal] matching the given query parameters.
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
  Future<LoginGagal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    int? offset,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LoginGagal>(
      where: where?.call(LoginGagal.t),
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LoginGagal] by its [id] or null if no such row exists.
  Future<LoginGagal?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LoginGagal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LoginGagal]s in the list and returns the inserted rows.
  ///
  /// The returned [LoginGagal]s will have their `id` fields set.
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
  Future<List<LoginGagal>> insert(
    _is.DatabaseSession session,
    List<LoginGagal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LoginGagal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LoginGagal] and returns the inserted row.
  ///
  /// The returned [LoginGagal] will have its `id` field set.
  Future<LoginGagal> insertRow(
    _is.DatabaseSession session,
    LoginGagal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LoginGagal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LoginGagal]s in the list and returns the resulting rows.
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
  /// The returned [LoginGagal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoginGagal>> upsert(
    _is.DatabaseSession session,
    List<LoginGagal> rows, {
    required _is.ColumnSelections<LoginGagalTable> conflictColumns,
    _is.ColumnSelections<LoginGagalTable>? updateColumns,
    _is.WhereExpressionBuilder<LoginGagalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LoginGagal>(
      rows,
      conflictColumns: conflictColumns(LoginGagal.t),
      updateColumns: updateColumns?.call(LoginGagal.t),
      updateWhere: updateWhere?.call(LoginGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LoginGagal] and returns the resulting row.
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
  /// The returned [LoginGagal] will have its `id` field set.
  Future<LoginGagal?> upsertRow(
    _is.DatabaseSession session,
    LoginGagal row, {
    required _is.ColumnSelections<LoginGagalTable> conflictColumns,
    _is.ColumnSelections<LoginGagalTable>? updateColumns,
    _is.WhereExpressionBuilder<LoginGagalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LoginGagal>(
      row,
      conflictColumns: conflictColumns(LoginGagal.t),
      updateColumns: updateColumns?.call(LoginGagal.t),
      updateWhere: updateWhere?.call(LoginGagal.t),
      transaction: transaction,
    );
  }

  /// Updates all [LoginGagal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoginGagal>> update(
    _is.DatabaseSession session,
    List<LoginGagal> rows, {
    _is.ColumnSelections<LoginGagalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LoginGagal>(
      rows,
      columns: columns?.call(LoginGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LoginGagal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LoginGagal> updateRow(
    _is.DatabaseSession session,
    LoginGagal row, {
    _is.ColumnSelections<LoginGagalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LoginGagal>(
      row,
      columns: columns?.call(LoginGagal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LoginGagal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LoginGagal?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LoginGagalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LoginGagal>(
      id,
      columnValues: columnValues(LoginGagal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LoginGagal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LoginGagal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LoginGagalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<LoginGagalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LoginGagal>(
      columnValues: columnValues(LoginGagal.t.updateTable),
      where: where(LoginGagal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LoginGagal]s in the list and returns the deleted rows.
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
  Future<List<LoginGagal>> delete(
    _is.DatabaseSession session,
    List<LoginGagal> rows, {
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LoginGagal>(
      rows,
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LoginGagal].
  Future<LoginGagal> deleteRow(
    _is.DatabaseSession session,
    LoginGagal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LoginGagal>(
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
  Future<List<LoginGagal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoginGagalTable> where,
    _is.OrderByBuilder<LoginGagalTable>? orderBy,
    _is.OrderByListBuilder<LoginGagalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LoginGagal>(
      where: where(LoginGagal.t),
      orderBy: orderBy?.call(LoginGagal.t),
      orderByList: orderByList?.call(LoginGagal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LoginGagalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LoginGagal>(
      where: where?.call(LoginGagal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LoginGagal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LoginGagalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LoginGagal>(
      where: where(LoginGagal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
