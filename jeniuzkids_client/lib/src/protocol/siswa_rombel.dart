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
import 'sesi_asesmen_ringkas.dart' as _i5v1adcc;
import 'sinkron_perangkat.dart' as _iamy36xm;

abstract class SiswaRombel
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SiswaRombel._({
    required this.id,
    required this.idRombel,
    required this.nisnLokal,
    required this.namaLengkap,
    required this.namaPanggilan,
    this.idLevelAktif,
    required this.statusBelajar,
    required this.persentaseProgres,
    required this.perluPendampinganKhusus,
    required this.statusKeanggotaan,
    required this.sudahDianonimkan,
    this.namaWali,
    this.sesiAsesmenTerakhir,
    required this.nomorBabRemedial,
    required this.sinkronPerangkat,
  });

  factory SiswaRombel({
    required _isc.UuidValue id,
    required _isc.UuidValue idRombel,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required bool perluPendampinganKhusus,
    required String statusKeanggotaan,
    required bool sudahDianonimkan,
    String? namaWali,
    _i5v1adcc.SesiAsesmenRingkas? sesiAsesmenTerakhir,
    required List<int> nomorBabRemedial,
    required List<_iamy36xm.SinkronPerangkat> sinkronPerangkat,
  }) = _SiswaRombelImpl;

  factory SiswaRombel.fromJson(Map<String, dynamic> jsonSerialization) {
    return SiswaRombel(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idRombel: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      nisnLokal: jsonSerialization['nisnLokal'] as String,
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num)
          .toDouble(),
      perluPendampinganKhusus: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['perluPendampinganKhusus'],
      ),
      statusKeanggotaan: jsonSerialization['statusKeanggotaan'] as String,
      sudahDianonimkan: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['sudahDianonimkan'],
      ),
      namaWali: jsonSerialization['namaWali'] as String?,
      sesiAsesmenTerakhir: jsonSerialization['sesiAsesmenTerakhir'] == null
          ? null
          : _ijo09xsh.Protocol().deserialize<_i5v1adcc.SesiAsesmenRingkas>(
              jsonSerialization['sesiAsesmenTerakhir'],
            ),
      nomorBabRemedial: _ijo09xsh.Protocol().deserialize<List<int>>(
        jsonSerialization['nomorBabRemedial'],
      ),
      sinkronPerangkat: _ijo09xsh.Protocol()
          .deserialize<List<_iamy36xm.SinkronPerangkat>>(
            jsonSerialization['sinkronPerangkat'],
          ),
    );
  }

  _isc.UuidValue id;

  _isc.UuidValue idRombel;

  String nisnLokal;

  String namaLengkap;

  String namaPanggilan;

  /// `Level.kode`; null selama BELUM_ASESMEN_AWAL.
  String? idLevelAktif;

  /// `StatusBelajar.kode`
  String statusBelajar;

  double persentaseProgres;

  bool perluPendampinganKhusus;

  /// `StatusKeanggotaan.kode`
  String statusKeanggotaan;

  bool sudahDianonimkan;

  /// Null bila siswa belum punya akun wali.
  String? namaWali;

  /// Null bila siswa belum pernah punya sesi asesmen ulang.
  _i5v1adcc.SesiAsesmenRingkas? sesiAsesmenTerakhir;

  /// Nomor urut bab level aktif yang sedang Remedial Bab, urut naik.
  List<int> nomorBabRemedial;

  /// Satu baris per perangkat yang pernah menyinkronkan latihan siswa ini,
  /// terbaru dulu. Kosong bila belum pernah sinkron.
  List<_iamy36xm.SinkronPerangkat> sinkronPerangkat;

  /// Returns a shallow copy of this [SiswaRombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SiswaRombel copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? idRombel,
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    bool? sudahDianonimkan,
    String? namaWali,
    _i5v1adcc.SesiAsesmenRingkas? sesiAsesmenTerakhir =
        const _UndefinedSiswaRombel$sesiAsesmenTerakhir(),
    List<int>? nomorBabRemedial,
    List<_iamy36xm.SinkronPerangkat>? sinkronPerangkat,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SiswaRombel',
      'id': id.toJson(),
      'idRombel': idRombel.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      'sudahDianonimkan': sudahDianonimkan,
      if (namaWali != null) 'namaWali': namaWali,
      if (sesiAsesmenTerakhir != null)
        'sesiAsesmenTerakhir': sesiAsesmenTerakhir?.toJson(),
      'nomorBabRemedial': nomorBabRemedial.toJson(),
      'sinkronPerangkat': sinkronPerangkat.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SiswaRombel',
      'id': id.toJson(),
      'idRombel': idRombel.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      'sudahDianonimkan': sudahDianonimkan,
      if (namaWali != null) 'namaWali': namaWali,
      if (sesiAsesmenTerakhir != null)
        'sesiAsesmenTerakhir': sesiAsesmenTerakhir?.toJsonForProtocol(),
      'nomorBabRemedial': nomorBabRemedial.toJson(),
      'sinkronPerangkat': sinkronPerangkat.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedSiswaRombel$sesiAsesmenTerakhir extends _isc.UndefinedSentinel
    implements _i5v1adcc.SesiAsesmenRingkas {
  const _UndefinedSiswaRombel$sesiAsesmenTerakhir();
}

class _SiswaRombelImpl extends SiswaRombel {
  _SiswaRombelImpl({
    required _isc.UuidValue id,
    required _isc.UuidValue idRombel,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required bool perluPendampinganKhusus,
    required String statusKeanggotaan,
    required bool sudahDianonimkan,
    String? namaWali,
    _i5v1adcc.SesiAsesmenRingkas? sesiAsesmenTerakhir,
    required List<int> nomorBabRemedial,
    required List<_iamy36xm.SinkronPerangkat> sinkronPerangkat,
  }) : super._(
         id: id,
         idRombel: idRombel,
         nisnLokal: nisnLokal,
         namaLengkap: namaLengkap,
         namaPanggilan: namaPanggilan,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         perluPendampinganKhusus: perluPendampinganKhusus,
         statusKeanggotaan: statusKeanggotaan,
         sudahDianonimkan: sudahDianonimkan,
         namaWali: namaWali,
         sesiAsesmenTerakhir: sesiAsesmenTerakhir,
         nomorBabRemedial: nomorBabRemedial,
         sinkronPerangkat: sinkronPerangkat,
       );

  /// Returns a shallow copy of this [SiswaRombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SiswaRombel copyWith({
    _isc.UuidValue? id,
    _isc.UuidValue? idRombel,
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    bool? sudahDianonimkan,
    Object? namaWali = _Undefined,
    _i5v1adcc.SesiAsesmenRingkas? sesiAsesmenTerakhir =
        const _UndefinedSiswaRombel$sesiAsesmenTerakhir(),
    List<int>? nomorBabRemedial,
    List<_iamy36xm.SinkronPerangkat>? sinkronPerangkat,
  }) {
    return SiswaRombel(
      id: id ?? this.id,
      idRombel: idRombel ?? this.idRombel,
      nisnLokal: nisnLokal ?? this.nisnLokal,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      perluPendampinganKhusus:
          perluPendampinganKhusus ?? this.perluPendampinganKhusus,
      statusKeanggotaan: statusKeanggotaan ?? this.statusKeanggotaan,
      sudahDianonimkan: sudahDianonimkan ?? this.sudahDianonimkan,
      namaWali: namaWali is String? ? namaWali : this.namaWali,
      sesiAsesmenTerakhir: sesiAsesmenTerakhir is _isc.UndefinedSentinel
          ? this.sesiAsesmenTerakhir?.copyWith()
          : sesiAsesmenTerakhir,
      nomorBabRemedial:
          nomorBabRemedial ?? this.nomorBabRemedial.map((e0) => e0).toList(),
      sinkronPerangkat:
          sinkronPerangkat ??
          this.sinkronPerangkat.map((e0) => e0.copyWith()).toList(),
    );
  }
}
