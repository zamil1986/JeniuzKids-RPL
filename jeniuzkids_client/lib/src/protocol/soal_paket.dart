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

abstract class SoalPaket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SoalPaket._({
    required this.id,
    required this.jenisKompetensiSoal,
    required this.pertanyaanTeks,
    this.teksAudioPrompt,
    this.berkasAudio,
    this.berkasIlustrasi,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunciJawaban,
  });

  factory SoalPaket({
    required _isc.UuidValue id,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? berkasAudio,
    String? berkasIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) = _SoalPaketImpl;

  factory SoalPaket.fromJson(Map<String, dynamic> jsonSerialization) {
    return SoalPaket(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      jenisKompetensiSoal: jsonSerialization['jenisKompetensiSoal'] as String,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      teksAudioPrompt: jsonSerialization['teksAudioPrompt'] as String?,
      berkasAudio: jsonSerialization['berkasAudio'] as String?,
      berkasIlustrasi: jsonSerialization['berkasIlustrasi'] as String?,
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
      kunciJawaban: jsonSerialization['kunciJawaban'] as String,
    );
  }

  _isc.UuidValue id;

  String jenisKompetensiSoal;

  String pertanyaanTeks;

  String? teksAudioPrompt;

  /// Nama berkas di folder paket; kosong bila soal tidak punya audio.
  String? berkasAudio;

  /// Nama berkas di folder paket; kosong bila soal tidak punya ilustrasi.
  String? berkasIlustrasi;

  String opsiA;

  String opsiB;

  String opsiC;

  String kunciJawaban;

  /// Returns a shallow copy of this [SoalPaket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SoalPaket copyWith({
    _isc.UuidValue? id,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    String? teksAudioPrompt,
    String? berkasAudio,
    String? berkasIlustrasi,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SoalPaket',
      'id': id.toJson(),
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (berkasAudio != null) 'berkasAudio': berkasAudio,
      if (berkasIlustrasi != null) 'berkasIlustrasi': berkasIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SoalPaket',
      'id': id.toJson(),
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (berkasAudio != null) 'berkasAudio': berkasAudio,
      if (berkasIlustrasi != null) 'berkasIlustrasi': berkasIlustrasi,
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

class _Undefined {}

class _SoalPaketImpl extends SoalPaket {
  _SoalPaketImpl({
    required _isc.UuidValue id,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? berkasAudio,
    String? berkasIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) : super._(
         id: id,
         jenisKompetensiSoal: jenisKompetensiSoal,
         pertanyaanTeks: pertanyaanTeks,
         teksAudioPrompt: teksAudioPrompt,
         berkasAudio: berkasAudio,
         berkasIlustrasi: berkasIlustrasi,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
         kunciJawaban: kunciJawaban,
       );

  /// Returns a shallow copy of this [SoalPaket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SoalPaket copyWith({
    _isc.UuidValue? id,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    Object? teksAudioPrompt = _Undefined,
    Object? berkasAudio = _Undefined,
    Object? berkasIlustrasi = _Undefined,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  }) {
    return SoalPaket(
      id: id ?? this.id,
      jenisKompetensiSoal: jenisKompetensiSoal ?? this.jenisKompetensiSoal,
      pertanyaanTeks: pertanyaanTeks ?? this.pertanyaanTeks,
      teksAudioPrompt: teksAudioPrompt is String?
          ? teksAudioPrompt
          : this.teksAudioPrompt,
      berkasAudio: berkasAudio is String? ? berkasAudio : this.berkasAudio,
      berkasIlustrasi: berkasIlustrasi is String?
          ? berkasIlustrasi
          : this.berkasIlustrasi,
      opsiA: opsiA ?? this.opsiA,
      opsiB: opsiB ?? this.opsiB,
      opsiC: opsiC ?? this.opsiC,
      kunciJawaban: kunciJawaban ?? this.kunciJawaban,
    );
  }
}
