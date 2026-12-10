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

abstract class LevelPembelajaran
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LevelPembelajaran._({
    this.id,
    required this.idLevel,
    required this.kodeJenjangBskap,
    required this.namaLevelLapangan,
    required this.urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) : syaratProgresLatihan = syaratProgresLatihan ?? 85.0,
       syaratNilaiAsesmen = syaratNilaiAsesmen ?? 80.0;

  factory LevelPembelajaran({
    _isc.UuidValue? id,
    required String idLevel,
    required String kodeJenjangBskap,
    required String namaLevelLapangan,
    required int urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) = _LevelPembelajaranImpl;

  factory LevelPembelajaran.fromJson(Map<String, dynamic> jsonSerialization) {
    return LevelPembelajaran(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kodeJenjangBskap: jsonSerialization['kodeJenjangBskap'] as String,
      namaLevelLapangan: jsonSerialization['namaLevelLapangan'] as String,
      urutanLevel: jsonSerialization['urutanLevel'] as int,
      syaratProgresLatihan: (jsonSerialization['syaratProgresLatihan'] as num?)
          ?.toDouble(),
      syaratNilaiAsesmen: (jsonSerialization['syaratNilaiAsesmen'] as num?)
          ?.toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String idLevel;

  String kodeJenjangBskap;

  String namaLevelLapangan;

  int urutanLevel;

  double syaratProgresLatihan;

  double syaratNilaiAsesmen;

  /// Returns a shallow copy of this [LevelPembelajaran]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LevelPembelajaran copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? idLevel,
    String? kodeJenjangBskap,
    String? namaLevelLapangan,
    int? urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LevelPembelajaran',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kodeJenjangBskap': kodeJenjangBskap,
      'namaLevelLapangan': namaLevelLapangan,
      'urutanLevel': urutanLevel,
      'syaratProgresLatihan': syaratProgresLatihan,
      'syaratNilaiAsesmen': syaratNilaiAsesmen,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LevelPembelajaran',
      if (id != null) 'id': id?.toJson(),
      'idLevel': idLevel,
      'kodeJenjangBskap': kodeJenjangBskap,
      'namaLevelLapangan': namaLevelLapangan,
      'urutanLevel': urutanLevel,
      'syaratProgresLatihan': syaratProgresLatihan,
      'syaratNilaiAsesmen': syaratNilaiAsesmen,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LevelPembelajaranImpl extends LevelPembelajaran {
  _LevelPembelajaranImpl({
    _isc.UuidValue? id,
    required String idLevel,
    required String kodeJenjangBskap,
    required String namaLevelLapangan,
    required int urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) : super._(
         id: id,
         idLevel: idLevel,
         kodeJenjangBskap: kodeJenjangBskap,
         namaLevelLapangan: namaLevelLapangan,
         urutanLevel: urutanLevel,
         syaratProgresLatihan: syaratProgresLatihan,
         syaratNilaiAsesmen: syaratNilaiAsesmen,
       );

  /// Returns a shallow copy of this [LevelPembelajaran]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LevelPembelajaran copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? idLevel,
    String? kodeJenjangBskap,
    String? namaLevelLapangan,
    int? urutanLevel,
    double? syaratProgresLatihan,
    double? syaratNilaiAsesmen,
  }) {
    return LevelPembelajaran(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idLevel: idLevel ?? this.idLevel,
      kodeJenjangBskap: kodeJenjangBskap ?? this.kodeJenjangBskap,
      namaLevelLapangan: namaLevelLapangan ?? this.namaLevelLapangan,
      urutanLevel: urutanLevel ?? this.urutanLevel,
      syaratProgresLatihan: syaratProgresLatihan ?? this.syaratProgresLatihan,
      syaratNilaiAsesmen: syaratNilaiAsesmen ?? this.syaratNilaiAsesmen,
    );
  }
}
