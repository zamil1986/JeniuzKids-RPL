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

abstract class StatusBabSiswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StatusBabSiswa._({
    this.id,
    required this.idSiswa,
    required this.idBab,
    this.skorBab,
    this.skorAsesmenTerakhir,
    bool? isTuntas,
    this.sumberTuntas,
    bool? wajibUlangRemedial,
    this.waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) : isTuntas = isTuntas ?? false,
       wajibUlangRemedial = wajibUlangRemedial ?? false,
       diperbaruiPada = diperbaruiPada ?? DateTime.now();

  factory StatusBabSiswa({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) = _StatusBabSiswaImpl;

  factory StatusBabSiswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return StatusBabSiswa(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      skorBab: (jsonSerialization['skorBab'] as num?)?.toDouble(),
      skorAsesmenTerakhir: (jsonSerialization['skorAsesmenTerakhir'] as num?)
          ?.toDouble(),
      isTuntas: jsonSerialization['isTuntas'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      sumberTuntas: jsonSerialization['sumberTuntas'] as String?,
      wajibUlangRemedial: jsonSerialization['wajibUlangRemedial'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['wajibUlangRemedial'],
            ),
      waktuRemedialDitetapkan:
          jsonSerialization['waktuRemedialDitetapkan'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuRemedialDitetapkan'],
            ),
      diperbaruiPada: jsonSerialization['diperbaruiPada'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['diperbaruiPada'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idSiswa;

  _isc.UuidValue idBab;

  double? skorBab;

  double? skorAsesmenTerakhir;

  bool isTuntas;

  String? sumberTuntas;

  bool wajibUlangRemedial;

  DateTime? waktuRemedialDitetapkan;

  DateTime diperbaruiPada;

  /// Returns a shallow copy of this [StatusBabSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StatusBabSiswa copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _isc.$UndefinedDateTime(),
    DateTime? diperbaruiPada,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StatusBabSiswa',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
      'diperbaruiPada': diperbaruiPada.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StatusBabSiswa',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
      'diperbaruiPada': diperbaruiPada.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StatusBabSiswaImpl extends StatusBabSiswa {
  _StatusBabSiswaImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required _isc.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
    DateTime? diperbaruiPada,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         idBab: idBab,
         skorBab: skorBab,
         skorAsesmenTerakhir: skorAsesmenTerakhir,
         isTuntas: isTuntas,
         sumberTuntas: sumberTuntas,
         wajibUlangRemedial: wajibUlangRemedial,
         waktuRemedialDitetapkan: waktuRemedialDitetapkan,
         diperbaruiPada: diperbaruiPada,
       );

  /// Returns a shallow copy of this [StatusBabSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StatusBabSiswa copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    _isc.UuidValue? idBab,
    Object? skorBab = _Undefined,
    Object? skorAsesmenTerakhir = _Undefined,
    bool? isTuntas,
    Object? sumberTuntas = _Undefined,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _isc.$UndefinedDateTime(),
    DateTime? diperbaruiPada,
  }) {
    return StatusBabSiswa(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      skorBab: skorBab is double? ? skorBab : this.skorBab,
      skorAsesmenTerakhir: skorAsesmenTerakhir is double?
          ? skorAsesmenTerakhir
          : this.skorAsesmenTerakhir,
      isTuntas: isTuntas ?? this.isTuntas,
      sumberTuntas: sumberTuntas is String? ? sumberTuntas : this.sumberTuntas,
      wajibUlangRemedial: wajibUlangRemedial ?? this.wajibUlangRemedial,
      waktuRemedialDitetapkan: waktuRemedialDitetapkan is _isc.UndefinedSentinel
          ? this.waktuRemedialDitetapkan
          : waktuRemedialDitetapkan,
      diperbaruiPada: diperbaruiPada ?? this.diperbaruiPada,
    );
  }
}
