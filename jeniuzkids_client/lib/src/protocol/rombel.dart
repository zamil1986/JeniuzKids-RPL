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

abstract class Rombel
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Rombel._({
    this.id,
    required this.namaRombel,
    required this.tingkatKelas,
    required this.tahunAjaran,
    int? kuotaMaksimal,
    required this.idGuruWali,
  }) : kuotaMaksimal = kuotaMaksimal ?? 28;

  factory Rombel({
    _isc.UuidValue? id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    int? kuotaMaksimal,
    required _isc.UuidValue idGuruWali,
  }) = _RombelImpl;

  factory Rombel.fromJson(Map<String, dynamic> jsonSerialization) {
    return Rombel(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      namaRombel: jsonSerialization['namaRombel'] as String,
      tingkatKelas: jsonSerialization['tingkatKelas'] as int,
      tahunAjaran: jsonSerialization['tahunAjaran'] as String,
      kuotaMaksimal: jsonSerialization['kuotaMaksimal'] as int?,
      idGuruWali: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idGuruWali'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String namaRombel;

  int tingkatKelas;

  String tahunAjaran;

  int kuotaMaksimal;

  _isc.UuidValue idGuruWali;

  /// Returns a shallow copy of this [Rombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Rombel copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    _isc.UuidValue? idGuruWali,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Rombel',
      if (id != null) 'id': id?.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'idGuruWali': idGuruWali.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Rombel',
      if (id != null) 'id': id?.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'kuotaMaksimal': kuotaMaksimal,
      'idGuruWali': idGuruWali.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RombelImpl extends Rombel {
  _RombelImpl({
    _isc.UuidValue? id,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    int? kuotaMaksimal,
    required _isc.UuidValue idGuruWali,
  }) : super._(
         id: id,
         namaRombel: namaRombel,
         tingkatKelas: tingkatKelas,
         tahunAjaran: tahunAjaran,
         kuotaMaksimal: kuotaMaksimal,
         idGuruWali: idGuruWali,
       );

  /// Returns a shallow copy of this [Rombel]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Rombel copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    int? kuotaMaksimal,
    _isc.UuidValue? idGuruWali,
  }) {
    return Rombel(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      namaRombel: namaRombel ?? this.namaRombel,
      tingkatKelas: tingkatKelas ?? this.tingkatKelas,
      tahunAjaran: tahunAjaran ?? this.tahunAjaran,
      kuotaMaksimal: kuotaMaksimal ?? this.kuotaMaksimal,
      idGuruWali: idGuruWali ?? this.idGuruWali,
    );
  }
}
