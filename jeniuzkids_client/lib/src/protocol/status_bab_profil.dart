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

abstract class StatusBabProfil
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StatusBabProfil._({
    required this.idBab,
    this.skorBab,
    this.skorAsesmenTerakhir,
    required this.isTuntas,
    this.sumberTuntas,
    required this.wajibUlangRemedial,
    this.waktuRemedialDitetapkan,
  });

  factory StatusBabProfil({
    required _isc.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    required bool isTuntas,
    String? sumberTuntas,
    required bool wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
  }) = _StatusBabProfilImpl;

  factory StatusBabProfil.fromJson(Map<String, dynamic> jsonSerialization) {
    return StatusBabProfil(
      idBab: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idBab']),
      skorBab: (jsonSerialization['skorBab'] as num?)?.toDouble(),
      skorAsesmenTerakhir: (jsonSerialization['skorAsesmenTerakhir'] as num?)
          ?.toDouble(),
      isTuntas: _isc.BoolJsonExtension.fromJson(jsonSerialization['isTuntas']),
      sumberTuntas: jsonSerialization['sumberTuntas'] as String?,
      wajibUlangRemedial: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['wajibUlangRemedial'],
      ),
      waktuRemedialDitetapkan:
          jsonSerialization['waktuRemedialDitetapkan'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuRemedialDitetapkan'],
            ),
    );
  }

  _isc.UuidValue idBab;

  double? skorBab;

  double? skorAsesmenTerakhir;

  bool isTuntas;

  /// `SumberTuntas.kode`; terisi tepat ketika [isTuntas].
  String? sumberTuntas;

  bool wajibUlangRemedial;

  /// Terisi tepat ketika [wajibUlangRemedial].
  DateTime? waktuRemedialDitetapkan;

  /// Returns a shallow copy of this [StatusBabProfil]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StatusBabProfil copyWith({
    _isc.UuidValue? idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    bool? isTuntas,
    String? sumberTuntas,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StatusBabProfil',
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StatusBabProfil',
      'idBab': idBab.toJson(),
      if (skorBab != null) 'skorBab': skorBab,
      if (skorAsesmenTerakhir != null)
        'skorAsesmenTerakhir': skorAsesmenTerakhir,
      'isTuntas': isTuntas,
      if (sumberTuntas != null) 'sumberTuntas': sumberTuntas,
      'wajibUlangRemedial': wajibUlangRemedial,
      if (waktuRemedialDitetapkan != null)
        'waktuRemedialDitetapkan': waktuRemedialDitetapkan?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StatusBabProfilImpl extends StatusBabProfil {
  _StatusBabProfilImpl({
    required _isc.UuidValue idBab,
    double? skorBab,
    double? skorAsesmenTerakhir,
    required bool isTuntas,
    String? sumberTuntas,
    required bool wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan,
  }) : super._(
         idBab: idBab,
         skorBab: skorBab,
         skorAsesmenTerakhir: skorAsesmenTerakhir,
         isTuntas: isTuntas,
         sumberTuntas: sumberTuntas,
         wajibUlangRemedial: wajibUlangRemedial,
         waktuRemedialDitetapkan: waktuRemedialDitetapkan,
       );

  /// Returns a shallow copy of this [StatusBabProfil]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StatusBabProfil copyWith({
    _isc.UuidValue? idBab,
    Object? skorBab = _Undefined,
    Object? skorAsesmenTerakhir = _Undefined,
    bool? isTuntas,
    Object? sumberTuntas = _Undefined,
    bool? wajibUlangRemedial,
    DateTime? waktuRemedialDitetapkan = const _isc.$UndefinedDateTime(),
  }) {
    return StatusBabProfil(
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
    );
  }
}
