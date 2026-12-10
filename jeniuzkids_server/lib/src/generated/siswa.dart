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

abstract class Siswa
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
  Siswa._({
    this.id,
    required this.nisnLokal,
    required this.namaLengkap,
    required this.namaPanggilan,
    this.tanggalLahir,
    this.pinHash,
    this.pinSalt,
    required this.idRombel,
    this.idWali,
    this.idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    this.dianonimkanPada,
  }) : statusBelajar = statusBelajar ?? 'BELUM_ASESMEN_AWAL',
       persentaseProgres = persentaseProgres ?? 0.0,
       jumlahGagalAsesmenBeruntun = jumlahGagalAsesmenBeruntun ?? 0,
       perluPendampinganKhusus = perluPendampinganKhusus ?? false,
       statusKeanggotaan = statusKeanggotaan ?? 'AKTIF';

  factory Siswa({
    _is.UuidValue? id,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    DateTime? tanggalLahir,
    String? pinHash,
    String? pinSalt,
    required _is.UuidValue idRombel,
    _is.UuidValue? idWali,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada,
  }) = _SiswaImpl;

  factory Siswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return Siswa(
      id: jsonSerialization['id'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      nisnLokal: jsonSerialization['nisnLokal'] as String,
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      tanggalLahir: jsonSerialization['tanggalLahir'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['tanggalLahir'],
            ),
      pinHash: jsonSerialization['pinHash'] as String?,
      pinSalt: jsonSerialization['pinSalt'] as String?,
      idRombel: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      idWali: jsonSerialization['idWali'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['idWali']),
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String?,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num?)
          ?.toDouble(),
      jumlahGagalAsesmenBeruntun:
          jsonSerialization['jumlahGagalAsesmenBeruntun'] as int?,
      perluPendampinganKhusus:
          jsonSerialization['perluPendampinganKhusus'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['perluPendampinganKhusus'],
            ),
      statusKeanggotaan: jsonSerialization['statusKeanggotaan'] as String?,
      dianonimkanPada: jsonSerialization['dianonimkanPada'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['dianonimkanPada'],
            ),
    );
  }

  static final t = SiswaTable();

  static const db = SiswaRepository._();

  @override
  _is.UuidValue? id;

  String nisnLokal;

  String namaLengkap;

  String namaPanggilan;

  DateTime? tanggalLahir;

  String? pinHash;

  String? pinSalt;

  _is.UuidValue idRombel;

  _is.UuidValue? idWali;

  String? idLevelAktif;

  String statusBelajar;

  double persentaseProgres;

  int jumlahGagalAsesmenBeruntun;

  bool perluPendampinganKhusus;

  String statusKeanggotaan;

  DateTime? dianonimkanPada;

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [Siswa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Siswa copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    DateTime? tanggalLahir = const _is.$UndefinedDateTime(),
    String? pinHash,
    String? pinSalt,
    _is.UuidValue? idRombel,
    _is.UuidValue? idWali = const _is.$UndefinedUuidValue(),
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Siswa',
      if (id != null) 'id': id?.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (tanggalLahir != null) 'tanggalLahir': tanggalLahir?.toJson(),
      if (pinHash != null) 'pinHash': pinHash,
      if (pinSalt != null) 'pinSalt': pinSalt,
      'idRombel': idRombel.toJson(),
      if (idWali != null) 'idWali': idWali?.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'jumlahGagalAsesmenBeruntun': jumlahGagalAsesmenBeruntun,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      if (dianonimkanPada != null) 'dianonimkanPada': dianonimkanPada?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Siswa',
      if (id != null) 'id': id?.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (tanggalLahir != null) 'tanggalLahir': tanggalLahir?.toJson(),
      if (pinHash != null) 'pinHash': pinHash,
      if (pinSalt != null) 'pinSalt': pinSalt,
      'idRombel': idRombel.toJson(),
      if (idWali != null) 'idWali': idWali?.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'jumlahGagalAsesmenBeruntun': jumlahGagalAsesmenBeruntun,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      if (dianonimkanPada != null) 'dianonimkanPada': dianonimkanPada?.toJson(),
    };
  }

  static SiswaInclude include() {
    return SiswaInclude._();
  }

  static SiswaIncludeList includeList({
    _is.WhereExpressionBuilder<SiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    SiswaInclude? include,
  }) {
    return SiswaIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiswaImpl extends Siswa {
  _SiswaImpl({
    _is.UuidValue? id,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    DateTime? tanggalLahir,
    String? pinHash,
    String? pinSalt,
    required _is.UuidValue idRombel,
    _is.UuidValue? idWali,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada,
  }) : super._(
         id: id,
         nisnLokal: nisnLokal,
         namaLengkap: namaLengkap,
         namaPanggilan: namaPanggilan,
         tanggalLahir: tanggalLahir,
         pinHash: pinHash,
         pinSalt: pinSalt,
         idRombel: idRombel,
         idWali: idWali,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         jumlahGagalAsesmenBeruntun: jumlahGagalAsesmenBeruntun,
         perluPendampinganKhusus: perluPendampinganKhusus,
         statusKeanggotaan: statusKeanggotaan,
         dianonimkanPada: dianonimkanPada,
       );

  /// Returns a shallow copy of this [Siswa]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Siswa copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    DateTime? tanggalLahir = const _is.$UndefinedDateTime(),
    Object? pinHash = _Undefined,
    Object? pinSalt = _Undefined,
    _is.UuidValue? idRombel,
    _is.UuidValue? idWali = const _is.$UndefinedUuidValue(),
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada = const _is.$UndefinedDateTime(),
  }) {
    return Siswa(
      id: id is _is.UndefinedSentinel ? this.id : id,
      nisnLokal: nisnLokal ?? this.nisnLokal,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      tanggalLahir: tanggalLahir is _is.UndefinedSentinel
          ? this.tanggalLahir
          : tanggalLahir,
      pinHash: pinHash is String? ? pinHash : this.pinHash,
      pinSalt: pinSalt is String? ? pinSalt : this.pinSalt,
      idRombel: idRombel ?? this.idRombel,
      idWali: idWali is _is.UndefinedSentinel ? this.idWali : idWali,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      jumlahGagalAsesmenBeruntun:
          jumlahGagalAsesmenBeruntun ?? this.jumlahGagalAsesmenBeruntun,
      perluPendampinganKhusus:
          perluPendampinganKhusus ?? this.perluPendampinganKhusus,
      statusKeanggotaan: statusKeanggotaan ?? this.statusKeanggotaan,
      dianonimkanPada: dianonimkanPada is _is.UndefinedSentinel
          ? this.dianonimkanPada
          : dianonimkanPada,
    );
  }
}

class SiswaUpdateTable extends _is.UpdateTable<SiswaTable> {
  SiswaUpdateTable(super.table);

  _is.ColumnValue<String, String> nisnLokal(String value) => _is.ColumnValue(
    table.nisnLokal,
    value,
  );

  _is.ColumnValue<String, String> namaLengkap(String value) => _is.ColumnValue(
    table.namaLengkap,
    value,
  );

  _is.ColumnValue<String, String> namaPanggilan(String value) =>
      _is.ColumnValue(
        table.namaPanggilan,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> tanggalLahir(DateTime? value) =>
      _is.ColumnValue(
        table.tanggalLahir,
        value,
      );

  _is.ColumnValue<String, String> pinHash(String? value) => _is.ColumnValue(
    table.pinHash,
    value,
  );

  _is.ColumnValue<String, String> pinSalt(String? value) => _is.ColumnValue(
    table.pinSalt,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idRombel(_is.UuidValue value) =>
      _is.ColumnValue(
        table.idRombel,
        value,
      );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> idWali(_is.UuidValue? value) =>
      _is.ColumnValue(
        table.idWali,
        value,
      );

  _is.ColumnValue<String, String> idLevelAktif(String? value) =>
      _is.ColumnValue(
        table.idLevelAktif,
        value,
      );

  _is.ColumnValue<String, String> statusBelajar(String value) =>
      _is.ColumnValue(
        table.statusBelajar,
        value,
      );

  _is.ColumnValue<double, double> persentaseProgres(double value) =>
      _is.ColumnValue(
        table.persentaseProgres,
        value,
      );

  _is.ColumnValue<int, int> jumlahGagalAsesmenBeruntun(int value) =>
      _is.ColumnValue(
        table.jumlahGagalAsesmenBeruntun,
        value,
      );

  _is.ColumnValue<bool, bool> perluPendampinganKhusus(bool value) =>
      _is.ColumnValue(
        table.perluPendampinganKhusus,
        value,
      );

  _is.ColumnValue<String, String> statusKeanggotaan(String value) =>
      _is.ColumnValue(
        table.statusKeanggotaan,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> dianonimkanPada(DateTime? value) =>
      _is.ColumnValue(
        table.dianonimkanPada,
        value,
      );
}

class SiswaTable extends _is.Table<_is.UuidValue?> {
  SiswaTable({super.tableRelation}) : super(tableName: 'siswa') {
    updateTable = SiswaUpdateTable(this);
    nisnLokal = _is.ColumnString(
      'nisn_lokal',
      this,
      fieldName: 'nisnLokal',
    );
    namaLengkap = _is.ColumnString(
      'nama_lengkap',
      this,
      fieldName: 'namaLengkap',
    );
    namaPanggilan = _is.ColumnString(
      'nama_panggilan',
      this,
      fieldName: 'namaPanggilan',
    );
    tanggalLahir = _is.ColumnDateTime(
      'tanggal_lahir',
      this,
      fieldName: 'tanggalLahir',
    );
    pinHash = _is.ColumnString(
      'pin_hash',
      this,
      fieldName: 'pinHash',
    );
    pinSalt = _is.ColumnString(
      'pin_salt',
      this,
      fieldName: 'pinSalt',
    );
    idRombel = _is.ColumnUuid(
      'id_rombel',
      this,
      fieldName: 'idRombel',
    );
    idWali = _is.ColumnUuid(
      'id_wali',
      this,
      fieldName: 'idWali',
    );
    idLevelAktif = _is.ColumnString(
      'id_level_aktif',
      this,
      fieldName: 'idLevelAktif',
    );
    statusBelajar = _is.ColumnString(
      'status_belajar',
      this,
      hasDefault: true,
      fieldName: 'statusBelajar',
    );
    persentaseProgres = _is.ColumnDouble(
      'persentase_progres',
      this,
      hasDefault: true,
      fieldName: 'persentaseProgres',
    );
    jumlahGagalAsesmenBeruntun = _is.ColumnInt(
      'jumlah_gagal_asesmen_beruntun',
      this,
      hasDefault: true,
      fieldName: 'jumlahGagalAsesmenBeruntun',
    );
    perluPendampinganKhusus = _is.ColumnBool(
      'perlu_pendampingan_khusus',
      this,
      hasDefault: true,
      fieldName: 'perluPendampinganKhusus',
    );
    statusKeanggotaan = _is.ColumnString(
      'status_keanggotaan',
      this,
      hasDefault: true,
      fieldName: 'statusKeanggotaan',
    );
    dianonimkanPada = _is.ColumnDateTime(
      'dianonimkan_pada',
      this,
      fieldName: 'dianonimkanPada',
    );
  }

  late final SiswaUpdateTable updateTable;

  late final _is.ColumnString nisnLokal;

  late final _is.ColumnString namaLengkap;

  late final _is.ColumnString namaPanggilan;

  late final _is.ColumnDateTime tanggalLahir;

  late final _is.ColumnString pinHash;

  late final _is.ColumnString pinSalt;

  late final _is.ColumnUuid idRombel;

  late final _is.ColumnUuid idWali;

  late final _is.ColumnString idLevelAktif;

  late final _is.ColumnString statusBelajar;

  late final _is.ColumnDouble persentaseProgres;

  late final _is.ColumnInt jumlahGagalAsesmenBeruntun;

  late final _is.ColumnBool perluPendampinganKhusus;

  late final _is.ColumnString statusKeanggotaan;

  late final _is.ColumnDateTime dianonimkanPada;

  @override
  List<_is.Column> get columns => [
    id,
    nisnLokal,
    namaLengkap,
    namaPanggilan,
    tanggalLahir,
    pinHash,
    pinSalt,
    idRombel,
    idWali,
    idLevelAktif,
    statusBelajar,
    persentaseProgres,
    jumlahGagalAsesmenBeruntun,
    perluPendampinganKhusus,
    statusKeanggotaan,
    dianonimkanPada,
  ];
}

class SiswaInclude extends _is.IncludeObject {
  SiswaInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => Siswa.t;
}

class SiswaIncludeList extends _is.IncludeList {
  SiswaIncludeList._({
    _is.WhereExpressionBuilder<SiswaTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Siswa.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => Siswa.t;
}

class SiswaRepository {
  const SiswaRepository._();

  /// Returns a list of [Siswa]s matching the given query parameters.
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
  Future<List<Siswa>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Siswa>(
      where: where?.call(Siswa.t),
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Siswa]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Siswa.t`.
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
  _ida.Stream<List<Siswa>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiswaTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Siswa>(
      where: where?.call(Siswa.t),
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Siswa] matching the given query parameters.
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
  Future<Siswa?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiswaTable>? where,
    int? offset,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Siswa>(
      where: where?.call(Siswa.t),
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Siswa] by its [id] or null if no such row exists.
  Future<Siswa?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Siswa>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Siswa]s in the list and returns the inserted rows.
  ///
  /// The returned [Siswa]s will have their `id` fields set.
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
  Future<List<Siswa>> insert(
    _is.DatabaseSession session,
    List<Siswa> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Siswa>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Siswa] and returns the inserted row.
  ///
  /// The returned [Siswa] will have its `id` field set.
  Future<Siswa> insertRow(
    _is.DatabaseSession session,
    Siswa row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Siswa>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Siswa]s in the list and returns the resulting rows.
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
  /// The returned [Siswa]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Siswa>> upsert(
    _is.DatabaseSession session,
    List<Siswa> rows, {
    required _is.ColumnSelections<SiswaTable> conflictColumns,
    _is.ColumnSelections<SiswaTable>? updateColumns,
    _is.WhereExpressionBuilder<SiswaTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Siswa>(
      rows,
      conflictColumns: conflictColumns(Siswa.t),
      updateColumns: updateColumns?.call(Siswa.t),
      updateWhere: updateWhere?.call(Siswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Siswa] and returns the resulting row.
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
  /// The returned [Siswa] will have its `id` field set.
  Future<Siswa?> upsertRow(
    _is.DatabaseSession session,
    Siswa row, {
    required _is.ColumnSelections<SiswaTable> conflictColumns,
    _is.ColumnSelections<SiswaTable>? updateColumns,
    _is.WhereExpressionBuilder<SiswaTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Siswa>(
      row,
      conflictColumns: conflictColumns(Siswa.t),
      updateColumns: updateColumns?.call(Siswa.t),
      updateWhere: updateWhere?.call(Siswa.t),
      transaction: transaction,
    );
  }

  /// Updates all [Siswa]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Siswa>> update(
    _is.DatabaseSession session,
    List<Siswa> rows, {
    _is.ColumnSelections<SiswaTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Siswa>(
      rows,
      columns: columns?.call(Siswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Siswa]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Siswa> updateRow(
    _is.DatabaseSession session,
    Siswa row, {
    _is.ColumnSelections<SiswaTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Siswa>(
      row,
      columns: columns?.call(Siswa.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Siswa] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Siswa?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<SiswaUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Siswa>(
      id,
      columnValues: columnValues(Siswa.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Siswa]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Siswa>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SiswaUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SiswaTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Siswa>(
      columnValues: columnValues(Siswa.t.updateTable),
      where: where(Siswa.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Siswa]s in the list and returns the deleted rows.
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
  Future<List<Siswa>> delete(
    _is.DatabaseSession session,
    List<Siswa> rows, {
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Siswa>(
      rows,
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Siswa].
  Future<Siswa> deleteRow(
    _is.DatabaseSession session,
    Siswa row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Siswa>(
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
  Future<List<Siswa>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SiswaTable> where,
    _is.OrderByBuilder<SiswaTable>? orderBy,
    _is.OrderByListBuilder<SiswaTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Siswa>(
      where: where(Siswa.t),
      orderBy: orderBy?.call(Siswa.t),
      orderByList: orderByList?.call(Siswa.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SiswaTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Siswa>(
      where: where?.call(Siswa.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Siswa] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SiswaTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Siswa>(
      where: where(Siswa.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
