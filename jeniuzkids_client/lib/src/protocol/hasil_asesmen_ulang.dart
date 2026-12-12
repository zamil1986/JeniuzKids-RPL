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

abstract class HasilAsesmenUlang
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HasilAsesmenUlang._({
    required this.nilaiTotal,
    required this.keputusanAsesmen,
    required this.idLevelAktifBaru,
    required this.statusBelajarBaru,
    required this.rincianSkorPerBab,
    required this.daftarBabRemedial,
    required this.perluPendampinganKhusus,
  });

  factory HasilAsesmenUlang({
    required double nilaiTotal,
    required String keputusanAsesmen,
    required String idLevelAktifBaru,
    required String statusBelajarBaru,
    required Map<String, double> rincianSkorPerBab,
    required List<_isc.UuidValue> daftarBabRemedial,
    required bool perluPendampinganKhusus,
  }) = _HasilAsesmenUlangImpl;

  factory HasilAsesmenUlang.fromJson(Map<String, dynamic> jsonSerialization) {
    return HasilAsesmenUlang(
      nilaiTotal: (jsonSerialization['nilaiTotal'] as num).toDouble(),
      keputusanAsesmen: jsonSerialization['keputusanAsesmen'] as String,
      idLevelAktifBaru: jsonSerialization['idLevelAktifBaru'] as String,
      statusBelajarBaru: jsonSerialization['statusBelajarBaru'] as String,
      rincianSkorPerBab: _ijo09xsh.Protocol().deserialize<Map<String, double>>(
        jsonSerialization['rincianSkorPerBab'],
      ),
      daftarBabRemedial: _ijo09xsh.Protocol().deserialize<List<_isc.UuidValue>>(
        jsonSerialization['daftarBabRemedial'],
      ),
      perluPendampinganKhusus: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['perluPendampinganKhusus'],
      ),
    );
  }

  double nilaiTotal;

  /// `KeputusanAsesmen.kode`
  String keputusanAsesmen;

  /// `Level.kode` sesudah pengesahan; tetap Level 3 bila LULUS_FASE.
  String idLevelAktifBaru;

  /// `StatusBelajar.kode`
  String statusBelajarBaru;

  /// id bab (UUID string) → skor bab 0–100, semua bab di level yang diuji.
  Map<String, double> rincianSkorPerBab;

  /// Bab yang dipasangi penanda Remedial Bab; kosong bila lulus.
  List<_isc.UuidValue> daftarBabRemedial;

  bool perluPendampinganKhusus;

  /// Returns a shallow copy of this [HasilAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HasilAsesmenUlang copyWith({
    double? nilaiTotal,
    String? keputusanAsesmen,
    String? idLevelAktifBaru,
    String? statusBelajarBaru,
    Map<String, double>? rincianSkorPerBab,
    List<_isc.UuidValue>? daftarBabRemedial,
    bool? perluPendampinganKhusus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HasilAsesmenUlang',
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      'idLevelAktifBaru': idLevelAktifBaru,
      'statusBelajarBaru': statusBelajarBaru,
      'rincianSkorPerBab': rincianSkorPerBab.toJson(),
      'daftarBabRemedial': daftarBabRemedial.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'perluPendampinganKhusus': perluPendampinganKhusus,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HasilAsesmenUlang',
      'nilaiTotal': nilaiTotal,
      'keputusanAsesmen': keputusanAsesmen,
      'idLevelAktifBaru': idLevelAktifBaru,
      'statusBelajarBaru': statusBelajarBaru,
      'rincianSkorPerBab': rincianSkorPerBab.toJson(),
      'daftarBabRemedial': daftarBabRemedial.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'perluPendampinganKhusus': perluPendampinganKhusus,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HasilAsesmenUlangImpl extends HasilAsesmenUlang {
  _HasilAsesmenUlangImpl({
    required double nilaiTotal,
    required String keputusanAsesmen,
    required String idLevelAktifBaru,
    required String statusBelajarBaru,
    required Map<String, double> rincianSkorPerBab,
    required List<_isc.UuidValue> daftarBabRemedial,
    required bool perluPendampinganKhusus,
  }) : super._(
         nilaiTotal: nilaiTotal,
         keputusanAsesmen: keputusanAsesmen,
         idLevelAktifBaru: idLevelAktifBaru,
         statusBelajarBaru: statusBelajarBaru,
         rincianSkorPerBab: rincianSkorPerBab,
         daftarBabRemedial: daftarBabRemedial,
         perluPendampinganKhusus: perluPendampinganKhusus,
       );

  /// Returns a shallow copy of this [HasilAsesmenUlang]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HasilAsesmenUlang copyWith({
    double? nilaiTotal,
    String? keputusanAsesmen,
    String? idLevelAktifBaru,
    String? statusBelajarBaru,
    Map<String, double>? rincianSkorPerBab,
    List<_isc.UuidValue>? daftarBabRemedial,
    bool? perluPendampinganKhusus,
  }) {
    return HasilAsesmenUlang(
      nilaiTotal: nilaiTotal ?? this.nilaiTotal,
      keputusanAsesmen: keputusanAsesmen ?? this.keputusanAsesmen,
      idLevelAktifBaru: idLevelAktifBaru ?? this.idLevelAktifBaru,
      statusBelajarBaru: statusBelajarBaru ?? this.statusBelajarBaru,
      rincianSkorPerBab:
          rincianSkorPerBab ??
          this.rincianSkorPerBab.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      daftarBabRemedial:
          daftarBabRemedial ?? this.daftarBabRemedial.map((e0) => e0).toList(),
      perluPendampinganKhusus:
          perluPendampinganKhusus ?? this.perluPendampinganKhusus,
    );
  }
}
