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

abstract class SoalAsesmenUlang
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SoalAsesmenUlang._({
    required this.id,
    required this.idBab,
    required this.nomorUrutBab,
    required this.kategoriKompetensi,
    this.teksBacaan,
    required this.pertanyaanTeks,
    this.teksAudioPrompt,
    this.urlAudioPrompt,
    this.urlIlustrasi,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
  });

  factory SoalAsesmenUlang({
    required _isc.UuidValue id,
    required _isc.UuidValue idBab,
    required int nomorUrutBab,
    required String kategoriKompetensi,
    String? teksBacaan,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
  }) = _SoalAsesmenUlangImpl;

  factory SoalAsesmenUlang.fromJson(Map<String, dynamic> jsonSerialization) {
    return SoalAsesmenUlang(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      teksBacaan: jsonSerialization['teksBacaan'] as String?,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      teksAudioPrompt: jsonSerialization['teksAudioPrompt'] as String?,
      urlAudioPrompt: jsonSerialization['urlAudioPrompt'] as String?,
      urlIlustrasi: jsonSerialization['urlIlustrasi'] as String?,
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue idBab;

  int nomorUrutBab;

  String kategoriKompetensi;

  /// Teks bacaan bab, hanya untuk soal `PEMAHAMAN_ISI`. Soal lain `null`,
  /// karena bacaan babnya bisa memuat jawabannya.
  String? teksBacaan;

  String pertanyaanTeks;

  String? teksAudioPrompt;

  String? urlAudioPrompt;

  String? urlIlustrasi;

  String opsiA;

  String opsiB;

  String opsiC;

  /// Returns a shallow copy of this [SoalAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SoalAsesmenUlang copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? idBab,
    int? nomorUrutBab,
    String? kategoriKompetensi,
    String? teksBacaan,
    String? pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    String? opsiA,
    String? opsiB,
    String? opsiC,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SoalAsesmenUlang',
      'id': id.toJson(),
      'idBab': idBab.toJson(),
      'nomorUrutBab': nomorUrutBab,
      'kategoriKompetensi': kategoriKompetensi,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SoalAsesmenUlang',
      'id': id.toJson(),
      'idBab': idBab.toJson(),
      'nomorUrutBab': nomorUrutBab,
      'kategoriKompetensi': kategoriKompetensi,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (urlAudioPrompt != null) 'urlAudioPrompt': urlAudioPrompt,
      if (urlIlustrasi != null) 'urlIlustrasi': urlIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SoalAsesmenUlangImpl extends SoalAsesmenUlang {
  _SoalAsesmenUlangImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue idBab,
    required int nomorUrutBab,
    required String kategoriKompetensi,
    String? teksBacaan,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? urlAudioPrompt,
    String? urlIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
  }) : super._(
         id: id,
         idBab: idBab,
         nomorUrutBab: nomorUrutBab,
         kategoriKompetensi: kategoriKompetensi,
         teksBacaan: teksBacaan,
         pertanyaanTeks: pertanyaanTeks,
         teksAudioPrompt: teksAudioPrompt,
         urlAudioPrompt: urlAudioPrompt,
         urlIlustrasi: urlIlustrasi,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
       );

  /// Returns a shallow copy of this [SoalAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SoalAsesmenUlang copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? idBab,
    int? nomorUrutBab,
    String? kategoriKompetensi,
    Object? teksBacaan = _Undefined,
    String? pertanyaanTeks,
    Object? teksAudioPrompt = _Undefined,
    Object? urlAudioPrompt = _Undefined,
    Object? urlIlustrasi = _Undefined,
    String? opsiA,
    String? opsiB,
    String? opsiC,
  }) {
    return SoalAsesmenUlang(
      id: id ?? this.id,
      idBab: idBab ?? this.idBab,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      teksBacaan: teksBacaan is String? ? teksBacaan : this.teksBacaan,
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
    );
  }
}
