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

abstract class GalatJeniuzKids
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  GalatJeniuzKids._({
    required this.kode,
    required this.kategori,
    required this.pesan,
  });

  factory GalatJeniuzKids({
    required String kode,
    required int kategori,
    required String pesan,
  }) = _GalatJeniuzKidsImpl;

  factory GalatJeniuzKids.fromJson(Map<String, dynamic> jsonSerialization) {
    return GalatJeniuzKids(
      kode: jsonSerialization['kode'] as String,
      kategori: jsonSerialization['kategori'] as int,
      pesan: jsonSerialization['pesan'] as String,
    );
  }

  String kode;

  int kategori;

  String pesan;

  /// Returns a shallow copy of this [GalatJeniuzKids]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GalatJeniuzKids copyWith({
    String? kode,
    int? kategori,
    String? pesan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GalatJeniuzKids',
      'kode': kode,
      'kategori': kategori,
      'pesan': pesan,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GalatJeniuzKids',
      'kode': kode,
      'kategori': kategori,
      'pesan': pesan,
    };
  }

  @override
  String toString() {
    return 'GalatJeniuzKids(kode: $kode, kategori: $kategori, pesan: $pesan)';
  }
}

class _GalatJeniuzKidsImpl extends GalatJeniuzKids {
  _GalatJeniuzKidsImpl({
    required String kode,
    required int kategori,
    required String pesan,
  }) : super._(
         kode: kode,
         kategori: kategori,
         pesan: pesan,
       );

  /// Returns a shallow copy of this [GalatJeniuzKids]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GalatJeniuzKids copyWith({
    String? kode,
    int? kategori,
    String? pesan,
  }) {
    return GalatJeniuzKids(
      kode: kode ?? this.kode,
      kategori: kategori ?? this.kategori,
      pesan: pesan ?? this.pesan,
    );
  }
}
