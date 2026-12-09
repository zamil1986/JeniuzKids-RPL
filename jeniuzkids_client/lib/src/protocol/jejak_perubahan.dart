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

abstract class JejakPerubahan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JejakPerubahan._({
    this.id,
    required this.idSiswa,
    required this.jenisPerubahan,
    required this.idPenggunaPelaku,
    DateTime? waktu,
  }) : waktu = waktu ?? DateTime.now();

  factory JejakPerubahan({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required String jenisPerubahan,
    required _isc.UuidValue idPenggunaPelaku,
    DateTime? waktu,
  }) = _JejakPerubahanImpl;

  factory JejakPerubahan.fromJson(Map<String, dynamic> jsonSerialization) {
    return JejakPerubahan(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      jenisPerubahan: jsonSerialization['jenisPerubahan'] as String,
      idPenggunaPelaku: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idPenggunaPelaku'],
      ),
      waktu: jsonSerialization['waktu'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['waktu']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idSiswa;

  String jenisPerubahan;

  _isc.UuidValue idPenggunaPelaku;

  DateTime waktu;

  /// Returns a shallow copy of this [JejakPerubahan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JejakPerubahan copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? jenisPerubahan,
    _isc.UuidValue? idPenggunaPelaku,
    DateTime? waktu,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JejakPerubahan',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisPerubahan': jenisPerubahan,
      'idPenggunaPelaku': idPenggunaPelaku.toJson(),
      'waktu': waktu.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JejakPerubahan',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'jenisPerubahan': jenisPerubahan,
      'idPenggunaPelaku': idPenggunaPelaku.toJson(),
      'waktu': waktu.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JejakPerubahanImpl extends JejakPerubahan {
  _JejakPerubahanImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    required String jenisPerubahan,
    required _isc.UuidValue idPenggunaPelaku,
    DateTime? waktu,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         jenisPerubahan: jenisPerubahan,
         idPenggunaPelaku: idPenggunaPelaku,
         waktu: waktu,
       );

  /// Returns a shallow copy of this [JejakPerubahan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JejakPerubahan copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? jenisPerubahan,
    _isc.UuidValue? idPenggunaPelaku,
    DateTime? waktu,
  }) {
    return JejakPerubahan(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      jenisPerubahan: jenisPerubahan ?? this.jenisPerubahan,
      idPenggunaPelaku: idPenggunaPelaku ?? this.idPenggunaPelaku,
      waktu: waktu ?? this.waktu,
    );
  }
}
