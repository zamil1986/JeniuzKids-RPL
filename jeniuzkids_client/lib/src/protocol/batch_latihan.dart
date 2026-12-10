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
import 'percobaan_kirim.dart' as _ix2cyj2k;

abstract class BatchLatihan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BatchLatihan._({
    required this.idPerangkat,
    required this.antreanPercobaan,
  });

  factory BatchLatihan({
    required String idPerangkat,
    required List<_ix2cyj2k.PercobaanKirim> antreanPercobaan,
  }) = _BatchLatihanImpl;

  factory BatchLatihan.fromJson(Map<String, dynamic> jsonSerialization) {
    return BatchLatihan(
      idPerangkat: jsonSerialization['idPerangkat'] as String,
      antreanPercobaan: _ijo09xsh.Protocol()
          .deserialize<List<_ix2cyj2k.PercobaanKirim>>(
            jsonSerialization['antreanPercobaan'],
          ),
    );
  }

  /// Pengenal tetap HP pengirim, 1–64 karakter.
  String idPerangkat;

  List<_ix2cyj2k.PercobaanKirim> antreanPercobaan;

  /// Returns a shallow copy of this [BatchLatihan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BatchLatihan copyWith({
    String? idPerangkat,
    List<_ix2cyj2k.PercobaanKirim>? antreanPercobaan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BatchLatihan',
      'idPerangkat': idPerangkat,
      'antreanPercobaan': antreanPercobaan.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BatchLatihan',
      'idPerangkat': idPerangkat,
      'antreanPercobaan': antreanPercobaan.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BatchLatihanImpl extends BatchLatihan {
  _BatchLatihanImpl({
    required String idPerangkat,
    required List<_ix2cyj2k.PercobaanKirim> antreanPercobaan,
  }) : super._(
         idPerangkat: idPerangkat,
         antreanPercobaan: antreanPercobaan,
       );

  /// Returns a shallow copy of this [BatchLatihan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BatchLatihan copyWith({
    String? idPerangkat,
    List<_ix2cyj2k.PercobaanKirim>? antreanPercobaan,
  }) {
    return BatchLatihan(
      idPerangkat: idPerangkat ?? this.idPerangkat,
      antreanPercobaan:
          antreanPercobaan ??
          this.antreanPercobaan.map((e0) => e0.copyWith()).toList(),
    );
  }
}
