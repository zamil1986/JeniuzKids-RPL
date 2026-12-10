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

abstract class TokenSesiAsesmen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TokenSesiAsesmen._({
    required this.idSesi,
    required this.token,
    required this.kedaluwarsaPada,
  });

  factory TokenSesiAsesmen({
    required _isc.UuidValue idSesi,
    required String token,
    required DateTime kedaluwarsaPada,
  }) = _TokenSesiAsesmenImpl;

  factory TokenSesiAsesmen.fromJson(Map<String, dynamic> jsonSerialization) {
    return TokenSesiAsesmen(
      idSesi: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      token: jsonSerialization['token'] as String,
      kedaluwarsaPada: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['kedaluwarsaPada'],
      ),
    );
  }

  _isc.UuidValue idSesi;

  String token;

  DateTime kedaluwarsaPada;

  /// Returns a shallow copy of this [TokenSesiAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TokenSesiAsesmen copyWith({
    _isc.UuidValue? idSesi,
    String? token,
    DateTime? kedaluwarsaPada,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TokenSesiAsesmen',
      'idSesi': idSesi.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TokenSesiAsesmen',
      'idSesi': idSesi.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TokenSesiAsesmenImpl extends TokenSesiAsesmen {
  _TokenSesiAsesmenImpl({
    required _isc.UuidValue idSesi,
    required String token,
    required DateTime kedaluwarsaPada,
  }) : super._(
         idSesi: idSesi,
         token: token,
         kedaluwarsaPada: kedaluwarsaPada,
       );

  /// Returns a shallow copy of this [TokenSesiAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TokenSesiAsesmen copyWith({
    _isc.UuidValue? idSesi,
    String? token,
    DateTime? kedaluwarsaPada,
  }) {
    return TokenSesiAsesmen(
      idSesi: idSesi ?? this.idSesi,
      token: token ?? this.token,
      kedaluwarsaPada: kedaluwarsaPada ?? this.kedaluwarsaPada,
    );
  }
}
