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

abstract class RingkasanRombel
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RingkasanRombel._({
    required this.id,
    required this.namaRombel,
    required this.tingkatKelas,
    required this.tahunAjaran,
    required this.kuotaMaksimal,
    required this.jumlahSiswaAktif,
  });

  factory RingkasanRombel({
    required _isc.UuidValue id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    required int kuotaMaksimal,
    required int jumlahSiswaAktif,
  }) = _RingkasanRombelImpl;

  factory RingkasanRombel.fromJson(Map<String, dynamic> jsonSerialization) {
    return RingkasanRombel(
      id: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      namaRombel: jsonSerialization['namaRombel'] as String,
      tingkatKelas: jsonSerialization['tingkatKelas'] as int,
      tahunAjaran: jsonSerialization['tahunAjaran'] as String,
      kuotaMaksimal: jsonSerialization['kuotaMaksimal'] as int,
      jumlahSiswaAktif: jsonSerialization['jumlahSiswaAktif'] as int,
    );
  }

  _isc.UuidValue id;

  String namaRombel;

  int tingkatKelas;

  String tahunAjaran;

  int kuotaMaksimal;

  int jumlahSiswaAktif;

  /// Returns a shallow copy of this [RingkasanRombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RingkasanRombel copyWith({
    _isc.UuidValue? id,
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    int? jumlahSiswaAktif,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RingkasanRombel',
      'id': id.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'jumlahSiswaAktif': jumlahSiswaAktif,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RingkasanRombel',
      'id': id.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'jumlahSiswaAktif': jumlahSiswaAktif,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RingkasanRombelImpl extends RingkasanRombel {
  _RingkasanRombelImpl({
    required _isc.UuidValue id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    required int kuotaMaksimal,
    required int jumlahSiswaAktif,
  }) : super._(
         id: id,
         namaRombel: namaRombel,
         tingkatKelas: tingkatKelas,
         tahunAjaran: tahunAjaran,
         kuotaMaksimal: kuotaMaksimal,
         jumlahSiswaAktif: jumlahSiswaAktif,
       );

  /// Returns a shallow copy of this [RingkasanRombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RingkasanRombel copyWith({
    _isc.UuidValue? id,
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    int? jumlahSiswaAktif,
  }) {
    return RingkasanRombel(
      id: id ?? this.id,
      namaRombel: namaRombel ?? this.namaRombel,
      tingkatKelas: tingkatKelas ?? this.tingkatKelas,
      tahunAjaran: tahunAjaran ?? this.tahunAjaran,
      kuotaMaksimal: kuotaMaksimal ?? this.kuotaMaksimal,
      jumlahSiswaAktif: jumlahSiswaAktif ?? this.jumlahSiswaAktif,
    );
  }
}
