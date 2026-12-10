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
import 'skor_bab_sesi.dart' as _in9ap628;

abstract class TinjauanSesiAsesmen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TinjauanSesiAsesmen._({
    required this.idSesi,
    required this.idSiswa,
    required this.namaPanggilan,
    required this.idLevelDiuji,
    required this.statusSesi,
    required this.kedaluwarsaPada,
    this.waktuDikirim,
    required this.skorPerBab,
  });

  factory TinjauanSesiAsesmen({
    required _isc.UuidValue idSesi,
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String idLevelDiuji,
    required String statusSesi,
    required DateTime kedaluwarsaPada,
    DateTime? waktuDikirim,
    required List<_in9ap628.SkorBabSesi> skorPerBab,
  }) = _TinjauanSesiAsesmenImpl;

  factory TinjauanSesiAsesmen.fromJson(Map<String, dynamic> jsonSerialization) {
    return TinjauanSesiAsesmen(
      idSesi: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String,
      statusSesi: jsonSerialization['statusSesi'] as String,
      kedaluwarsaPada: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['kedaluwarsaPada'],
      ),
      waktuDikirim: jsonSerialization['waktuDikirim'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuDikirim'],
            ),
      skorPerBab: _ijo09xsh.Protocol().deserialize<List<_in9ap628.SkorBabSesi>>(
        jsonSerialization['skorPerBab'],
      ),
    );
  }

  _isc.UuidValue idSesi;

  _isc.UuidValue idSiswa;

  String namaPanggilan;

  String idLevelDiuji;

  String statusSesi;

  DateTime kedaluwarsaPada;

  DateTime? waktuDikirim;

  List<_in9ap628.SkorBabSesi> skorPerBab;

  /// Returns a shallow copy of this [TinjauanSesiAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TinjauanSesiAsesmen copyWith({
    _isc.UuidValue? idSesi,
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? idLevelDiuji,
    String? statusSesi,
    DateTime? kedaluwarsaPada,
    DateTime? waktuDikirim = const _isc.$UndefinedDateTime(),
    List<_in9ap628.SkorBabSesi>? skorPerBab,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TinjauanSesiAsesmen',
      'idSesi': idSesi.toJson(),
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'idLevelDiuji': idLevelDiuji,
      'statusSesi': statusSesi,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
      'skorPerBab': skorPerBab.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TinjauanSesiAsesmen',
      'idSesi': idSesi.toJson(),
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'idLevelDiuji': idLevelDiuji,
      'statusSesi': statusSesi,
      'kedaluwarsaPada': kedaluwarsaPada.toJson(),
      if (waktuDikirim != null) 'waktuDikirim': waktuDikirim?.toJson(),
      'skorPerBab': skorPerBab.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TinjauanSesiAsesmenImpl extends TinjauanSesiAsesmen {
  _TinjauanSesiAsesmenImpl({
    required _isc.UuidValue idSesi,
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String idLevelDiuji,
    required String statusSesi,
    required DateTime kedaluwarsaPada,
    DateTime? waktuDikirim,
    required List<_in9ap628.SkorBabSesi> skorPerBab,
  }) : super._(
         idSesi: idSesi,
         idSiswa: idSiswa,
         namaPanggilan: namaPanggilan,
         idLevelDiuji: idLevelDiuji,
         statusSesi: statusSesi,
         kedaluwarsaPada: kedaluwarsaPada,
         waktuDikirim: waktuDikirim,
         skorPerBab: skorPerBab,
       );

  /// Returns a shallow copy of this [TinjauanSesiAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TinjauanSesiAsesmen copyWith({
    _isc.UuidValue? idSesi,
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? idLevelDiuji,
    String? statusSesi,
    DateTime? kedaluwarsaPada,
    DateTime? waktuDikirim = const _isc.$UndefinedDateTime(),
    List<_in9ap628.SkorBabSesi>? skorPerBab,
  }) {
    return TinjauanSesiAsesmen(
      idSesi: idSesi ?? this.idSesi,
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      idLevelDiuji: idLevelDiuji ?? this.idLevelDiuji,
      statusSesi: statusSesi ?? this.statusSesi,
      kedaluwarsaPada: kedaluwarsaPada ?? this.kedaluwarsaPada,
      waktuDikirim: waktuDikirim is _isc.UndefinedSentinel
          ? this.waktuDikirim
          : waktuDikirim,
      skorPerBab:
          skorPerBab ?? this.skorPerBab.map((e0) => e0.copyWith()).toList(),
    );
  }
}
