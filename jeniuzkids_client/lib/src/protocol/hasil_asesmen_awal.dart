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

abstract class HasilAsesmenAwal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HasilAsesmenAwal._({
    required this.skorDiagnostik,
    required this.skorAwal,
    required this.idLevelRekomendasi,
    required this.idLevelAktif,
    required this.statusBelajar,
  });

  factory HasilAsesmenAwal({
    required double skorDiagnostik,
    required double skorAwal,
    required String idLevelRekomendasi,
    required String idLevelAktif,
    required String statusBelajar,
  }) = _HasilAsesmenAwalImpl;

  factory HasilAsesmenAwal.fromJson(Map<String, dynamic> jsonSerialization) {
    return HasilAsesmenAwal(
      skorDiagnostik: (jsonSerialization['skorDiagnostik'] as num).toDouble(),
      skorAwal: (jsonSerialization['skorAwal'] as num).toDouble(),
      idLevelRekomendasi: jsonSerialization['idLevelRekomendasi'] as String,
      idLevelAktif: jsonSerialization['idLevelAktif'] as String,
      statusBelajar: jsonSerialization['statusBelajar'] as String,
    );
  }

  double skorDiagnostik;

  double skorAwal;

  /// `Level.kode` menurut sistem.
  String idLevelRekomendasi;

  /// `Level.kode` yang disahkan guru.
  String idLevelAktif;

  /// `StatusBelajar.kode`
  String statusBelajar;

  /// Returns a shallow copy of this [HasilAsesmenAwal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HasilAsesmenAwal copyWith({
    double? skorDiagnostik,
    double? skorAwal,
    String? idLevelRekomendasi,
    String? idLevelAktif,
    String? statusBelajar,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HasilAsesmenAwal',
      'skorDiagnostik': skorDiagnostik,
      'skorAwal': skorAwal,
      'idLevelRekomendasi': idLevelRekomendasi,
      'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HasilAsesmenAwal',
      'skorDiagnostik': skorDiagnostik,
      'skorAwal': skorAwal,
      'idLevelRekomendasi': idLevelRekomendasi,
      'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HasilAsesmenAwalImpl extends HasilAsesmenAwal {
  _HasilAsesmenAwalImpl({
    required double skorDiagnostik,
    required double skorAwal,
    required String idLevelRekomendasi,
    required String idLevelAktif,
    required String statusBelajar,
  }) : super._(
         skorDiagnostik: skorDiagnostik,
         skorAwal: skorAwal,
         idLevelRekomendasi: idLevelRekomendasi,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
       );

  /// Returns a shallow copy of this [HasilAsesmenAwal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HasilAsesmenAwal copyWith({
    double? skorDiagnostik,
    double? skorAwal,
    String? idLevelRekomendasi,
    String? idLevelAktif,
    String? statusBelajar,
  }) {
    return HasilAsesmenAwal(
      skorDiagnostik: skorDiagnostik ?? this.skorDiagnostik,
      skorAwal: skorAwal ?? this.skorAwal,
      idLevelRekomendasi: idLevelRekomendasi ?? this.idLevelRekomendasi,
      idLevelAktif: idLevelAktif ?? this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
    );
  }
}
