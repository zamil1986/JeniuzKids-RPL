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

/// Isian formulir satu soal bab (`materiPaket.simpanBab`, `simpanSoal`).
/// Memuat kunci jawaban, jadi hanya untuk Guru Kelas.
abstract class IsianSoal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IsianSoal._({
    this.id,
    required this.peruntukanSoal,
    required this.jenisKompetensiSoal,
    required this.pertanyaanTeks,
    this.teksAudioPrompt,
    this.kunciAudio,
    this.kunciIlustrasi,
    required this.opsiA,
    required this.opsiB,
    required this.opsiC,
    required this.kunciJawaban,
  });

  factory IsianSoal({
    _isc.UuidValue? id,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? kunciAudio,
    String? kunciIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) = _IsianSoalImpl;

  factory IsianSoal.fromJson(Map<String, dynamic> jsonSerialization) {
    return IsianSoal(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      peruntukanSoal: jsonSerialization['peruntukanSoal'] as String,
      jenisKompetensiSoal: jsonSerialization['jenisKompetensiSoal'] as String,
      pertanyaanTeks: jsonSerialization['pertanyaanTeks'] as String,
      teksAudioPrompt: jsonSerialization['teksAudioPrompt'] as String?,
      kunciAudio: jsonSerialization['kunciAudio'] as String?,
      kunciIlustrasi: jsonSerialization['kunciIlustrasi'] as String?,
      opsiA: jsonSerialization['opsiA'] as String,
      opsiB: jsonSerialization['opsiB'] as String,
      opsiC: jsonSerialization['opsiC'] as String,
      kunciJawaban: jsonSerialization['kunciJawaban'] as String,
    );
  }

  /// `null` = soal baru.
  _isc.UuidValue? id;

  /// `PeruntukanSoal.kode`: `LATIHAN_BAB` atau `ASESMEN_ULANG`.
  String peruntukanSoal;

  /// `JenisKompetensiSoal.kode`.
  String jenisKompetensiSoal;

  String pertanyaanTeks;

  String? teksAudioPrompt;

  /// Kunci storage dari `materiPaket.unggahBerkasSoal`.
  String? kunciAudio;

  String? kunciIlustrasi;

  String opsiA;

  String opsiB;

  String opsiC;

  /// `A`, `B`, atau `C`.
  String kunciJawaban;

  /// Returns a shallow copy of this [IsianSoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IsianSoal copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    String? teksAudioPrompt,
    String? kunciAudio,
    String? kunciIlustrasi,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IsianSoal',
      if (id != null) 'id': id?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (kunciAudio != null) 'kunciAudio': kunciAudio,
      if (kunciIlustrasi != null) 'kunciIlustrasi': kunciIlustrasi,
      'opsiA': opsiA,
      'opsiB': opsiB,
      'opsiC': opsiC,
      'kunciJawaban': kunciJawaban,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IsianSoal',
      if (id != null) 'id': id?.toJson(),
      'peruntukanSoal': peruntukanSoal,
      'jenisKompetensiSoal': jenisKompetensiSoal,
      'pertanyaanTeks': pertanyaanTeks,
      if (teksAudioPrompt != null) 'teksAudioPrompt': teksAudioPrompt,
      if (kunciAudio != null) 'kunciAudio': kunciAudio,
      if (kunciIlustrasi != null) 'kunciIlustrasi': kunciIlustrasi,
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

class _IsianSoalImpl extends IsianSoal {
  _IsianSoalImpl({
    _isc.UuidValue? id,
    required String peruntukanSoal,
    required String jenisKompetensiSoal,
    required String pertanyaanTeks,
    String? teksAudioPrompt,
    String? kunciAudio,
    String? kunciIlustrasi,
    required String opsiA,
    required String opsiB,
    required String opsiC,
    required String kunciJawaban,
  }) : super._(
         id: id,
         peruntukanSoal: peruntukanSoal,
         jenisKompetensiSoal: jenisKompetensiSoal,
         pertanyaanTeks: pertanyaanTeks,
         teksAudioPrompt: teksAudioPrompt,
         kunciAudio: kunciAudio,
         kunciIlustrasi: kunciIlustrasi,
         opsiA: opsiA,
         opsiB: opsiB,
         opsiC: opsiC,
         kunciJawaban: kunciJawaban,
       );

  /// Returns a shallow copy of this [IsianSoal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IsianSoal copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? peruntukanSoal,
    String? jenisKompetensiSoal,
    String? pertanyaanTeks,
    Object? teksAudioPrompt = _Undefined,
    Object? kunciAudio = _Undefined,
    Object? kunciIlustrasi = _Undefined,
    String? opsiA,
    String? opsiB,
    String? opsiC,
    String? kunciJawaban,
  }) {
    return IsianSoal(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      peruntukanSoal: peruntukanSoal ?? this.peruntukanSoal,
      jenisKompetensiSoal: jenisKompetensiSoal ?? this.jenisKompetensiSoal,
      pertanyaanTeks: pertanyaanTeks ?? this.pertanyaanTeks,
      teksAudioPrompt: teksAudioPrompt is String?
          ? teksAudioPrompt
          : this.teksAudioPrompt,
      kunciAudio: kunciAudio is String? ? kunciAudio : this.kunciAudio,
      kunciIlustrasi: kunciIlustrasi is String?
          ? kunciIlustrasi
          : this.kunciIlustrasi,
      opsiA: opsiA ?? this.opsiA,
      opsiB: opsiB ?? this.opsiB,
      opsiC: opsiC ?? this.opsiC,
      kunciJawaban: kunciJawaban ?? this.kunciJawaban,
    );
  }
}
