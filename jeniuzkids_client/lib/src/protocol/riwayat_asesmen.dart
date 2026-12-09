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

abstract class RiwayatAsesmen
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RiwayatAsesmen._({
    this.id,
    required this.idSiswa,
    required this.jenisAsesmen,
    this.idSesi,
    this.idLevelDiuji,
    this.idLevelRekomendasi,
    this.idLevelHasil,
    required this.idGuruPenguji,
    this.skorObservasiLisan,
    this.skorDiagnostik,
    this.rincianSkorPerBab,
    required this.nilaiTotal,
    required this.keputusanAsesmen,
    this.catatanPedagogisGuru,
    required this.waktuMulai,
    DateTime? waktuPengesahan,
  }) : waktuPengesahan = waktuPengesahan ?? DateTime.now();

  factory RiwayatAsesmen({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required String jenisAsesmen,
    _isc.UuidValue? idSesi,
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    required _isc.UuidValue idGuruPenguji,
    Map<String, double>? skorObservasiLisan,
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab,
    required double nilaiTotal,
    required String keputusanAsesmen,
    String? catatanPedagogisGuru,
    required DateTime waktuMulai,
    DateTime? waktuPengesahan,
  }) = _RiwayatAsesmenImpl;

  factory RiwayatAsesmen.fromJson(Map<String, dynamic> jsonSerialization) {
    return RiwayatAsesmen(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      jenisAsesmen: jsonSerialization['jenisAsesmen'] as String,
      idSesi: jsonSerialization['idSesi'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idSesi']),
      idLevelDiuji: jsonSerialization['idLevelDiuji'] as String?,
      idLevelRekomendasi: jsonSerialization['idLevelRekomendasi'] as String?,
      idLevelHasil: jsonSerialization['idLevelHasil'] as String?,
      idGuruPenguji: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruPenguji'],
      ),
      skorObservasiLisan: jsonSerialization['skorObservasiLisan'] == null
          ? null
          : _ijo09xsh.Protocol().deserialize<Map<String, double>>(
              jsonSerialization['skorObservasiLisan'],
            ),
      skorDiagnostik: (jsonSerialization['skorDiagnostik'] as num?)?.toDouble(),
      rincianSkorPerBab: jsonSerialization['rincianSkorPerBab'] == null
          ? null
          : _ijo09xsh.Protocol().deserialize<Map<String, double>>(
              jsonSerialization['rincianSkorPerBab'],
            ),
      nilaiTotal: (jsonSerialization['nilaiTotal'] as num).toDouble(),
      keputusanAsesmen: jsonSerialization['keputusanAsesmen'] as String,
      catatanPedagogisGuru:
          jsonSerialization['catatanPedagogisGuru'] as String?,
      waktuMulai: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['waktuMulai'],
      ),
      waktuPengesahan: jsonSerialization['waktuPengesahan'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuPengesahan'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idSiswa;

  String jenisAsesmen;

  _isc.UuidValue? idSesi;

  String? idLevelDiuji;

  String? idLevelRekomendasi;

  String? idLevelHasil;

  _isc.UuidValue idGuruPenguji;

  Map<String, double>? skorObservasiLisan;

  double? skorDiagnostik;

  Map<String, double>? rincianSkorPerBab;

  double nilaiTotal;

  String keputusanAsesmen;

  String? catatanPedagogisGuru;

  DateTime waktuMulai;

  DateTime waktuPengesahan;

  /// Returns a shallow copy of this [RiwayatAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RiwayatAsesmen copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? jenisAsesmen,
    _isc.UuidValue? idSesi = const _isc.$UndefinedUuidValue(),
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    _isc.UuidValue? idGuruPenguji,
    Map<String, double>? skorObservasiLisan =
        const _isc.$UndefinedMap<String, double>(),
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab =
        const _isc.$UndefinedMap<String, double>(),
    double? nilaiTotal,
    String? keputusanAsesmen,
    String? catatanPedagogisGuru,
    DateTime? waktuMulai,
    DateTime? waktuPengesahan,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RiwayatAsesmen',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisAsesmen': jenisAsesmen,
      if (idSesi != null) 'idSesi': idSesi?.toJson(),
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelRekomendasi != null) 'idLevelRekomendasi': idLevelRekomendasi,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'idGuruPenguji': idGuruPenguji.toJson(),
      if (skorObservasiLisan != null)
        'skorObservasiLisan': skorObservasiLisan?.toJson(),
      if (skorDiagnostik != null) 'skorDiagnostik': skorDiagnostik,
      if (rincianSkorPerBab != null)
        'rincianSkorPerBab': rincianSkorPerBab?.toJson(),
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      if (catatanPedagogisGuru != null)
        'catatanPedagogisGuru': catatanPedagogisGuru,
      'waktuMulai': waktuMulai.toJson(),
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RiwayatAsesmen',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisAsesmen': jenisAsesmen,
      if (idSesi != null) 'idSesi': idSesi?.toJson(),
      if (idLevelDiuji != null) 'idLevelDiuji': idLevelDiuji,
      if (idLevelRekomendasi != null) 'idLevelRekomendasi': idLevelRekomendasi,
      if (idLevelHasil != null) 'idLevelHasil': idLevelHasil,
      'idGuruPenguji': idGuruPenguji.toJson(),
      if (skorObservasiLisan != null)
        'skorObservasiLisan': skorObservasiLisan?.toJson(),
      if (skorDiagnostik != null) 'skorDiagnostik': skorDiagnostik,
      if (rincianSkorPerBab != null)
        'rincianSkorPerBab': rincianSkorPerBab?.toJson(),
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      if (catatanPedagogisGuru != null)
        'catatanPedagogisGuru': catatanPedagogisGuru,
      'waktuMulai': waktuMulai.toJson(),
      'waktuPengesahan': waktuPengesahan.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RiwayatAsesmenImpl extends RiwayatAsesmen {
  _RiwayatAsesmenImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required String jenisAsesmen,
    _isc.UuidValue? idSesi,
    String? idLevelDiuji,
    String? idLevelRekomendasi,
    String? idLevelHasil,
    required _isc.UuidValue idGuruPenguji,
    Map<String, double>? skorObservasiLisan,
    double? skorDiagnostik,
    Map<String, double>? rincianSkorPerBab,
    required double nilaiTotal,
    required String keputusanAsesmen,
    String? catatanPedagogisGuru,
    required DateTime waktuMulai,
    DateTime? waktuPengesahan,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         jenisAsesmen: jenisAsesmen,
         idSesi: idSesi,
         idLevelDiuji: idLevelDiuji,
         idLevelRekomendasi: idLevelRekomendasi,
         idLevelHasil: idLevelHasil,
         idGuruPenguji: idGuruPenguji,
         skorObservasiLisan: skorObservasiLisan,
         skorDiagnostik: skorDiagnostik,
         rincianSkorPerBab: rincianSkorPerBab,
         nilaiTotal: nilaiTotal,
         keputusanAsesmen: keputusanAsesmen,
         catatanPedagogisGuru: catatanPedagogisGuru,
         waktuMulai: waktuMulai,
         waktuPengesahan: waktuPengesahan,
       );

  /// Returns a shallow copy of this [RiwayatAsesmen]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RiwayatAsesmen copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? jenisAsesmen,
    _isc.UuidValue? idSesi = const _isc.$UndefinedUuidValue(),
    Object? idLevelDiuji = _Undefined,
    Object? idLevelRekomendasi = _Undefined,
    Object? idLevelHasil = _Undefined,
    _isc.UuidValue? idGuruPenguji,
    Map<String, double>? skorObservasiLisan =
        const _isc.$UndefinedMap<String, double>(),
    Object? skorDiagnostik = _Undefined,
    Map<String, double>? rincianSkorPerBab =
        const _isc.$UndefinedMap<String, double>(),
    double? nilaiTotal,
    String? keputusanAsesmen,
    Object? catatanPedagogisGuru = _Undefined,
    DateTime? waktuMulai,
    DateTime? waktuPengesahan,
  }) {
    return RiwayatAsesmen(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      jenisAsesmen: jenisAsesmen ?? this.jenisAsesmen,
      idSesi: idSesi is _isc.UndefinedSentinel ? this.idSesi : idSesi,
      idLevelDiuji: idLevelDiuji is String? ? idLevelDiuji : this.idLevelDiuji,
      idLevelRekomendasi: idLevelRekomendasi is String?
          ? idLevelRekomendasi
          : this.idLevelRekomendasi,
      idLevelHasil: idLevelHasil is String? ? idLevelHasil : this.idLevelHasil,
      idGuruPenguji: idGuruPenguji ?? this.idGuruPenguji,
      skorObservasiLisan: skorObservasiLisan is _isc.UndefinedSentinel
          ? this.skorObservasiLisan?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : skorObservasiLisan,
      skorDiagnostik: skorDiagnostik is double?
          ? skorDiagnostik
          : this.skorDiagnostik,
      rincianSkorPerBab: rincianSkorPerBab is _isc.UndefinedSentinel
          ? this.rincianSkorPerBab?.map(
              (
                key0,
                value0,
              ) => MapEntry(
                key0,
                value0,
              ),
            )
          : rincianSkorPerBab,
      nilaiTotal: nilaiTotal ?? this.nilaiTotal,
      keputusanAsesmen: keputusanAsesmen ?? this.keputusanAsesmen,
      catatanPedagogisGuru: catatanPedagogisGuru is String?
          ? catatanPedagogisGuru
          : this.catatanPedagogisGuru,
      waktuMulai: waktuMulai ?? this.waktuMulai,
      waktuPengesahan: waktuPengesahan ?? this.waktuPengesahan,
    );
  }
}
