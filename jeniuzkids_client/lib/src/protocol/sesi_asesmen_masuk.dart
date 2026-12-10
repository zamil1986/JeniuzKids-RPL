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
import 'soal_asesmen_ulang.dart' as _icept1j2;

abstract class SesiAsesmenMasuk
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SesiAsesmenMasuk._({
    required this.idSesi,
    required this.namaPanggilan,
    required this.soal,
  });

  factory SesiAsesmenMasuk({
    required _isc.UuidValue idSesi,
    required String namaPanggilan,
    required List<_icept1j2.SoalAsesmenUlang> soal,
  }) = _SesiAsesmenMasukImpl;

  factory SesiAsesmenMasuk.fromJson(Map<String, dynamic> jsonSerialization) {
    return SesiAsesmenMasuk(
      idSesi: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      soal: _ijo09xsh.Protocol().deserialize<List<_icept1j2.SoalAsesmenUlang>>(
        jsonSerialization['soal'],
      ),
    );
  }

  _isc.UuidValue idSesi;

  String namaPanggilan;

  List<_icept1j2.SoalAsesmenUlang> soal;

  /// Returns a shallow copy of this [SesiAsesmenMasuk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SesiAsesmenMasuk copyWith({
    _isc.UuidValue? idSesi,
    String? namaPanggilan,
    List<_icept1j2.SoalAsesmenUlang>? soal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SesiAsesmenMasuk',
      'idSesi': idSesi.toJson(),
      'namaPanggilan': namaPanggilan,
      'soal': soal.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SesiAsesmenMasuk',
      'idSesi': idSesi.toJson(),
      'namaPanggilan': namaPanggilan,
      'soal': soal.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SesiAsesmenMasukImpl extends SesiAsesmenMasuk {
  _SesiAsesmenMasukImpl({
    required _isc.UuidValue idSesi,
    required String namaPanggilan,
    required List<_icept1j2.SoalAsesmenUlang> soal,
  }) : super._(
         idSesi: idSesi,
         namaPanggilan: namaPanggilan,
         soal: soal,
       );

  /// Returns a shallow copy of this [SesiAsesmenMasuk]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SesiAsesmenMasuk copyWith({
    _isc.UuidValue? idSesi,
    String? namaPanggilan,
    List<_icept1j2.SoalAsesmenUlang>? soal,
  }) {
    return SesiAsesmenMasuk(
      idSesi: idSesi ?? this.idSesi,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      soal: soal ?? this.soal.map((e0) => e0.copyWith()).toList(),
    );
  }
}
