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

abstract class SinkronPerangkat
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SinkronPerangkat._({
    required this.idPerangkat,
    required this.terakhirSinkron,
  });

  factory SinkronPerangkat({
    required String idPerangkat,
    required DateTime terakhirSinkron,
  }) = _SinkronPerangkatImpl;

  factory SinkronPerangkat.fromJson(Map<String, dynamic> jsonSerialization) {
    return SinkronPerangkat(
      idPerangkat: jsonSerialization['idPerangkat'] as String,
      terakhirSinkron: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['terakhirSinkron'],
      ),
    );
  }

  String idPerangkat;

  DateTime terakhirSinkron;

  /// Returns a shallow copy of this [SinkronPerangkat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SinkronPerangkat copyWith({
    String? idPerangkat,
    DateTime? terakhirSinkron,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SinkronPerangkat',
      'idPerangkat': idPerangkat,
      'terakhirSinkron': terakhirSinkron.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SinkronPerangkat',
      'idPerangkat': idPerangkat,
      'terakhirSinkron': terakhirSinkron.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SinkronPerangkatImpl extends SinkronPerangkat {
  _SinkronPerangkatImpl({
    required String idPerangkat,
    required DateTime terakhirSinkron,
  }) : super._(
         idPerangkat: idPerangkat,
         terakhirSinkron: terakhirSinkron,
       );

  /// Returns a shallow copy of this [SinkronPerangkat]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SinkronPerangkat copyWith({
    String? idPerangkat,
    DateTime? terakhirSinkron,
  }) {
    return SinkronPerangkat(
      idPerangkat: idPerangkat ?? this.idPerangkat,
      terakhirSinkron: terakhirSinkron ?? this.terakhirSinkron,
    );
  }
}
