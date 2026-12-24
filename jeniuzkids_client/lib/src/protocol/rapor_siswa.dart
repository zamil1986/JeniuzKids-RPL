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
import 'asesmen_rapor.dart' as _irbwxij2;
import 'bab_rapor.dart' as _ioclkpw2;

abstract class RaporSiswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RaporSiswa._({
    required this.idSiswa,
    required this.namaPanggilan,
    required this.namaRombel,
    this.idLevelAktif,
    required this.statusBelajar,
    required this.persentaseProgres,
    required this.terbatas,
    required this.bab,
    required this.riwayatAsesmen,
  });

  factory RaporSiswa({
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required bool terbatas,
    required List<_ioclkpw2.BabRapor> bab,
    required List<_irbwxij2.AsesmenRapor> riwayatAsesmen,
  }) = _RaporSiswaImpl;

  factory RaporSiswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return RaporSiswa(
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      namaRombel: jsonSerialization['namaRombel'] as String,
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num)
          .toDouble(),
      terbatas: _isc.BoolJsonExtension.fromJson(jsonSerialization['terbatas']),
      bab: _ijo09xsh.Protocol().deserialize<List<_ioclkpw2.BabRapor>>(
        jsonSerialization['bab'],
      ),
      riwayatAsesmen: _ijo09xsh.Protocol()
          .deserialize<List<_irbwxij2.AsesmenRapor>>(
            jsonSerialization['riwayatAsesmen'],
          ),
    );
  }

  _isc.UuidValue idSiswa;

  String namaPanggilan;

  String namaRombel;

  /// `Level.kode`; kosong sampai asesmen awal disahkan.
  String? idLevelAktif;

  String statusBelajar;

  double persentaseProgres;

  /// `true` untuk Relawan TBM: hanya atribut minimal PRD §5.9, yaitu bab
  /// belum tuntas tanpa Skor Bab, dan tanpa riwayat asesmen.
  bool terbatas;

  /// Bab level aktif, urut kompetensi lalu nomor bab.
  List<_ioclkpw2.BabRapor> bab;

  /// Asesmen yang sudah disahkan, terbaru dulu. Kosong untuk Relawan TBM.
  List<_irbwxij2.AsesmenRapor> riwayatAsesmen;

  /// Returns a shallow copy of this [RaporSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RaporSiswa copyWith({
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    bool? terbatas,
    List<_ioclkpw2.BabRapor>? bab,
    List<_irbwxij2.AsesmenRapor>? riwayatAsesmen,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RaporSiswa',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'terbatas': terbatas,
      'bab': bab.toJson(valueToJson: (v) => v.toJson()),
      'riwayatAsesmen': riwayatAsesmen.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RaporSiswa',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'terbatas': terbatas,
      'bab': bab.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'riwayatAsesmen': riwayatAsesmen.toJson(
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

class _RaporSiswaImpl extends RaporSiswa {
  _RaporSiswaImpl({
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required bool terbatas,
    required List<_ioclkpw2.BabRapor> bab,
    required List<_irbwxij2.AsesmenRapor> riwayatAsesmen,
  }) : super._(
         idSiswa: idSiswa,
         namaPanggilan: namaPanggilan,
         namaRombel: namaRombel,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         terbatas: terbatas,
         bab: bab,
         riwayatAsesmen: riwayatAsesmen,
       );

  /// Returns a shallow copy of this [RaporSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RaporSiswa copyWith({
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    bool? terbatas,
    List<_ioclkpw2.BabRapor>? bab,
    List<_irbwxij2.AsesmenRapor>? riwayatAsesmen,
  }) {
    return RaporSiswa(
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      namaRombel: namaRombel ?? this.namaRombel,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      terbatas: terbatas ?? this.terbatas,
      bab: bab ?? this.bab.map((e0) => e0.copyWith()).toList(),
      riwayatAsesmen:
          riwayatAsesmen ??
          this.riwayatAsesmen.map((e0) => e0.copyWith()).toList(),
    );
  }
}
