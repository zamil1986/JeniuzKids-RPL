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

abstract class RiwayatLatihan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RiwayatLatihan._({
    this.id,
    required this.idPercobaanLokal,
    required this.idSiswa,
    required this.idBab,
    this.idPendamping,
    required this.idPerangkat,
    required this.skorLatihan,
    required this.isTuntas,
    required this.waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) : waktuSinkronServer = waktuSinkronServer ?? DateTime.now();

  factory RiwayatLatihan({
    _isc.UuidValue? id,
    required _isc.UuidValue idPercobaanLokal,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    _isc.UuidValue? idPendamping,
    required String idPerangkat,
    required double skorLatihan,
    required bool isTuntas,
    required DateTime waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) = _RiwayatLatihanImpl;

  factory RiwayatLatihan.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiwayatLatihan(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idPercobaanLokal: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPercobaanLokal'],
      ),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      idPendamping: jsonSerialization['idPendamping'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['idPendamping'],
            ),
      idPerangkat: jsonSerialization['idPerangkat'] as String,
      skorLatihan: (jsonSerialization['skorLatihan'] as num).toDouble(),
      isTuntas: _isc.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      waktuKerjaAsli: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuKerjaAsli'],
      ),
      waktuSinkronServer: jsonSerialization['waktuSinkronServer'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuSinkronServer'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idPercobaanLokal;

  _isc.UuidValue idSiswa;

  _isc.UuidValue idBab;

  _isc.UuidValue? idPendamping;

  String idPerangkat;

  double skorLatihan;

  bool isTuntas;

  DateTime waktuKerjaAsli;

  DateTime waktuSinkronServer;

  /// Returns a shallow copy of this [RiwayatLatihan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RiwayatLatihan copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idPercobaanLokal,
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    _isc.UuidValue? idPendamping = const _isc.$UndefinedUuidValue(),
    String? idPerangkat,
    double? skorLatihan,
    bool? isTuntas,
    DateTime? waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiwayatLatihan',
      if (id != null) 'id': id?.toJson(),
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (idPendamping != null) 'idPendamping': idPendamping?.toJson(),
      'idPerangkat': idPerangkat,
      'skorLatihan': skorLatihan,
      'isTuntas': isTuntas,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
      'waktuSinkronServer': waktuSinkronServer.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiwayatLatihan',
      if (id != null) 'id': id?.toJson(),
      'idPercobaanLokal': idPercobaanLokal.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (idPendamping != null) 'idPendamping': idPendamping?.toJson(),
      'idPerangkat': idPerangkat,
      'skorLatihan': skorLatihan,
      'isTuntas': isTuntas,
      'waktuKerjaAsli': waktuKerjaAsli.toJson(),
      'waktuSinkronServer': waktuSinkronServer.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RiwayatLatihanImpl extends RiwayatLatihan {
  _RiwayatLatihanImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idPercobaanLokal,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    _isc.UuidValue? idPendamping,
    required String idPerangkat,
    required double skorLatihan,
    required bool isTuntas,
    required DateTime waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) : super._(
         id: id,
         idPercobaanLokal: idPercobaanLokal,
         idSiswa: idSiswa,
         idBab: idBab,
         idPendamping: idPendamping,
         idPerangkat: idPerangkat,
         skorLatihan: skorLatihan,
         isTuntas: isTuntas,
         waktuKerjaAsli: waktuKerjaAsli,
         waktuSinkronServer: waktuSinkronServer,
       );

  /// Returns a shallow copy of this [RiwayatLatihan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RiwayatLatihan copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idPercobaanLokal,
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    _isc.UuidValue? idPendamping = const _isc.$UndefinedUuidValue(),
    String? idPerangkat,
    double? skorLatihan,
    bool? isTuntas,
    DateTime? waktuKerjaAsli,
    DateTime? waktuSinkronServer,
  }) {
    return RiwayatLatihan(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      idPendamping: idPendamping is _isc.UndefinedSentinel
          ? this.idPendamping
          : idPendamping,
      idPerangkat: idPerangkat ?? this.idPerangkat,
      skorLatihan: skorLatihan ?? this.skorLatihan,
      isTuntas: isTuntas ?? this.isTuntas,
      waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
      waktuSinkronServer: waktuSinkronServer ?? this.waktuSinkronServer,
    );
  }
}
