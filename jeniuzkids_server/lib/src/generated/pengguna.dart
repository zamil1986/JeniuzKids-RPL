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

abstract class Pengguna
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Pengguna._({
    this.id,
    required this.namaLengkap,
    required this.noHpAtauUsername,
    required this.passwordHash,
    required this.peran,
    this.idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) : statusAktif = statusAktif ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Pengguna({
    _is.UuidValue? id,
    required String namaLengkap,
    required String noHpAtauUsername,
    required String passwordHash,
    required String peran,
    _is.UuidValue? idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) = _PenggunaImpl;

  factory Pengguna.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pengguna(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      noHpAtauUsername: jsonSerialization['noHpAtauUsername'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      peran: jsonSerialization['peran'] as String,
      idRombelPerangkat: jsonSerialization['idRombelPerangkat'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['idRombelPerangkat'],
            ),
      statusAktif: jsonSerialization['statusAktif'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['statusAktif']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = PenggunaTable();

  static const db = PenggunaRepository._();

  @override
  _is.UuidValue? id;

  String namaLengkap;

  String noHpAtauUsername;

  String passwordHash;

  String peran;

  _is.UuidValue? idRombelPerangkat;

  bool statusAktif;

  DateTime createdAt;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Pengguna]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Pengguna copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? namaLengkap,
    String? noHpAtauUsername,
    String? passwordHash,
    String? peran,
    _is.UuidValue? idRombelPerangkat = const _is.$UndefinedUuidValue(),
    bool? statusAktif,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pengguna',
      if (id != null) 'id': id?.toJson(),
      'namaLengkap': namaLengkap,
      'noHpAtauUsername': noHpAtauUsername,
      'passwordHash': passwordHash,
      'peran': peran,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
      'statusAktif': statusAktif,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Pengguna',
      if (id != null) 'id': id?.toJson(),
      'namaLengkap': namaLengkap,
      'noHpAtauUsername': noHpAtauUsername,
      'passwordHash': passwordHash,
      'peran': peran,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
      'statusAktif': statusAktif,
      'createdAt': createdAt.toJson(),
    };
  }

  static PenggunaInclude include() {
    return PenggunaInclude._();
  }

  static PenggunaIncludeList includeList({
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    PenggunaInclude? include,
  }) {
    return PenggunaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _PenggunaImpl extends Pengguna {
  _PenggunaImpl({
    _is.UuidValue? id,
    required String namaLengkap,
    required String noHpAtauUsername,
    required String passwordHash,
    required String peran,
    _is.UuidValue? idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) : super._(
         id: id,
         namaLengkap: namaLengkap,
         noHpAtauUsername: noHpAtauUsername,
         passwordHash: passwordHash,
         peran: peran,
         idRombelPerangkat: idRombelPerangkat,
         statusAktif: statusAktif,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Pengguna]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Pengguna copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? namaLengkap,
    String? noHpAtauUsername,
    String? passwordHash,
    String? peran,
    _is.UuidValue? idRombelPerangkat = const _is.$UndefinedUuidValue(),
    bool? statusAktif,
    DateTime? createdAt,
  }) {
    return Pengguna(
      id: id is _is.UndefinedSentinel ? this.id : id,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      noHpAtauUsername: noHpAtauUsername ?? this.noHpAtauUsername,
      passwordHash: passwordHash ?? this.passwordHash,
      peran: peran ?? this.peran,
      idRombelPerangkat: idRombelPerangkat is _is.UndefinedSentinel
          ? this.idRombelPerangkat
          : idRombelPerangkat,
      statusAktif: statusAktif ?? this.statusAktif,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PenggunaUpdateTable extends _is.UpdateTable<PenggunaTable> {
  PenggunaUpdateTable(super.table);

  _is.ColumnValue<String, String> namaLengkap(String value) => _is.ColumnValue(
    table.namaLengkap,
    value,
  );

  _is.ColumnValue<String, String> noHpAtauUsername(String value) =>
      _is.ColumnValue(
        table.noHpAtauUsername,
        value,
      );

  _is.ColumnValue<String, String> passwordHash(String value) => _is.ColumnValue(
    table.passwordHash,
    value,
  );

  _is.ColumnValue<String, String> peran(String value) => _is.ColumnValue(
    table.peran,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idRombelPerangkat(
    _is.UuidValue? value,
  ) => _is.ColumnValue(
    table.idRombelPerangkat,
    value,
  );

  _is.ColumnValue<bool, bool> statusAktif(bool value) => _is.ColumnValue(
    table.statusAktif,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PenggunaTable extends _is.Table<_is.UuidValue?> {
  PenggunaTable({super.tableRelation}) : super(tableName: 'pengguna') {
    updateTable = PenggunaUpdateTable(this);
    namaLengkap = _is.ColumnString(
      'nama_lengkap',
      this,
      fieldName: 'namaLengkap',
    );
    noHpAtauUsername = _is.ColumnString(
      'no_hp_atau_username',
      this,
      fieldName: 'noHpAtauUsername',
    );
    passwordHash = _is.ColumnString(
      'password_hash',
      this,
      fieldName: 'passwordHash',
    );
    peran = _is.ColumnString(
      'peran',
      this,
    );
    idRombelPerangkat = _is.ColumnUuid(
      'id_rombel_perangkat',
      this,
      fieldName: 'idRombelPerangkat',
    );
    statusAktif = _is.ColumnBool(
      'status_aktif',
      this,
      hasDefault: true,
      fieldName: 'statusAktif',
    );
    createdAt = _is.ColumnDateTime(
      'created_at',
      this,
      hasDefault: true,
      fieldName: 'createdAt',
    );
  }

  late final PenggunaUpdateTable updateTable;

  late final _is.ColumnString namaLengkap;

  late final _is.ColumnString noHpAtauUsername;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnString peran;

  late final _is.ColumnUuid idRombelPerangkat;

  late final _is.ColumnBool statusAktif;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    namaLengkap,
    noHpAtauUsername,
    passwordHash,
    peran,
    idRombelPerangkat,
    statusAktif,
    createdAt,
  ];
}

class PenggunaInclude extends _is.IncludeObject {
  PenggunaInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Pengguna.t;
}

class PenggunaIncludeList extends _is.IncludeList {
  PenggunaIncludeList._({
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Pengguna.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Pengguna.t;
}

class PenggunaRepository {
  const PenggunaRepository._();

  /// Returns a list of [Pengguna]s matching the given query parameters.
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
  Future<List<Pengguna>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Pengguna>(
      where: where?.call(Pengguna.t),
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Pengguna]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Pengguna.t`.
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
  _ida.Stream<List<Pengguna>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Pengguna>(
      where: where?.call(Pengguna.t),
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Pengguna] matching the given query parameters.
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
  Future<Pengguna?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    int? offset,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Pengguna>(
      where: where?.call(Pengguna.t),
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Pengguna] by its [id] or null if no such row exists.
  Future<Pengguna?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Pengguna>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Pengguna]s in the list and returns the inserted rows.
  ///
  /// The returned [Pengguna]s will have their `id` fields set.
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
  Future<List<Pengguna>> insert(
    _is.DatabaseSession session,
    List<Pengguna> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Pengguna>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Pengguna] and returns the inserted row.
  ///
  /// The returned [Pengguna] will have its `id` field set.
  Future<Pengguna> insertRow(
    _is.DatabaseSession session,
    Pengguna row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Pengguna>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Pengguna]s in the list and returns the resulting rows.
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
  /// The returned [Pengguna]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pengguna>> upsert(
    _is.DatabaseSession session,
    List<Pengguna> rows, {
    required _is.ColumnSelections<PenggunaTable> conflictColumns,
    _is.ColumnSelections<PenggunaTable>? updateColumns,
    _is.WhereExpressionBuilder<PenggunaTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Pengguna>(
      rows,
      conflictColumns: conflictColumns(Pengguna.t),
      updateColumns: updateColumns?.call(Pengguna.t),
      updateWhere: updateWhere?.call(Pengguna.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Pengguna] and returns the resulting row.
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
  /// The returned [Pengguna] will have its `id` field set.
  Future<Pengguna?> upsertRow(
    _is.DatabaseSession session,
    Pengguna row, {
    required _is.ColumnSelections<PenggunaTable> conflictColumns,
    _is.ColumnSelections<PenggunaTable>? updateColumns,
    _is.WhereExpressionBuilder<PenggunaTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Pengguna>(
      row,
      conflictColumns: conflictColumns(Pengguna.t),
      updateColumns: updateColumns?.call(Pengguna.t),
      updateWhere: updateWhere?.call(Pengguna.t),
      transaction: transaction,
    );
  }

  /// Updates all [Pengguna]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pengguna>> update(
    _is.DatabaseSession session,
    List<Pengguna> rows, {
    _is.ColumnSelections<PenggunaTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Pengguna>(
      rows,
      columns: columns?.call(Pengguna.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Pengguna]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Pengguna> updateRow(
    _is.DatabaseSession session,
    Pengguna row, {
    _is.ColumnSelections<PenggunaTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Pengguna>(
      row,
      columns: columns?.call(Pengguna.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Pengguna] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Pengguna?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<PenggunaUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Pengguna>(
      id,
      columnValues: columnValues(Pengguna.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Pengguna]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Pengguna>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PenggunaUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PenggunaTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Pengguna>(
      columnValues: columnValues(Pengguna.t.updateTable),
      where: where(Pengguna.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Pengguna]s in the list and returns the deleted rows.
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
  Future<List<Pengguna>> delete(
    _is.DatabaseSession session,
    List<Pengguna> rows, {
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Pengguna>(
      rows,
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Pengguna].
  Future<Pengguna> deleteRow(
    _is.DatabaseSession session,
    Pengguna row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Pengguna>(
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
  Future<List<Pengguna>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PenggunaTable> where,
    _is.OrderByBuilder<PenggunaTable>? orderBy,
    _is.OrderByListBuilder<PenggunaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Pengguna>(
      where: where(Pengguna.t),
      orderBy: orderBy?.call(Pengguna.t),
      orderByList: orderByList?.call(Pengguna.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PenggunaTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Pengguna>(
      where: where?.call(Pengguna.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Pengguna] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PenggunaTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Pengguna>(
      where: where(Pengguna.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
