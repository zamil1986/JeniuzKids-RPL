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

abstract class BabRapor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BabRapor._({
    required this.idBab,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    this.skorBab,
    required this.isTuntas,
    required this.wajibUlangRemedial,
  });

  factory BabRapor({
    required _isc.UuidValue idBab,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    double? skorBab,
    required bool isTuntas,
    required bool wajibUlangRemedial,
  }) = _BabRaporImpl;

  factory BabRapor.fromJson(Map<String, dynamic> jsonSerialization) {
    return BabRapor(
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      skorBab: (jsonSerialization['skorBab'] as num?)?.toDouble(),
      isTuntas: _isc.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      wajibUlangRemedial: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['wajibUlangRemedial'],
      ),
    );
  }

  _isc.UuidValue idBab;

  /// `Kompetensi.kode`: LITERASI atau NUMERASI.
  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  /// Skor Bab terbaik; kosong bila belum pernah dikerjakan, dan selalu
  /// kosong untuk Relawan TBM.
  double? skorBab;

  bool isTuntas;

  bool wajibUlangRemedial;

  /// Returns a shallow copy of this [BabRapor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BabRapor copyWith({
    _isc.UuidValue? idBab,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    double? skorBab,
    bool? isTuntas,
    bool? wajibUlangRemedial,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BabRapor',
      'idBab': idBab.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (skorBab != null) 'skorBab': skorBab,
      'isTuntas': isTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BabRapor',
      'idBab': idBab.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (skorBab != null) 'skorBab': skorBab,
      'isTuntas': isTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BabRaporImpl extends BabRapor {
  _BabRaporImpl({
    required _isc.UuidValue idBab,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    double? skorBab,
    required bool isTuntas,
    required bool wajibUlangRemedial,
  }) : super._(
         idBab: idBab,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         skorBab: skorBab,
         isTuntas: isTuntas,
         wajibUlangRemedial: wajibUlangRemedial,
       );

  /// Returns a shallow copy of this [BabRapor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BabRapor copyWith({
    _isc.UuidValue? idBab,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    Object? skorBab = _Undefined,
    bool? isTuntas,
    bool? wajibUlangRemedial,
  }) {
    return BabRapor(
      idBab: idBab ?? this.idBab,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      skorBab: skorBab is double? ? skorBab : this.skorBab,
      isTuntas: isTuntas ?? this.isTuntas,
      wajibUlangRemedial: wajibUlangRemedial ?? this.wajibUlangRemedial,
    );
  }
}
