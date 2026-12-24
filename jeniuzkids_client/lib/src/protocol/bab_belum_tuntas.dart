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

abstract class BabBelumTuntas
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BabBelumTuntas._({
    required this.idBab,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    required this.wajibUlangRemedial,
  });

  factory BabBelumTuntas({
    required _isc.UuidValue idBab,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    required bool wajibUlangRemedial,
  }) = _BabBelumTuntasImpl;

  factory BabBelumTuntas.fromJson(Map<String, dynamic> jsonSerialization) {
    return BabBelumTuntas(
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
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

  bool wajibUlangRemedial;

  /// Returns a shallow copy of this [BabBelumTuntas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BabBelumTuntas copyWith({
    _isc.UuidValue? idBab,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    bool? wajibUlangRemedial,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BabBelumTuntas',
      'idBab': idBab.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      'wajibUlangRemedial': wajibUlangRemedial,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BabBelumTuntas',
      'idBab': idBab.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      'wajibUlangRemedial': wajibUlangRemedial,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BabBelumTuntasImpl extends BabBelumTuntas {
  _BabBelumTuntasImpl({
    required _isc.UuidValue idBab,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    required bool wajibUlangRemedial,
  }) : super._(
         idBab: idBab,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         wajibUlangRemedial: wajibUlangRemedial,
       );

  /// Returns a shallow copy of this [BabBelumTuntas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BabBelumTuntas copyWith({
    _isc.UuidValue? idBab,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    bool? wajibUlangRemedial,
  }) {
    return BabBelumTuntas(
      idBab: idBab ?? this.idBab,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      wajibUlangRemedial: wajibUlangRemedial ?? this.wajibUlangRemedial,
    );
  }
}
