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

abstract class SoalDiagnostik
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SoalDiagnostik._({
    required this.id,
    required this.jenisKompetensiSoal,
    required this.pertanyaanTeks,
    required this.adaAudio,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunciJawaban,
  });

  factory SoalDiagnostik({
    required _isc.UuidValue id,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    required bool adaAudio,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) = _SoalDiagnostikImpl;

  factory SoalDiagnostik.fromJson(Map<String, dynamic> jsonSerialization) {
    return SoalDiagnostik(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      jenisKompetensiSoal: jsonSerialization['jenisKompetensiSoal'] as String,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      adaAudio: _isc.BoolJsonExtension.fromJson(jsonSerialization['adaAudio']),
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
      kunciJawaban: jsonSerialization['kunciJawaban'] as String,
    );
  }

  _isc.UuidValue id;

  /// `JenisKompetensiSoal.kode`
  String jenisKompetensiSoal;

  String pertanyaanTeks;

  /// Rekaman suaranya diambil lewat `asesmen.audioDiagnostik`.
  bool adaAudio;

  String opsiA;

  String opsiB;

  String opsiC;

  String kunciJawaban;

  /// Returns a shallow copy of this [SoalDiagnostik]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SoalDiagnostik copyWith({
    _isc.UuidValue? id,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    bool? adaAudio,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SoalDiagnostik',
      'id': id.toJson(),
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      'adaAudio': adaAudio,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SoalDiagnostik',
      'id': id.toJson(),
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      'adaAudio': adaAudio,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SoalDiagnostikImpl extends SoalDiagnostik {
  _SoalDiagnostikImpl({
    required _isc.UuidValue id,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    required bool adaAudio,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) : super._(
         id: id,
         jenisKompetensiSoal: jenisKompetensiSoal,
         pertanyaanTeks: pertanyaanTeks,
         adaAudio: adaAudio,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
         kunciJawaban: kunciJawaban,
       );

  /// Returns a shallow copy of this [SoalDiagnostik]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SoalDiagnostik copyWith({
    _isc.UuidValue? id,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    bool? adaAudio,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  }) {
    return SoalDiagnostik(
      id: id ?? this.id,
      jenisKompetensiSoal: jenisKompetensiSoal ?? this.jenisKompetensiSoal,
      pertanyaanTeks: pertanyaanTeks ?? this.pertanyaanTeks,
      adaAudio: adaAudio ?? this.adaAudio,
      opsiA: opsiA ?? this.opsiA,
      opsiB: opsiB ?? this.opsiB,
      opsiC: opsiC ?? this.opsiC,
      kunciJawaban: kunciJawaban ?? this.kunciJawaban,
    );
  }
}
