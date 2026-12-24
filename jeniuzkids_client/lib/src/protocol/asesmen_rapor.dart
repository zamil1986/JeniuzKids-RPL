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

abstract class AsesmenRapor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AsesmenRapor._({
    required this.jenisAsesmen,
    required this.keputusanAsesmen,
    this.idLevelDiuji,
    this.idLevelHasil,
    required this.nilaiTotal,
    this.catatanPedagogis,
    required this.waktuPengesahan,
  });

  factory AsesmenRapor({
    required String jenisAsesmen,
    required String keputusanAsesmen,
    String? idLevelDiuji,
    String? idLevelHasil,
    required double nilaiTotal,
    String? catatanPedagogis,
    required DateTime waktuPengesahan,
  }) = _AsesmenRaporImpl;

  factory AsesmenRapor.fromJson(Map<String, dynamic> jsonSerialization) {
    return AsesmenRapor(
      jenisAsesmen: jsonSerialization['jenisAsesmen'] as String,
      keputusanAsesmen: jsonSerialization['keputusanAsesmen'] as String,
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String?,
      idLevelHasil: jsonSerialization['idLevelHasil'] as String?,
      nilaiTotal: (jsonSerialization['nilaiTotal'] as num).toDouble(),
      catatanPedagogis: jsonSerialization['catatanPedagogis'] as String?,
      waktuPengesahan: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuPengesahan'],
      ),
    );
  }

  /// ASESMEN_AWAL atau ASESMEN_ULANG.
  String jenisAsesmen;

  /// `KeputusanAsesmen.kode`.
  String keputusanAsesmen;

  /// Level yang diuji (asesmen ulang); kosong untuk asesmen awal.
  String? idLevelDiuji;

  /// Level sesudah asesmen; kosong bila Lulus Fase.
  String? idLevelHasil;

  double nilaiTotal;

  /// Kosong bila guru tidak menulis catatan, atau sesudah anonimisasi.
  String? catatanPedagogis;

  DateTime waktuPengesahan;

  /// Returns a shallow copy of this [AsesmenRapor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AsesmenRapor copyWith({
    String? jenisAsesmen,
    String? keputusanAsesmen,
    String? idLevelDiuji,
    String? idLevelHasil,
    double? nilaiTotal,
    String? catatanPedagogis,
    DateTime? waktuPengesahan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AsesmenRapor',
      'jenisAsesmen': jenisAsesmen,
      'keputusanAsesmen': keputusanAsesmen,
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'nilaiTotal': nilaiTotal,
      if (catatanPedagogis != null) 'catatanPedagogis': catatanPedagogis,
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AsesmenRapor',
      'jenisAsesmen': jenisAsesmen,
      'keputusanAsesmen': keputusanAsesmen,
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'nilaiTotal': nilaiTotal,
      if (catatanPedagogis != null) 'catatanPedagogis': catatanPedagogis,
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AsesmenRaporImpl extends AsesmenRapor {
  _AsesmenRaporImpl({
    required String jenisAsesmen,
    required String keputusanAsesmen,
    String? idLevelDiuji,
    String? idLevelHasil,
    required double nilaiTotal,
    String? catatanPedagogis,
    required DateTime waktuPengesahan,
  }) : super._(
         jenisAsesmen: jenisAsesmen,
         keputusanAsesmen: keputusanAsesmen,
         idLevelDiuji: idLevelDiuji,
         idLevelHasil: idLevelHasil,
         nilaiTotal: nilaiTotal,
         catatanPedagogis: catatanPedagogis,
         waktuPengesahan: waktuPengesahan,
       );

  /// Returns a shallow copy of this [AsesmenRapor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AsesmenRapor copyWith({
    String? jenisAsesmen,
    String? keputusanAsesmen,
    Object? idLevelDiuji = _Undefined,
    Object? idLevelHasil = _Undefined,
    double? nilaiTotal,
    Object? catatanPedagogis = _Undefined,
    DateTime? waktuPengesahan,
  }) {
    return AsesmenRapor(
      jenisAsesmen: jenisAsesmen ?? this.jenisAsesmen,
      keputusanAsesmen: keputusanAsesmen ?? this.keputusanAsesmen,
      idLevelDiuji: idLevelDiuji is String? ? idLevelDiuji : this.idLevelDiuji,
      idLevelHasil: idLevelHasil is String? ? idLevelHasil : this.idLevelHasil,
      nilaiTotal: nilaiTotal ?? this.nilaiTotal,
      catatanPedagogis: catatanPedagogis is String?
          ? catatanPedagogis
          : this.catatanPedagogis,
      waktuPengesahan: waktuPengesahan ?? this.waktuPengesahan,
    );
  }
}
