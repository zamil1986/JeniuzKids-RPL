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

abstract class SesiAsesmenRingkas
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SesiAsesmenRingkas._({
    required this.idSesi,
    required this.statusSesi,
    required this.kedaluwarsaPada,
  });

  factory SesiAsesmenRingkas({
    required _isc.UuidValue idSesi,
    required String statusSesi,
    required DateTime kedaluwarsaPada,
  }) = _SesiAsesmenRingkasImpl;

  factory SesiAsesmenRingkas.fromJson(Map<String, dynamic> jsonSerialization) {
    return SesiAsesmenRingkas(
      idSesi: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      statusSesi: jsonSerialization['statusSesi'] as String,
      kedaluwarsaPada: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['kedaluwarsaPada'],
      ),
    );
  }

  _isc.UuidValue idSesi;

  /// `StatusSesi.kode` menurut jam server saat daftar diminta.
  String statusSesi;

  DateTime kedaluwarsaPada;

  /// Returns a shallow copy of this [SesiAsesmenRingkas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SesiAsesmenRingkas copyWith({
    _isc.UuidValue? idSesi,
    String? statusSesi,
    DateTime? kedaluwarsaPada,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SesiAsesmenRingkas',
      'idSesi': idSesi.toJson(),
      'statusSesi': statusSesi,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SesiAsesmenRingkas',
      'idSesi': idSesi.toJson(),
      'statusSesi': statusSesi,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SesiAsesmenRingkasImpl extends SesiAsesmenRingkas {
  _SesiAsesmenRingkasImpl({
    required _isc.UuidValue idSesi,
    required String statusSesi,
    required DateTime kedaluwarsaPada,
  }) : super._(
         idSesi: idSesi,
         statusSesi: statusSesi,
         kedaluwarsaPada: kedaluwarsaPada,
       );

  /// Returns a shallow copy of this [SesiAsesmenRingkas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SesiAsesmenRingkas copyWith({
    _isc.UuidValue? idSesi,
    String? statusSesi,
    DateTime? kedaluwarsaPada,
  }) {
    return SesiAsesmenRingkas(
      idSesi: idSesi ?? this.idSesi,
      statusSesi: statusSesi ?? this.statusSesi,
      kedaluwarsaPada: kedaluwarsaPada ?? this.kedaluwarsaPada,
    );
  }
}
