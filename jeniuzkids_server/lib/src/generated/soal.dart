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

abstract class Soal
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Soal._({
    this.id,
    this.idBab,
    required this.peruntukanSoal,
    required this.jenisKompetensiSoal,
    required this.pertanyaanTeks,
    this.teksAudioPrompt,
    this.urlAudioPrompt,
    this.urlIlustrasi,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunciJawaban,
  });

  factory Soal({
    _is.UuidValue? id,
    _is.UuidValue? idBab,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) = _SoalImpl;

  factory Soal.fromJson(Map<String, dynamic> jsonSerialization) {
    return Soal(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idBab: jsonSerialization['idBab'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      peruntukanSoal: jsonSerialization['peruntukanSoal'] as String,
      jenisKompetensiSoal: jsonSerialization['jenisKompetensiSoal'] as String,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      teksAudioPrompt: jsonSerialization['teksAudioPrompt'] as String?,
      urlAudioPrompt: jsonSerialization['urlAudioPrompt'] as String?,
      urlIlustrasi: jsonSerialization['urlIlustrasi'] as String?,
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
      kunciJawaban: jsonSerialization['kunciJawaban'] as String,
    );
  }

  static final t = SoalTable();

  static const db = SoalRepository._();

  @override
  _is.UuidValue? id;

  _is.UuidValue? idBab;

  String peruntukanSoal;

  String jenisKompetensiSoal;

  String pertanyaanTeks;

  String? teksAudioPrompt;

  String? urlAudioPrompt;

  String? urlIlustrasi;

  String opsiA;

  String opsiB;

  String opsiC;

  String kunciJawaban;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Soal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Soal copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idBab = const _is.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Soal',
      if (id != null) 'id': id?.toJson(),
      if (idBab != null) 'idBab': idBab?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Soal',
      if (id != null) 'id': id?.toJson(),
      if (idBab != null) 'idBab': idBab?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  static SoalInclude include() {
    return SoalInclude._();
  }

  static SoalIncludeList includeList({
    _is.WhereExpressionBuilder<SoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    SoalInclude? include,
  }) {
    return SoalIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SoalImpl extends Soal {
  _SoalImpl({
    _is.UuidValue? id,
    _is.UuidValue? idBab,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) : super._(
         id: id,
         idBab: idBab,
         peruntukanSoal: peruntukanSoal,
         jenisKompetensiSoal: jenisKompetensiSoal,
         pertanyaanTeks: pertanyaanTeks,
         teksAudioPrompt: teksAudioPrompt,
         urlAudioPrompt: urlAudioPrompt,
         urlIlustrasi: urlIlustrasi,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
         kunciJawaban: kunciJawaban,
       );

  /// Returns a shallow copy of this [Soal]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Soal copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? idBab = const _is.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    Object? teksAudioPrompt = _Undefined,
    Object? urlAudioPrompt = _Undefined,
    Object? urlIlustrasi = _Undefined,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  }) {
    return Soal(
      id: id is _is.UndefinedSentinel ? this.id : id,
      idBab: idBab is _is.UndefinedSentinel ? this.idBab : idBab,
      peruntukanSoal: peruntukanSoal ?? this.peruntukanSoal,
      jenisKompetensiSoal: jenisKompetensiSoal ?? this.jenisKompetensiSoal,
      pertanyaanTeks: pertanyaanTeks ?? this.pertanyaanTeks,
      teksAudioPrompt: teksAudioPrompt is String?
          ? teksAudioPrompt
          : this.teksAudioPrompt,
      urlAudioPrompt: urlAudioPrompt is String?
          ? urlAudioPrompt
          : this.urlAudioPrompt,
      urlIlustrasi: urlIlustrasi is String? ? urlIlustrasi : this.urlIlustrasi,
      opsiA: opsiA ?? this.opsiA,
      opsiB: opsiB ?? this.opsiB,
      opsiC: opsiC ?? this.opsiC,
      kunciJawaban: kunciJawaban ?? this.kunciJawaban,
    );
  }
}

class SoalUpdateTable extends _is.UpdateTable<SoalTable> {
  SoalUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idBab(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.idBab,
        value,
      );

  _is.ColumnValue<String, String> peruntukanSoal(String value) =>
      _is.ColumnValue(
        table.peruntukanSoal,
        value,
      );

  _is.ColumnValue<String, String> jenisKompetensiSoal(String value) =>
      _is.ColumnValue(
        table.jenisKompetensiSoal,
        value,
      );

  _is.ColumnValue<String, String> pertanyaanTeks(String value) =>
      _is.ColumnValue(
        table.pertanyaanTeks,
        value,
      );

  _is.ColumnValue<String, String> teksAudioPrompt(String? value) =>
      _is.ColumnValue(
        table.teksAudioPrompt,
        value,
      );

  _is.ColumnValue<String, String> urlAudioPrompt(String? value) =>
      _is.ColumnValue(
        table.urlAudioPrompt,
        value,
      );

  _is.ColumnValue<String, String> urlIlustrasi(String? value) =>
      _is.ColumnValue(
        table.urlIlustrasi,
        value,
      );

  _is.ColumnValue<String, String> opsiA(String value) => _is.ColumnValue(
    table.opsiA,
    value,
  );

  _is.ColumnValue<String, String> opsiB(String value) => _is.ColumnValue(
    table.opsiB,
    value,
  );

  _is.ColumnValue<String, String> opsiC(String value) => _is.ColumnValue(
    table.opsiC,
    value,
  );

  _is.ColumnValue<String, String> kunciJawaban(String value) => _is.ColumnValue(
    table.kunciJawaban,
    value,
  );
}

class SoalTable extends _is.Table<_is.UuidValue?> {
  SoalTable({super.tableRelation}) : super(tableName: 'soal') {
    updateTable = SoalUpdateTable(this);
    idBab = _is.ColumnUuid(
      'id_bab',
      this,
      fieldName: 'idBab',
    );
    peruntukanSoal = _is.ColumnString(
      'peruntukan_soal',
      this,
      fieldName: 'peruntukanSoal',
    );
    jenisKompetensiSoal = _is.ColumnString(
      'jenis_kompetensi_soal',
      this,
      fieldName: 'jenisKompetensiSoal',
    );
    pertanyaanTeks = _is.ColumnString(
      'pertanyaan_teks',
      this,
      fieldName: 'pertanyaanTeks',
    );
    teksAudioPrompt = _is.ColumnString(
      'teks_audio_prompt',
      this,
      fieldName: 'teksAudioPrompt',
    );
    urlAudioPrompt = _is.ColumnString(
      'url_audio_prompt',
      this,
      fieldName: 'urlAudioPrompt',
    );
    urlIlustrasi = _is.ColumnString(
      'url_ilustrasi',
      this,
      fieldName: 'urlIlustrasi',
    );
    opsiA = _is.ColumnString(
      'opsi_a',
      this,
      fieldName: 'opsiA',
    );
    opsiB = _is.ColumnString(
      'opsi_b',
      this,
      fieldName: 'opsiB',
    );
    opsiC = _is.ColumnString(
      'opsi_c',
      this,
      fieldName: 'opsiC',
    );
    kunciJawaban = _is.ColumnString(
      'kunci_jawaban',
      this,
      fieldName: 'kunciJawaban',
    );
  }

  late final SoalUpdateTable updateTable;

  late final _is.ColumnUuid idBab;

  late final _is.ColumnString peruntukanSoal;

  late final _is.ColumnString jenisKompetensiSoal;

  late final _is.ColumnString pertanyaanTeks;

  late final _is.ColumnString teksAudioPrompt;

  late final _is.ColumnString urlAudioPrompt;

  late final _is.ColumnString urlIlustrasi;

  late final _is.ColumnString opsiA;

  late final _is.ColumnString opsiB;

  late final _is.ColumnString opsiC;

  late final _is.ColumnString kunciJawaban;

  @override
  List<_is.Column> get columns => [
    id,
    idBab,
    peruntukanSoal,
    jenisKompetensiSoal,
    pertanyaanTeks,
    teksAudioPrompt,
    urlAudioPrompt,
    urlIlustrasi,
    opsiA,
    opsiB,
    opsiC,
    kunciJawaban,
  ];
}

class SoalInclude extends _is.IncludeObject {
  SoalInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Soal.t;
}

class SoalIncludeList extends _is.IncludeList {
  SoalIncludeList._({
    _is.WhereExpressionBuilder<SoalTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Soal.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Soal.t;
}

class SoalRepository {
  const SoalRepository._();

  /// Returns a list of [Soal]s matching the given query parameters.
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
  Future<List<Soal>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Soal>(
      where: where?.call(Soal.t),
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Soal]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Soal.t`.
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
  _ida.Stream<List<Soal>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SoalTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Soal>(
      where: where?.call(Soal.t),
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Soal] matching the given query parameters.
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
  Future<Soal?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SoalTable>? where,
    int? offset,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Soal>(
      where: where?.call(Soal.t),
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Soal] by its [id] or null if no such row exists.
  Future<Soal?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Soal>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Soal]s in the list and returns the inserted rows.
  ///
  /// The returned [Soal]s will have their `id` fields set.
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
  Future<List<Soal>> insert(
    _is.DatabaseSession session,
    List<Soal> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Soal>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Soal] and returns the inserted row.
  ///
  /// The returned [Soal] will have its `id` field set.
  Future<Soal> insertRow(
    _is.DatabaseSession session,
    Soal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Soal>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Soal]s in the list and returns the resulting rows.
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
  /// The returned [Soal]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Soal>> upsert(
    _is.DatabaseSession session,
    List<Soal> rows, {
    required _is.ColumnSelections<SoalTable> conflictColumns,
    _is.ColumnSelections<SoalTable>? updateColumns,
    _is.WhereExpressionBuilder<SoalTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Soal>(
      rows,
      conflictColumns: conflictColumns(Soal.t),
      updateColumns: updateColumns?.call(Soal.t),
      updateWhere: updateWhere?.call(Soal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Soal] and returns the resulting row.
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
  /// The returned [Soal] will have its `id` field set.
  Future<Soal?> upsertRow(
    _is.DatabaseSession session,
    Soal row, {
    required _is.ColumnSelections<SoalTable> conflictColumns,
    _is.ColumnSelections<SoalTable>? updateColumns,
    _is.WhereExpressionBuilder<SoalTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Soal>(
      row,
      conflictColumns: conflictColumns(Soal.t),
      updateColumns: updateColumns?.call(Soal.t),
      updateWhere: updateWhere?.call(Soal.t),
      transaction: transaction,
    );
  }

  /// Updates all [Soal]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Soal>> update(
    _is.DatabaseSession session,
    List<Soal> rows, {
    _is.ColumnSelections<SoalTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Soal>(
      rows,
      columns: columns?.call(Soal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Soal]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Soal> updateRow(
    _is.DatabaseSession session,
    Soal row, {
    _is.ColumnSelections<SoalTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Soal>(
      row,
      columns: columns?.call(Soal.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Soal] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Soal?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<SoalUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Soal>(
      id,
      columnValues: columnValues(Soal.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Soal]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Soal>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SoalUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SoalTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Soal>(
      columnValues: columnValues(Soal.t.updateTable),
      where: where(Soal.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Soal]s in the list and returns the deleted rows.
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
  Future<List<Soal>> delete(
    _is.DatabaseSession session,
    List<Soal> rows, {
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Soal>(
      rows,
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Soal].
  Future<Soal> deleteRow(
    _is.DatabaseSession session,
    Soal row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Soal>(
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
  Future<List<Soal>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SoalTable> where,
    _is.OrderByBuilder<SoalTable>? orderBy,
    _is.OrderByListBuilder<SoalTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Soal>(
      where: where(Soal.t),
      orderBy: orderBy?.call(Soal.t),
      orderByList: orderByList?.call(Soal.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SoalTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Soal>(
      where: where?.call(Soal.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Soal] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SoalTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Soal>(
      where: where(Soal.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
