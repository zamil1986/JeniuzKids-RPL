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

/// Satu bab di daftar Kelola Bab & Soal (JeniuzKids Sekolah).
abstract class RingkasanBab
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RingkasanBab._({
    required this.id,
    required this.idLevel,
    required this.kategoriKompetensi,
    required this.nomorUrutBab,
    required this.judulBab,
    required this.ukuranPaketKb,
  });

  factory RingkasanBab({
    required _isc.UuidValue id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    required int ukuranPaketKb,
  }) = _RingkasanBabImpl;

  factory RingkasanBab.fromJson(Map<String, dynamic> jsonSerialization) {
    return RingkasanBab(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idLevel: jsonSerialization['idLevel'] as String,
      kategoriKompetensi: jsonSerialization['kategoriKompetensi'] as String,
      nomorUrutBab: jsonSerialization['nomorUrutBab'] as int,
      judulBab: jsonSerialization['judulBab'] as String,
      ukuranPaketKb: jsonSerialization['ukuranPaketKb'] as int,
    );
  }

  _isc.UuidValue id;

  /// `Level.kode`.
  String idLevel;

  /// `Kompetensi.kode`.
  String kategoriKompetensi;

  int nomorUrutBab;

  String judulBab;

  int ukuranPaketKb;

  /// Returns a shallow copy of this [RingkasanBab]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RingkasanBab copyWith({
    _isc.UuidValue? id,
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    int? ukuranPaketKb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RingkasanBab',
      'id': id.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RingkasanBab',
      'id': id.toJson(),
      'idLevel': idLevel,
      'kategoriKompetensi': kategoriKompetensi,
      'nomorUrutBab': nomorUrutBab,
      'judulBab': judulBab,
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RingkasanBabImpl extends RingkasanBab {
  _RingkasanBabImpl({
    required _isc.UuidValue id,
    required String idLevel,
    required String kategoriKompetensi,
    required int nomorUrutBab,
    required String judulBab,
    required int ukuranPaketKb,
  }) : super._(
         id: id,
         idLevel: idLevel,
         kategoriKompetensi: kategoriKompetensi,
         nomorUrutBab: nomorUrutBab,
         judulBab: judulBab,
         ukuranPaketKb: ukuranPaketKb,
       );

  /// Returns a shallow copy of this [RingkasanBab]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RingkasanBab copyWith({
    _isc.UuidValue? id,
    String? idLevel,
    String? kategoriKompetensi,
    int? nomorUrutBab,
    String? judulBab,
    int? ukuranPaketKb,
  }) {
    return RingkasanBab(
      id: id ?? this.id,
      idLevel: idLevel ?? this.idLevel,
      kategoriKompetensi: kategoriKompetensi ?? this.kategoriKompetensi,
      nomorUrutBab: nomorUrutBab ?? this.nomorUrutBab,
      judulBab: judulBab ?? this.judulBab,
      ukuranPaketKb: ukuranPaketKb ?? this.ukuranPaketKb,
    );
  }
}
