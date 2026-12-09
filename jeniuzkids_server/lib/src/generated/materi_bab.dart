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

abstract class MateriBab
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  MateriBab._({
    this.id,
    required this.idLevel,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    this.teksBacaan,
    double? ambangLulusBab,
    required this.ukuranPaketKb,
  }) : ambangLulusBab = ambangLulusBab ?? 80.0;

  factory MateriBab({
    _is.UuidValue? id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
    double? ambangLulusBab,
    required int ukuranPaketKb,
  }) = _MateriBabImpl;

  factory MateriBab.fromJson(Map<String, dynamic> jsonSerialization) {
    return MateriBab(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      teksBacaan: jsonSerialization['teksBacaan'] as String?,
      ambangLulusBab: (jsonSerialization['ambangLulusBab'] as num?)?.toDouble(),
      ukuranPaketKb: jsonSerialization['ukuranPaketKb'] as int,
    );
  }

  static final t = MateriBabTable();

  static const db = MateriBabRepository._();

  @override
  _is.UuidValue? id;

  String idLevel;

  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  String? teksBacaan;

  double ambangLulusBab;

  int ukuranPaketKb;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [MateriBab]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MateriBab copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    String? teksBacaan,
    double? ambangLulusBab,
    int? ukuranPaketKb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MateriBab',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'ambangLulusBab': ambangLulusBab,
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MateriBab',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'ambangLulusBab': ambangLulusBab,
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  static MateriBabInclude include() {
    return MateriBabInclude._();
  }

  static MateriBabIncludeList includeList({
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    MateriBabInclude? include,
  }) {
    return MateriBabIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MateriBabImpl extends MateriBab {
  _MateriBabImpl({
    _is.UuidValue? id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
    double? ambangLulusBab,
    required int ukuranPaketKb,
  }) : super._(
         id: id,
         idLevel: idLevel,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         teksBacaan: teksBacaan,
         ambangLulusBab: ambangLulusBab,
         ukuranPaketKb: ukuranPaketKb,
       );

  /// Returns a shallow copy of this [MateriBab]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MateriBab copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    Object? teksBacaan = _Undefined,
    double? ambangLulusBab,
    int? ukuranPaketKb,
  }) {
    return MateriBab(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idLevel: idLevel ?? this.idLevel,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      teksBacaan: teksBacaan is String? ? teksBacaan : this.teksBacaan,
      ambangLulusBab: ambangLulusBab ?? this.ambangLulusBab,
      ukuranPaketKb: ukuranPaketKb ?? this.ukuranPaketKb,
    );
  }
}

class MateriBabUpdateTable extends _is.UpdateTable<MateriBabTable> {
  MateriBabUpdateTable(super.table);

  _is.ColumnValue<String, String> idLevel(String value) => _is.ColumnValue(
    table.idLevel,
    value,
  );

  _is.ColumnValue<String, String> kategoriKompetensi(String value) =>
      _is.ColumnValue(
        table.kategoriKompetensi,
        value,
      );

  _is.ColumnValue<int, int> nomorUrutBab(int value) => _is.ColumnValue(
    table.nomorUrutBab,
    value,
  );

  _is.ColumnValue<String, String> judulBab(String value) => _is.ColumnValue(
    table.judulBab,
    value,
  );

  _is.ColumnValue<String, String> teksBacaan(String? value) => _is.ColumnValue(
    table.teksBacaan,
    value,
  );

  _is.ColumnValue<double, double> ambangLulusBab(double value) =>
      _is.ColumnValue(
        table.ambangLulusBab,
        value,
      );

  _is.ColumnValue<int, int> ukuranPaketKb(int value) => _is.ColumnValue(
    table.ukuranPaketKb,
    value,
  );
}

class MateriBabTable extends _is.Table<_is.UuidValue?> {
  MateriBabTable({super.tableRelation}) : super(tableName: 'materi_bab') {
    updateTable = MateriBabUpdateTable(this);
    idLevel = _is.ColumnString(
      'id_level',
      this,
      fieldName: 'idLevel',
    );
    kategoriKompetensi = _is.ColumnString(
      'kategori_kompetensi',
      this,
      fieldName: 'kategoriKompetensi',
    );
    nomorUrutBab = _is.ColumnInt(
      'nomor_urut_bab',
      this,
      fieldName: 'nomorUrutBab',
    );
    judulBab = _is.ColumnString(
      'judul_bab',
      this,
      fieldName: 'judulBab',
    );
    teksBacaan = _is.ColumnString(
      'teks_bacaan',
      this,
      fieldName: 'teksBacaan',
    );
    ambangLulusBab = _is.ColumnDouble(
      'ambang_lulus_bab',
      this,
      hasDefault: true,
      fieldName: 'ambangLulusBab',
    );
    ukuranPaketKb = _is.ColumnInt(
      'ukuran_paket_kb',
      this,
      fieldName: 'ukuranPaketKb',
    );
  }

  late final MateriBabUpdateTable updateTable;

  late final _is.ColumnString idLevel;

  late final _is.ColumnString kategoriKompetensi;

  late final _is.ColumnInt nomorUrutBab;

  late final _is.ColumnString judulBab;

  late final _is.ColumnString teksBacaan;

  late final _is.ColumnDouble ambangLulusBab;

  late final _is.ColumnInt ukuranPaketKb;

  @override
  List<_is.Column> get columns => [
    id,
    idLevel,
    kategoriKompetensi,
    nomorUrutBab,
    judulBab,
    teksBacaan,
    ambangLulusBab,
    ukuranPaketKb,
  ];
}

class MateriBabInclude extends _is.IncludeObject {
  MateriBabInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => MateriBab.t;
}

class MateriBabIncludeList extends _is.IncludeList {
  MateriBabIncludeList._({
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MateriBab.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => MateriBab.t;
}

class MateriBabRepository {
  const MateriBabRepository._();

  /// Returns a list of [MateriBab]s matching the given query parameters.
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
  Future<List<MateriBab>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MateriBab>(
      where: where?.call(MateriBab.t),
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MateriBab]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MateriBab.t`.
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
  _ida.Stream<List<MateriBab>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MateriBab>(
      where: where?.call(MateriBab.t),
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MateriBab] matching the given query parameters.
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
  Future<MateriBab?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    int? offset,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MateriBab>(
      where: where?.call(MateriBab.t),
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MateriBab] by its [id] or null if no such row exists.
  Future<MateriBab?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MateriBab>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MateriBab]s in the list and returns the inserted rows.
  ///
  /// The returned [MateriBab]s will have their `id` fields set.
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
  Future<List<MateriBab>> insert(
    _is.DatabaseSession session,
    List<MateriBab> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MateriBab>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MateriBab] and returns the inserted row.
  ///
  /// The returned [MateriBab] will have its `id` field set.
  Future<MateriBab> insertRow(
    _is.DatabaseSession session,
    MateriBab row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MateriBab>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MateriBab]s in the list and returns the resulting rows.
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
  /// The returned [MateriBab]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MateriBab>> upsert(
    _is.DatabaseSession session,
    List<MateriBab> rows, {
    required _is.ColumnSelections<MateriBabTable> conflictColumns,
    _is.ColumnSelections<MateriBabTable>? updateColumns,
    _is.WhereExpressionBuilder<MateriBabTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MateriBab>(
      rows,
      conflictColumns: conflictColumns(MateriBab.t),
      updateColumns: updateColumns?.call(MateriBab.t),
      updateWhere: updateWhere?.call(MateriBab.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MateriBab] and returns the resulting row.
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
  /// The returned [MateriBab] will have its `id` field set.
  Future<MateriBab?> upsertRow(
    _is.DatabaseSession session,
    MateriBab row, {
    required _is.ColumnSelections<MateriBabTable> conflictColumns,
    _is.ColumnSelections<MateriBabTable>? updateColumns,
    _is.WhereExpressionBuilder<MateriBabTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MateriBab>(
      row,
      conflictColumns: conflictColumns(MateriBab.t),
      updateColumns: updateColumns?.call(MateriBab.t),
      updateWhere: updateWhere?.call(MateriBab.t),
      transaction: transaction,
    );
  }

  /// Updates all [MateriBab]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MateriBab>> update(
    _is.DatabaseSession session,
    List<MateriBab> rows, {
    _is.ColumnSelections<MateriBabTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MateriBab>(
      rows,
      columns: columns?.call(MateriBab.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MateriBab]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MateriBab> updateRow(
    _is.DatabaseSession session,
    MateriBab row, {
    _is.ColumnSelections<MateriBabTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MateriBab>(
      row,
      columns: columns?.call(MateriBab.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MateriBab] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MateriBab?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<MateriBabUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MateriBab>(
      id,
      columnValues: columnValues(MateriBab.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MateriBab]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MateriBab>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MateriBabUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MateriBabTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MateriBab>(
      columnValues: columnValues(MateriBab.t.updateTable),
      where: where(MateriBab.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MateriBab]s in the list and returns the deleted rows.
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
  Future<List<MateriBab>> delete(
    _is.DatabaseSession session,
    List<MateriBab> rows, {
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MateriBab>(
      rows,
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MateriBab].
  Future<MateriBab> deleteRow(
    _is.DatabaseSession session,
    MateriBab row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MateriBab>(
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
  Future<List<MateriBab>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MateriBabTable> where,
    _is.OrderByBuilder<MateriBabTable>? orderBy,
    _is.OrderByListBuilder<MateriBabTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MateriBab>(
      where: where(MateriBab.t),
      orderBy: orderBy?.call(MateriBab.t),
      orderByList: orderByList?.call(MateriBab.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MateriBabTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MateriBab>(
      where: where?.call(MateriBab.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MateriBab] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MateriBabTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MateriBab>(
      where: where(MateriBab.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
