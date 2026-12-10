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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class MateriBab
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    _isc.UuidValue? id,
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
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      teksBacaan: jsonSerialization['teksBacaan'] as String?,
      ambangLulusBab: (jsonSerialization['ambangLulusBab'] as num?)?.toDouble(),
      ukuranPaketKb: jsonSerialization['ukuranPaketKb'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String idLevel;

  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  String? teksBacaan;

  double ambangLulusBab;

  int ukuranPaketKb;

  /// Returns a shallow copy of this [MateriBab]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MateriBab copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MateriBabImpl extends MateriBab {
  _MateriBabImpl({
    _isc.UuidValue? id,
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
  @_isc.useResult
  @override
  MateriBab copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    Object? teksBacaan = _Undefined,
    double? ambangLulusBab,
    int? ukuranPaketKb,
  }) {
    return MateriBab(
      id: id is _isc.UndefinedSentinel ? this.id : id,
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
