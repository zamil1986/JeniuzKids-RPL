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
import 'jawaban_sesi.dart' as _ik4bshbc;

abstract class SesiAsesmenUlang
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SesiAsesmenUlang._({
    this.id,
    required this.idSiswa,
    required this.idRombel,
    required this.idLevelDiuji,
    required this.idGuruPembuat,
    required this.token,
    required this.kedaluwarsaPada,
    String? statusSesi,
    this.idPerangkatPengguna,
    this.jawaban,
    this.waktuMulai,
    this.waktuDikirim,
  }) : statusSesi = statusSesi ?? 'MENUNGGU';

  factory SesiAsesmenUlang({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idRombel,
    required String idLevelDiuji,
    required _isc.UuidValue idGuruPembuat,
    required String token,
    required DateTime kedaluwarsaPada,
    String? statusSesi,
    _isc.UuidValue? idPerangkatPengguna,
    List<_ik4bshbc.JawabanSesi>? jawaban,
    DateTime? waktuMulai,
    DateTime? waktuDikirim,
  }) = _SesiAsesmenUlangImpl;

  factory SesiAsesmenUlang.fromJson(Map<String, dynamic> jsonSerialization) {
    return SesiAsesmenUlang(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idRombel: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String,
      idGuruPembuat: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruPembuat'],
      ),
      token: jsonSerialization['token'] as String,
      kedaluwarsaPada: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['kedaluwarsaPada'],
      ),
      statusSesi: jsonSerialization['statusSesi'] as String?,
      idPerangkatPengguna: jsonSerialization['idPerangkatPengguna'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['idPerangkatPengguna'],
            ),
      jawaban: jsonSerialization['jawaban'] == null
          ? null
          : _ijo09xsh.Protocol().deserialize<List<_ik4bshbc.JawabanSesi>>(
              jsonSerialization['jawaban'],
            ),
      waktuMulai: jsonSerialization['waktuMulai'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuMulai'],
            ),
      waktuDikirim: jsonSerialization['waktuDikirim'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuDikirim'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idSiswa;

  _isc.UuidValue idRombel;

  String idLevelDiuji;

  _isc.UuidValue idGuruPembuat;

  String token;

  DateTime kedaluwarsaPada;

  String statusSesi;

  _isc.UuidValue? idPerangkatPengguna;

  List<_ik4bshbc.JawabanSesi>? jawaban;

  DateTime? waktuMulai;

  DateTime? waktuDikirim;

  /// Returns a shallow copy of this [SesiAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SesiAsesmenUlang copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idRombel,
    String? idLevelDiuji,
    _isc.UuidValue? idGuruPembuat,
    String? token,
    DateTime? kedaluwarsaPada,
    String? statusSesi,
    _isc.UuidValue? idPerangkatPengguna = const _isc.$UndefinedUuidValue(),
    List<_ik4bshbc.JawabanSesi>? jawaban =
        const _isc.$UndefinedList<_ik4bshbc.JawabanSesi>(),
    DateTime? waktuMulai = const _isc.$UndefinedDateTime(),
    DateTime? waktuDikirim = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SesiAsesmenUlang',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idRombel': idRombel.toJson(),
      'idLevelDiuji': idLevelDiuji,
      'idGuruPembuat': idGuruPembuat.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      'statusSesi': statusSesi,
      if (idPerangkatPengguna != null)
        'idPerangkatPengguna': idPerangkatPengguna?.toJson(),
      if (jawaban != null)
        'jawaban': jawaban?.toJson(valueToJson: (v) => v.toJson()),
      if (waktuMulai != null) 'waktuMulai': waktuMulai?.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SesiAsesmenUlang',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idRombel': idRombel.toJson(),
      'idLevelDiuji': idLevelDiuji,
      'idGuruPembuat': idGuruPembuat.toJson(),
      'token': token,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      'statusSesi': statusSesi,
      if (idPerangkatPengguna != null)
        'idPerangkatPengguna': idPerangkatPengguna?.toJson(),
      if (jawaban != null)
        'jawaban': jawaban?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (waktuMulai != null) 'waktuMulai': waktuMulai?.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SesiAsesmenUlangImpl extends SesiAsesmenUlang {
  _SesiAsesmenUlangImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idRombel,
    required String idLevelDiuji,
    required _isc.UuidValue idGuruPembuat,
    required String token,
    required DateTime kedaluwarsaPada,
    String? statusSesi,
    _isc.UuidValue? idPerangkatPengguna,
    List<_ik4bshbc.JawabanSesi>? jawaban,
    DateTime? waktuMulai,
    DateTime? waktuDikirim,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         idRombel: idRombel,
         idLevelDiuji: idLevelDiuji,
         idGuruPembuat: idGuruPembuat,
         token: token,
         kedaluwarsaPada: kedaluwarsaPada,
         statusSesi: statusSesi,
         idPerangkatPengguna: idPerangkatPengguna,
         jawaban: jawaban,
         waktuMulai: waktuMulai,
         waktuDikirim: waktuDikirim,
       );

  /// Returns a shallow copy of this [SesiAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SesiAsesmenUlang copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idRombel,
    String? idLevelDiuji,
    _isc.UuidValue? idGuruPembuat,
    String? token,
    DateTime? kedaluwarsaPada,
    String? statusSesi,
    _isc.UuidValue? idPerangkatPengguna = const _isc.$UndefinedUuidValue(),
    List<_ik4bshbc.JawabanSesi>? jawaban =
        const _isc.$UndefinedList<_ik4bshbc.JawabanSesi>(),
    DateTime? waktuMulai = const _isc.$UndefinedDateTime(),
    DateTime? waktuDikirim = const _isc.$UndefinedDateTime(),
  }) {
    return SesiAsesmenUlang(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      idRombel: idRombel ?? this.idRombel,
      idLevelDiuji: idLevelDiuji ?? this.idLevelDiuji,
      idGuruPembuat: idGuruPembuat ?? this.idGuruPembuat,
      token: token ?? this.token,
      kedaluwarsaPada: kedaluwarsaPada ?? this.kedaluwarsaPada,
      statusSesi: statusSesi ?? this.statusSesi,
      idPerangkatPengguna: idPerangkatPengguna is _isc.UndefinedSentinel
          ? this.idPerangkatPengguna
          : idPerangkatPengguna,
      jawaban: jawaban is _isc.UndefinedSentinel
          ? this.jawaban?.map((e0) => e0.copyWith()).toList()
          : jawaban,
      waktuMulai: waktuMulai is _isc.UndefinedSentinel
          ? this.waktuMulai
          : waktuMulai,
      waktuDikirim: waktuDikirim is _isc.UndefinedSentinel
          ? this.waktuDikirim
          : waktuDikirim,
    );
  }
}
