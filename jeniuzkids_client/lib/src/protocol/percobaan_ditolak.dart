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

abstract class PercobaanDitolak
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PercobaanDitolak._({
    required this.idPercobaanLokal,
    required this.kode,
  });

  factory PercobaanDitolak({
    required _isc.UuidValue idPercobaanLokal,
    required String kode,
  }) = _PercobaanDitolakImpl;

  factory PercobaanDitolak.fromJson(Map<String, dynamic> jsonSerialization) {
    return PercobaanDitolak(
      idPercobaanLokal: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPercobaanLokal'],
      ),
      kode: jsonSerialization['kode'] as String,
    );
  }

  _isc.UuidValue idPercobaanLokal;

  /// `KodeGalat.kode`, mis. `ERR_TIDAK_BERHAK`.
  String kode;

  /// Returns a shallow copy of this [PercobaanDitolak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PercobaanDitolak copyWith({
    _isc.UuidValue? idPercobaanLokal,
    String? kode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PercobaanDitolak',
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'kode': kode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PercobaanDitolak',
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'kode': kode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PercobaanDitolakImpl extends PercobaanDitolak {
  _PercobaanDitolakImpl({
    required _isc.UuidValue idPercobaanLokal,
    required String kode,
  }) : super._(
         idPercobaanLokal: idPercobaanLokal,
         kode: kode,
       );

  /// Returns a shallow copy of this [PercobaanDitolak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PercobaanDitolak copyWith({
    _isc.UuidValue? idPercobaanLokal,
    String? kode,
  }) {
    return PercobaanDitolak(
      idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
      kode: kode ?? this.kode,
    );
  }
}
