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

/// Isian formulir bab (`materiPaket.simpanBab`).
abstract class IsianBab
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IsianBab._({
    this.id,
    required this.idLevel,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    this.teksBacaan,
  });

  factory IsianBab({
    _isc.UuidValue? id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
  }) = _IsianBabImpl;

  factory IsianBab.fromJson(Map<String, dynamic> jsonSerialization) {
    return IsianBab(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      teksBacaan: jsonSerialization['teksBacaan'] as String?,
    );
  }

  /// `null` = bab baru.
  _isc.UuidValue? id;

  /// `Level.kode`.
  String idLevel;

  /// `Kompetensi.kode`.
  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  String? teksBacaan;

  /// Returns a shallow copy of this [IsianBab]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IsianBab copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    String? teksBacaan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IsianBab',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IsianBab',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _IsianBabImpl extends IsianBab {
  _IsianBabImpl({
    _isc.UuidValue? id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
  }) : super._(
         id: id,
         idLevel: idLevel,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         teksBacaan: teksBacaan,
       );

  /// Returns a shallow copy of this [IsianBab]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IsianBab copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    Object? teksBacaan = _Undefined,
  }) {
    return IsianBab(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idLevel: idLevel ?? this.idLevel,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      teksBacaan: teksBacaan is String? ? teksBacaan : this.teksBacaan,
    );
  }
}
