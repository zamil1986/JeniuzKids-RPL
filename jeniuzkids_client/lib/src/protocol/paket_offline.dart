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
import 'package:jeniuzkids_client/src/protocol/protocol.dart' as _ijo09xsh;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'bab_paket.dart' as _ie5ah0za;

abstract class PaketOffline
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PaketOffline._({
    required this.idLevel,
    required this.bab,
  });

  factory PaketOffline({
    required String idLevel,
    required List<_ie5ah0za.BabPaket> bab,
  }) = _PaketOfflineImpl;

  factory PaketOffline.fromJson(Map<String, dynamic> jsonSerialization) {
    return PaketOffline(
      idLevel: jsonSerialization['idLevel'] as String,
      bab: _ijo09xsh.Protocol().deserialize<List<_ie5ah0za.BabPaket>>(
        jsonSerialization['bab'],
      ),
    );
  }

  String idLevel;

  /// Urut menurut nomor bab.
  List<_ie5ah0za.BabPaket> bab;

  /// Returns a shallow copy of this [PaketOffline]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PaketOffline copyWith({
    String? idLevel,
    List<_ie5ah0za.BabPaket>? bab,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PaketOffline',
      'idLevel': idLevel,
      'bab': bab.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PaketOffline',
      'idLevel': idLevel,
      'bab': bab.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PaketOfflineImpl extends PaketOffline {
  _PaketOfflineImpl({
    required String idLevel,
    required List<_ie5ah0za.BabPaket> bab,
  }) : super._(
         idLevel: idLevel,
         bab: bab,
       );

  /// Returns a shallow copy of this [PaketOffline]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PaketOffline copyWith({
    String? idLevel,
    List<_ie5ah0za.BabPaket>? bab,
  }) {
    return PaketOffline(
      idLevel: idLevel ?? this.idLevel,
      bab: bab ?? this.bab.map((e0) => e0.copyWith()).toList(),
    );
  }
}
