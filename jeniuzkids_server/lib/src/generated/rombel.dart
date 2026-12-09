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

abstract class Rombel
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Rombel._({
    this.id,
    required this.namaRombel,
    required this.tingkatKelas,
    required this.tahunAjaran,
    int? kuotaMaksimal,
    required this.idGuruWali,
  }) : kuotaMaksimal = kuotaMaksimal ?? 28;

  factory Rombel({
    _is.UuidValue? id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    int? kuotaMaksimal,
    required _is.UuidValue idGuruWali,
  }) = _RombelImpl;

  factory Rombel.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rombel(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      namaRombel: jsonSerialization['namaRombel'] as String,
      tingkatKelas: jsonSerialization['tingkatKelas'] as int,
      tahunAjaran: jsonSerialization['tahunAjaran'] as String,
      kuotaMaksimal: jsonSerialization['kuotaMaksimal'] as int?,
      idGuruWali: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruWali'],
      ),
    );
  }

  static final t = RombelTable();

  static const db = RombelRepository._();

  @override
  _is.UuidValue? id;

  String namaRombel;

  int tingkatKelas;

  String tahunAjaran;

  int kuotaMaksimal;

  _is.UuidValue idGuruWali;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Rombel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Rombel copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    _is.UuidValue? idGuruWali,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rombel',
      if (id != null) 'id': id?.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'idGuruWali': idGuruWali.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rombel',
      if (id != null) 'id': id?.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'idGuruWali': idGuruWali.toJson(),
    };
  }

  static RombelInclude include() {
    return RombelInclude._();
  }

  static RombelIncludeList includeList({
    _is.WhereExpressionBuilder<RombelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    RombelInclude? include,
  }) {
    return RombelIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _RombelImpl extends Rombel {
  _RombelImpl({
    _is.UuidValue? id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    int? kuotaMaksimal,
    required _is.UuidValue idGuruWali,
  }) : super._(
         id: id,
         namaRombel: namaRombel,
         tingkatKelas: tingkatKelas,
         tahunAjaran: tahunAjaran,
         kuotaMaksimal: kuotaMaksimal,
         idGuruWali: idGuruWali,
       );

  /// Returns a shallow copy of this [Rombel]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Rombel copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    _is.UuidValue? idGuruWali,
  }) {
    return Rombel(
      id: id is _is.UndefinedSentinel ? this.id : id,
      namaRombel: namaRombel ?? this.namaRombel,
      tingkatKelas: tingkatKelas ?? this.tingkatKelas,
      tahunAjaran: tahunAjaran ?? this.tahunAjaran,
      kuotaMaksimal: kuotaMaksimal ?? this.kuotaMaksimal,
      idGuruWali: idGuruWali ?? this.idGuruWali,
    );
  }
}

class RombelUpdateTable extends _is.UpdateTable<RombelTable> {
  RombelUpdateTable(super.table);

  _is.ColumnValue<String, String> namaRombel(String value) => _is.ColumnValue(
    table.namaRombel,
    value,
  );

  _is.ColumnValue<int, int> tingkatKelas(int value) => _is.ColumnValue(
    table.tingkatKelas,
    value,
  );

  _is.ColumnValue<String, String> tahunAjaran(String value) => _is.ColumnValue(
    table.tahunAjaran,
    value,
  );

  _is.ColumnValue<int, int> kuotaMaksimal(int value) => _is.ColumnValue(
    table.kuotaMaksimal,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idGuruWali(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.idGuruWali,
    value,
  );
}

class RombelTable extends _is.Table<_is.UuidValue?> {
  RombelTable({super.tableRelation}) : super(tableName: 'rombel') {
    updateTable = RombelUpdateTable(this);
    namaRombel = _is.ColumnString(
      'nama_rombel',
      this,
      fieldName: 'namaRombel',
    );
    tingkatKelas = _is.ColumnInt(
      'tingkat_kelas',
      this,
      fieldName: 'tingkatKelas',
    );
    tahunAjaran = _is.ColumnString(
      'tahun_ajaran',
      this,
      fieldName: 'tahunAjaran',
    );
    kuotaMaksimal = _is.ColumnInt(
      'kuota_maksimal',
      this,
      hasDefault: true,
      fieldName: 'kuotaMaksimal',
    );
    idGuruWali = _is.ColumnUuid(
      'id_guru_wali',
      this,
      fieldName: 'idGuruWali',
    );
  }

  late final RombelUpdateTable updateTable;

  late final _is.ColumnString namaRombel;

  late final _is.ColumnInt tingkatKelas;

  late final _is.ColumnString tahunAjaran;

  late final _is.ColumnInt kuotaMaksimal;

  late final _is.ColumnUuid idGuruWali;

  @override
  List<_is.Column> get columns => [
    id,
    namaRombel,
    tingkatKelas,
    tahunAjaran,
    kuotaMaksimal,
    idGuruWali,
  ];
}

class RombelInclude extends _is.IncludeObject {
  RombelInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Rombel.t;
}

class RombelIncludeList extends _is.IncludeList {
  RombelIncludeList._({
    _is.WhereExpressionBuilder<RombelTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Rombel.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Rombel.t;
}

class RombelRepository {
  const RombelRepository._();

  /// Returns a list of [Rombel]s matching the given query parameters.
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
  Future<List<Rombel>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RombelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Rombel>(
      where: where?.call(Rombel.t),
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Rombel]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Rombel.t`.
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
  _ida.Stream<List<Rombel>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RombelTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Rombel>(
      where: where?.call(Rombel.t),
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Rombel] matching the given query parameters.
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
  Future<Rombel?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RombelTable>? where,
    int? offset,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Rombel>(
      where: where?.call(Rombel.t),
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Rombel] by its [id] or null if no such row exists.
  Future<Rombel?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Rombel>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Rombel]s in the list and returns the inserted rows.
  ///
  /// The returned [Rombel]s will have their `id` fields set.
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
  Future<List<Rombel>> insert(
    _is.DatabaseSession session,
    List<Rombel> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Rombel>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Rombel] and returns the inserted row.
  ///
  /// The returned [Rombel] will have its `id` field set.
  Future<Rombel> insertRow(
    _is.DatabaseSession session,
    Rombel row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Rombel>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Rombel]s in the list and returns the resulting rows.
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
  /// The returned [Rombel]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rombel>> upsert(
    _is.DatabaseSession session,
    List<Rombel> rows, {
    required _is.ColumnSelections<RombelTable> conflictColumns,
    _is.ColumnSelections<RombelTable>? updateColumns,
    _is.WhereExpressionBuilder<RombelTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Rombel>(
      rows,
      conflictColumns: conflictColumns(Rombel.t),
      updateColumns: updateColumns?.call(Rombel.t),
      updateWhere: updateWhere?.call(Rombel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Rombel] and returns the resulting row.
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
  /// The returned [Rombel] will have its `id` field set.
  Future<Rombel?> upsertRow(
    _is.DatabaseSession session,
    Rombel row, {
    required _is.ColumnSelections<RombelTable> conflictColumns,
    _is.ColumnSelections<RombelTable>? updateColumns,
    _is.WhereExpressionBuilder<RombelTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Rombel>(
      row,
      conflictColumns: conflictColumns(Rombel.t),
      updateColumns: updateColumns?.call(Rombel.t),
      updateWhere: updateWhere?.call(Rombel.t),
      transaction: transaction,
    );
  }

  /// Updates all [Rombel]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rombel>> update(
    _is.DatabaseSession session,
    List<Rombel> rows, {
    _is.ColumnSelections<RombelTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Rombel>(
      rows,
      columns: columns?.call(Rombel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Rombel]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Rombel> updateRow(
    _is.DatabaseSession session,
    Rombel row, {
    _is.ColumnSelections<RombelTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Rombel>(
      row,
      columns: columns?.call(Rombel.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Rombel] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Rombel?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<RombelUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Rombel>(
      id,
      columnValues: columnValues(Rombel.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Rombel]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Rombel>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<RombelUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<RombelTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Rombel>(
      columnValues: columnValues(Rombel.t.updateTable),
      where: where(Rombel.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Rombel]s in the list and returns the deleted rows.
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
  Future<List<Rombel>> delete(
    _is.DatabaseSession session,
    List<Rombel> rows, {
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Rombel>(
      rows,
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Rombel].
  Future<Rombel> deleteRow(
    _is.DatabaseSession session,
    Rombel row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Rombel>(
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
  Future<List<Rombel>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RombelTable> where,
    _is.OrderByBuilder<RombelTable>? orderBy,
    _is.OrderByListBuilder<RombelTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Rombel>(
      where: where(Rombel.t),
      orderBy: orderBy?.call(Rombel.t),
      orderByList: orderByList?.call(Rombel.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<RombelTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Rombel>(
      where: where?.call(Rombel.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Rombel] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<RombelTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Rombel>(
      where: where(Rombel.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
