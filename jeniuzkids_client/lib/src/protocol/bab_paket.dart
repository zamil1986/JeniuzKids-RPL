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
import 'soal_paket.dart' as _ij5uctl8;

abstract class BabPaket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BabPaket._({
    required this.id,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    this.teksBacaan,
    required this.ambangLulusBab,
    required this.soal,
  });

  factory BabPaket({
    required _isc.UuidValue id,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
    required double ambangLulusBab,
    required List<_ij5uctl8.SoalPaket> soal,
  }) = _BabPaketImpl;

  factory BabPaket.fromJson(Map<String, dynamic> jsonSerialization) {
    return BabPaket(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      teksBacaan: jsonSerialization['teksBacaan'] as String?,
      ambangLulusBab: (jsonSerialization['ambangLulusBab'] as num).toDouble(),
      soal: _ijo09xsh.Protocol().deserialize<List<_ij5uctl8.SoalPaket>>(
        jsonSerialization['soal'],
      ),
    );
  }

  _isc.UuidValue id;

  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  String? teksBacaan;

  double ambangLulusBab;

  /// Soal `LATIHAN_BAB` saja; soal asesmen ulang tidak pernah dikirim ke HP.
  List<_ij5uctl8.SoalPaket> soal;

  /// Returns a shallow copy of this [BabPaket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BabPaket copyWith({
    _isc.UuidValue? id,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    String? teksBacaan,
    double? ambangLulusBab,
    List<_ij5uctl8.SoalPaket>? soal,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BabPaket',
      'id': id.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'ambangLulusBab': ambangLulusBab,
      'soal': soal.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BabPaket',
      'id': id.toJson(),
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      if (teksBacaan != null) 'teksBacaan': teksBacaan,
      'ambangLulusBab': ambangLulusBab,
      'soal': soal.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BabPaketImpl extends BabPaket {
  _BabPaketImpl({
    required _isc.UuidValue id,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    String? teksBacaan,
    required double ambangLulusBab,
    required List<_ij5uctl8.SoalPaket> soal,
  }) : super._(
         id: id,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         teksBacaan: teksBacaan,
         ambangLulusBab: ambangLulusBab,
         soal: soal,
       );

  /// Returns a shallow copy of this [BabPaket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BabPaket copyWith({
    _isc.UuidValue? id,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    Object? teksBacaan = _Undefined,
    double? ambangLulusBab,
    List<_ij5uctl8.SoalPaket>? soal,
  }) {
    return BabPaket(
      id: id ?? this.id,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      teksBacaan: teksBacaan is String? ? teksBacaan : this.teksBacaan,
      ambangLulusBab: ambangLulusBab ?? this.ambangLulusBab,
      soal: soal ?? this.soal.map((e0) => e0.copyWith()).toList(),
    );
  }
}
