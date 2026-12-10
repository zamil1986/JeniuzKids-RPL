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

abstract class Soal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Soal._({
    this.id,
    this.idBab,
    required this.peruntukanSoal,
    required this.jenisKompetensiSoal,
    required this.pertanyaanTeks,
    this.teksAudioPrompt,
    this.urlAudioPrompt,
    this.urlIlustrasi,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunciJawaban,
  });

  factory Soal({
    _isc.UuidValue? id,
    _isc.UuidValue? idBab,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) = _SoalImpl;

  factory Soal.fromJson(Map<String, dynamic> jsonSerialization) {
    return Soal(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idBab: jsonSerialization['idBab'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      peruntukanSoal: jsonSerialization['peruntukanSoal'] as String,
      jenisKompetensiSoal: jsonSerialization['jenisKompetensiSoal'] as String,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      teksAudioPrompt: jsonSerialization['teksAudioPrompt'] as String?,
      urlAudioPrompt: jsonSerialization['urlAudioPrompt'] as String?,
      urlIlustrasi: jsonSerialization['urlIlustrasi'] as String?,
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
      kunciJawaban: jsonSerialization['kunciJawaban'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue? idBab;

  String peruntukanSoal;

  String jenisKompetensiSoal;

  String pertanyaanTeks;

  String? teksAudioPrompt;

  String? urlAudioPrompt;

  String? urlIlustrasi;

  String opsiA;

  String opsiB;

  String opsiC;

  String kunciJawaban;

  /// Returns a shallow copy of this [Soal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Soal copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idBab = const _isc.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Soal',
      if (id != null) 'id': id?.toJson(),
      if (idBab != null) 'idBab': idBab?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Soal',
      if (id != null) 'id': id?.toJson(),
      if (idBab != null) 'idBab': idBab?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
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

class _SoalImpl extends Soal {
  _SoalImpl({
    _isc.UuidValue? id,
    _isc.UuidValue? idBab,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) : super._(
         id: id,
         idBab: idBab,
         peruntukanSoal: peruntukanSoal,
         jenisKompetensiSoal: jenisKompetensiSoal,
         pertanyaanTeks: pertanyaanTeks,
         teksAudioPrompt: teksAudioPrompt,
         urlAudioPrompt: urlAudioPrompt,
         urlIlustrasi: urlIlustrasi,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
         kunciJawaban: kunciJawaban,
       );

  /// Returns a shallow copy of this [Soal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Soal copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idBab = const _isc.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    Object? teksAudioPrompt = _Undefined,
    Object? urlAudioPrompt = _Undefined,
    Object? urlIlustrasi = _Undefined,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  }) {
    return Soal(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idBab: idBab is _isc.UndefinedSentinel ? this.idBab : idBab,
      peruntukanSoal: peruntukanSoal ?? this.peruntukanSoal,
      jenisKompetensiSoal: jenisKompetensiSoal ?? this.jenisKompetensiSoal,
      pertanyaanTeks: pertanyaanTeks ?? this.pertanyaanTeks,
      teksAudioPrompt: teksAudioPrompt is String?
          ? teksAudioPrompt
          : this.teksAudioPrompt,
      urlAudioPrompt: urlAudioPrompt is String?
          ? urlAudioPrompt
          : this.urlAudioPrompt,
      urlIlustrasi: urlIlustrasi is String? ? urlIlustrasi : this.urlIlustrasi,
      opsiA: opsiA ?? this.opsiA,
      opsiB: opsiB ?? this.opsiB,
      opsiC: opsiC ?? this.opsiC,
      kunciJawaban: kunciJawaban ?? this.kunciJawaban,
    );
  }
}
