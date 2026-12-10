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

abstract class PercobaanKirim
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PercobaanKirim._({
    required this.idPercobaanLokal,
    required this.idSiswa,
    required this.idBab,
    required this.skorLatihan,
    required this.waktuKerjaAsli,
  });

  factory PercobaanKirim({
    required _isc.UuidValue idPercobaanLokal,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    required double skorLatihan,
    required DateTime waktuKerjaAsli,
  }) = _PercobaanKirimImpl;

  factory PercobaanKirim.fromJson(Map<String, dynamic> jsonSerialization) {
    return PercobaanKirim(
      idPercobaanLokal: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPercobaanLokal'],
      ),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      skorLatihan: (jsonSerialization['skorLatihan'] as num).toDouble(),
      waktuKerjaAsli: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuKerjaAsli'],
      ),
    );
  }

  /// UUID v4 buatan HP; kunci idempoten (ADR-0003).
  _isc.UuidValue idPercobaanLokal;

  _isc.UuidValue idSiswa;

  _isc.UuidValue idBab;

  double skorLatihan;

  /// Waktu anak menyelesaikan bab menurut jam HP.
  DateTime waktuKerjaAsli;

  /// Returns a shallow copy of this [PercobaanKirim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PercobaanKirim copyWith({
    _isc.UuidValue? idPercobaanLokal,
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    double? skorLatihan,
    DateTime? waktuKerjaAsli,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PercobaanKirim',
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      'skorLatihan': skorLatihan,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PercobaanKirim',
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      'skorLatihan': skorLatihan,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PercobaanKirimImpl extends PercobaanKirim {
  _PercobaanKirimImpl({
    required _isc.UuidValue idPercobaanLokal,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    required double skorLatihan,
    required DateTime waktuKerjaAsli,
  }) : super._(
         idPercobaanLokal: idPercobaanLokal,
         idSiswa: idSiswa,
         idBab: idBab,
         skorLatihan: skorLatihan,
         waktuKerjaAsli: waktuKerjaAsli,
       );

  /// Returns a shallow copy of this [PercobaanKirim]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PercobaanKirim copyWith({
    _isc.UuidValue? idPercobaanLokal,
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    double? skorLatihan,
    DateTime? waktuKerjaAsli,
  }) {
    return PercobaanKirim(
      idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      skorLatihan: skorLatihan ?? this.skorLatihan,
      waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
    );
  }
}
