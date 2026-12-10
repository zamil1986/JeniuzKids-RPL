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

abstract class StatusBabSiswa
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  StatusBabSiswa._({
    this.id,
    required this.idSiswa,
    required this.idBab,
    this.skorBab,
    this.skorAsesmenTerakhir,
    bool? isTuntas,
    this.sumberTuntas,
    bool? wajibUlangRemedial,
    this.waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) : isTuntas = isTuntas ?? false,
       wajibUlangRemedial = wajibUlangRemedial ?? false,
       diperbaruiPada = diperbaruiPada ?? DateTime.now();

  factory StatusBabSiswa({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) = _StatusBabSiswaImpl;

  factory StatusBabSiswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return StatusBabSiswa(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idBab: _is.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      skorBab: (jsonSerialization['skorBab'] as num?)?.toDouble(),
      skorAsesmenTerakhir: (jsonSerialization['skorAsesmenTerakhir'] as num?)
          ?.toDouble(),
      isTuntas: jsonSerialization['isTuntas'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      sumberTuntas: jsonSerialization['sumberTuntas'] as String?,
      wajibUlangRemedial: jsonSerialization['wajibUlangRemedial'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['wajibUlangRemedial'],
            ),
      waktuRemedialDitetapkan:
          jsonSerialization['waktuRemedialDitetapkan'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuRemedialDitetapkan'],
            ),
      diperbaruiPada: jsonSerialization['diperbaruiPada'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['diperbaruiPada'],
            ),
    );
  }

  static final t = StatusBabSiswaTable();

  static const db = StatusBabSiswaRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue idSiswa;

  _is.UuidValue idBab;

  double? skorBab;

  double? skorAsesmenTerakhir;

  bool isTuntas;

  String? sumberTuntas;

  bool wajibUlangRemedial;

  DateTime? waktuRemedialDitetapkan;

  DateTime diperbaruiPada;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [StatusBabSiswa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StatusBabSiswa copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    _is.UuidValue? idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _is.$UndefinedDateTime(),
    DateTime? diperbaruiPada,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StatusBabSiswa',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
      'diperbaruiPada': diperbaruiPada.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StatusBabSiswa',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
      'diperbaruiPada': diperbaruiPada.toJson(),
    };
  }

  static StatusBabSiswaInclude include() {
    return StatusBabSiswaInclude._();
  }

  static StatusBabSiswaIncludeList includeList({
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    StatusBabSiswaInclude? include,
  }) {
    return StatusBabSiswaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StatusBabSiswaImpl extends StatusBabSiswa {
  _StatusBabSiswaImpl({
    _is.UuidValue? id,
    required _is.UuidValue idSiswa,
    required _is.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         idBab: idBab,
         skorBab: skorBab,
         skorAsesmenTerakhir: skorAsesmenTerakhir,
         isTuntas: isTuntas,
         sumberTuntas: sumberTuntas,
         wajibUlangRemedial: wajibUlangRemedial,
         waktuRemedialDitetapkan: waktuRemedialDitetapkan,
         diperbaruiPada: diperbaruiPada,
       );

  /// Returns a shallow copy of this [StatusBabSiswa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StatusBabSiswa copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idSiswa,
    _is.UuidValue? idBab,
    Object? skorBab = _Undefined,
    Object? skorAsesmenTerakhir = _Undefined,
    bool? isTuntas,
    Object? sumberTuntas = _Undefined,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _is.$UndefinedDateTime(),
    DateTime? diperbaruiPada,
  }) {
    return StatusBabSiswa(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      skorBab: skorBab is double? ? skorBab : this.skorBab,
      skorAsesmenTerakhir: skorAsesmenTerakhir is double?
          ? skorAsesmenTerakhir
          : this.skorAsesmenTerakhir,
      isTuntas: isTuntas ?? this.isTuntas,
      sumberTuntas: sumberTuntas is String? ? sumberTuntas : this.sumberTuntas,
      wajibUlangRemedial: wajibUlangRemedial ?? this.wajibUlangRemedial,
      waktuRemedialDitetapkan: waktuRemedialDitetapkan is _is.UndefinedSentinel
          ? this.waktuRemedialDitetapkan
          : waktuRemedialDitetapkan,
      diperbaruiPada: diperbaruiPada ?? this.diperbaruiPada,
    );
  }
}

class StatusBabSiswaUpdateTable extends _is.UpdateTable<StatusBabSiswaTable> {
  StatusBabSiswaUpdateTable(super.table);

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

  _is.ColumnValue<double, double> skorBab(double? value) => _is.ColumnValue(
    table.skorBab,
    value,
  );

  _is.ColumnValue<double, double> skorAsesmenTerakhir(double? value) =>
      _is.ColumnValue(
        table.skorAsesmenTerakhir,
        value,
      );

  _is.ColumnValue<bool, bool> isTuntas(bool value) => _is.ColumnValue(
    table.isTuntas,
    value,
  );

  _is.ColumnValue<String, String> sumberTuntas(String? value) =>
      _is.ColumnValue(
        table.sumberTuntas,
        value,
      );

  _is.ColumnValue<bool, bool> wajibUlangRemedial(bool value) => _is.ColumnValue(
    table.wajibUlangRemedial,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> waktuRemedialDitetapkan(
    DateTime? value,
  ) => _is.ColumnValue(
    table.waktuRemedialDitetapkan,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> diperbaruiPada(DateTime value) =>
      _is.ColumnValue(
        table.diperbaruiPada,
        value,
      );
}

class StatusBabSiswaTable extends _is.Table<_is.UuidValue?> {
  StatusBabSiswaTable({super.tableRelation})
    : super(tableName: 'status_bab_siswa') {
    updateTable = StatusBabSiswaUpdateTable(this);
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
    skorBab = _is.ColumnDouble(
      'skor_bab',
      this,
      fieldName: 'skorBab',
    );
    skorAsesmenTerakhir = _is.ColumnDouble(
      'skor_asesmen_terakhir',
      this,
      fieldName: 'skorAsesmenTerakhir',
    );
    isTuntas = _is.ColumnBool(
      'is_tuntas',
      this,
      hasDefault: true,
      fieldName: 'isTuntas',
    );
    sumberTuntas = _is.ColumnString(
      'sumber_tuntas',
      this,
      fieldName: 'sumberTuntas',
    );
    wajibUlangRemedial = _is.ColumnBool(
      'wajib_ulang_remedial',
      this,
      hasDefault: true,
      fieldName: 'wajibUlangRemedial',
    );
    waktuRemedialDitetapkan = _is.ColumnDateTime(
      'waktu_remedial_ditetapkan',
      this,
      fieldName: 'waktuRemedialDitetapkan',
    );
    diperbaruiPada = _is.ColumnDateTime(
      'diperbarui_pada',
      this,
      hasDefault: true,
      fieldName: 'diperbaruiPada',
    );
  }

  late final StatusBabSiswaUpdateTable updateTable;

  late final _is.ColumnUuid idSiswa;

  late final _is.ColumnUuid idBab;

  late final _is.ColumnDouble skorBab;

  late final _is.ColumnDouble skorAsesmenTerakhir;

  late final _is.ColumnBool isTuntas;

  late final _is.ColumnString sumberTuntas;

  late final _is.ColumnBool wajibUlangRemedial;

  late final _is.ColumnDateTime waktuRemedialDitetapkan;

  late final _is.ColumnDateTime diperbaruiPada;

  @override
  List<_is.Column> get columns => [
    id,
    idSiswa,
    idBab,
    skorBab,
    skorAsesmenTerakhir,
    isTuntas,
    sumberTuntas,
    wajibUlangRemedial,
    waktuRemedialDitetapkan,
    diperbaruiPada,
  ];
}

class StatusBabSiswaInclude extends _is.IncludeObject {
  StatusBabSiswaInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => StatusBabSiswa.t;
}

class StatusBabSiswaIncludeList extends _is.IncludeList {
  StatusBabSiswaIncludeList._({
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StatusBabSiswa.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => StatusBabSiswa.t;
}

class StatusBabSiswaRepository {
  const StatusBabSiswaRepository._();

  /// Returns a list of [StatusBabSiswa]s matching the given query parameters.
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
  Future<List<StatusBabSiswa>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StatusBabSiswa>(
      where: where?.call(StatusBabSiswa.t),
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StatusBabSiswa]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StatusBabSiswa.t`.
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
  _ida.Stream<List<StatusBabSiswa>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StatusBabSiswa>(
      where: where?.call(StatusBabSiswa.t),
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StatusBabSiswa] matching the given query parameters.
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
  Future<StatusBabSiswa?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    int? offset,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StatusBabSiswa>(
      where: where?.call(StatusBabSiswa.t),
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StatusBabSiswa] by its [id] or null if no such row exists.
  Future<StatusBabSiswa?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StatusBabSiswa>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StatusBabSiswa]s in the list and returns the inserted rows.
  ///
  /// The returned [StatusBabSiswa]s will have their `id` fields set.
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
  Future<List<StatusBabSiswa>> insert(
    _is.DatabaseSession session,
    List<StatusBabSiswa> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StatusBabSiswa>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StatusBabSiswa] and returns the inserted row.
  ///
  /// The returned [StatusBabSiswa] will have its `id` field set.
  Future<StatusBabSiswa> insertRow(
    _is.DatabaseSession session,
    StatusBabSiswa row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StatusBabSiswa>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StatusBabSiswa]s in the list and returns the resulting rows.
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
  /// The returned [StatusBabSiswa]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusBabSiswa>> upsert(
    _is.DatabaseSession session,
    List<StatusBabSiswa> rows, {
    required _is.ColumnSelections<StatusBabSiswaTable> conflictColumns,
    _is.ColumnSelections<StatusBabSiswaTable>? updateColumns,
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StatusBabSiswa>(
      rows,
      conflictColumns: conflictColumns(StatusBabSiswa.t),
      updateColumns: updateColumns?.call(StatusBabSiswa.t),
      updateWhere: updateWhere?.call(StatusBabSiswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StatusBabSiswa] and returns the resulting row.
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
  /// The returned [StatusBabSiswa] will have its `id` field set.
  Future<StatusBabSiswa?> upsertRow(
    _is.DatabaseSession session,
    StatusBabSiswa row, {
    required _is.ColumnSelections<StatusBabSiswaTable> conflictColumns,
    _is.ColumnSelections<StatusBabSiswaTable>? updateColumns,
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StatusBabSiswa>(
      row,
      conflictColumns: conflictColumns(StatusBabSiswa.t),
      updateColumns: updateColumns?.call(StatusBabSiswa.t),
      updateWhere: updateWhere?.call(StatusBabSiswa.t),
      transaction: transaction,
    );
  }

  /// Updates all [StatusBabSiswa]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusBabSiswa>> update(
    _is.DatabaseSession session,
    List<StatusBabSiswa> rows, {
    _is.ColumnSelections<StatusBabSiswaTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StatusBabSiswa>(
      rows,
      columns: columns?.call(StatusBabSiswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StatusBabSiswa]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StatusBabSiswa> updateRow(
    _is.DatabaseSession session,
    StatusBabSiswa row, {
    _is.ColumnSelections<StatusBabSiswaTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StatusBabSiswa>(
      row,
      columns: columns?.call(StatusBabSiswa.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StatusBabSiswa] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StatusBabSiswa?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<StatusBabSiswaUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StatusBabSiswa>(
      id,
      columnValues: columnValues(StatusBabSiswa.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StatusBabSiswa]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StatusBabSiswa>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StatusBabSiswaUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StatusBabSiswaTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StatusBabSiswa>(
      columnValues: columnValues(StatusBabSiswa.t.updateTable),
      where: where(StatusBabSiswa.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StatusBabSiswa]s in the list and returns the deleted rows.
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
  Future<List<StatusBabSiswa>> delete(
    _is.DatabaseSession session,
    List<StatusBabSiswa> rows, {
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StatusBabSiswa>(
      rows,
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StatusBabSiswa].
  Future<StatusBabSiswa> deleteRow(
    _is.DatabaseSession session,
    StatusBabSiswa row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StatusBabSiswa>(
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
  Future<List<StatusBabSiswa>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StatusBabSiswaTable> where,
    _is.OrderByBuilder<StatusBabSiswaTable>? orderBy,
    _is.OrderByListBuilder<StatusBabSiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StatusBabSiswa>(
      where: where(StatusBabSiswa.t),
      orderBy: orderBy?.call(StatusBabSiswa.t),
      orderByList: orderByList?.call(StatusBabSiswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StatusBabSiswaTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StatusBabSiswa>(
      where: where?.call(StatusBabSiswa.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StatusBabSiswa] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StatusBabSiswaTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StatusBabSiswa>(
      where: where(StatusBabSiswa.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
