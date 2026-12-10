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

abstract class SkorBabSesi
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SkorBabSesi._({
    required this.idBab,
    required this.nomorUrutBab,
    required this.kategoriKompetensi,
    required this.judulBab,
    required this.skor,
  });

  factory SkorBabSesi({
    required _isc.UuidValue idBab,
    required int nomorUrutBab,
    required String kategoriKompetensi,
    required String judulBab,
    required double skor,
  }) = _SkorBabSesiImpl;

  factory SkorBabSesi.fromJson(Map<String, dynamic> jsonSerialization) {
    return SkorBabSesi(
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      judulBab: jsonSerialization['judulBab'] as String,
      skor: (jsonSerialization['skor'] as num).toDouble(),
    );
  }

  _isc.UuidValue idBab;

  int nomorUrutBab;

  String kategoriKompetensi;

  String judulBab;

  double skor;

  /// Returns a shallow copy of this [SkorBabSesi]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SkorBabSesi copyWith({
    _isc.UuidValue? idBab,
    int? nomorUrutBab,
    String? kategoriKompetensi,
    String? judulBab,
    double? skor,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SkorBabSesi',
      'idBab': idBab.toJson(),
      'nomorUrutBab': nomorUrutBab,
      'kategoriKompetensi': kategoriKompetensi,
      'judulBab': judulBab,
      'skor': skor,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SkorBabSesi',
      'idBab': idBab.toJson(),
      'nomorUrutBab': nomorUrutBab,
      'kategoriKompetensi': kategoriKompetensi,
      'judulBab': judulBab,
      'skor': skor,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SkorBabSesiImpl extends SkorBabSesi {
  _SkorBabSesiImpl({
    required _isc.UuidValue idBab,
    required int nomorUrutBab,
    required String kategoriKompetensi,
    required String judulBab,
    required double skor,
  }) : super._(
         idBab: idBab,
         nomorUrutBab: nomorUrutBab,
         kategoriKompetensi: kategoriKompetensi,
         judulBab: judulBab,
         skor: skor,
       );

  /// Returns a shallow copy of this [SkorBabSesi]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SkorBabSesi copyWith({
    _isc.UuidValue? idBab,
    int? nomorUrutBab,
    String? kategoriKompetensi,
    String? judulBab,
    double? skor,
  }) {
    return SkorBabSesi(
      idBab: idBab ?? this.idBab,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      judulBab: judulBab ?? this.judulBab,
      skor: skor ?? this.skor,
    );
  }
}
