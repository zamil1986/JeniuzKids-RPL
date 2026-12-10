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

abstract class PersetujuanWali
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PersetujuanWali._({
    this.id,
    required this.idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    this.metodePersetujuan,
    this.pathBuktiForm,
    this.waktuPersetujuan,
    this.waktuIzinTbmDicabut,
  }) : statusPersetujuan = statusPersetujuan ?? 'MENUNGGU',
       izinBerbagiTbm = izinBerbagiTbm ?? false;

  factory PersetujuanWali({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    String? metodePersetujuan,
    String? pathBuktiForm,
    DateTime? waktuPersetujuan,
    DateTime? waktuIzinTbmDicabut,
  }) = _PersetujuanWaliImpl;

  factory PersetujuanWali.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersetujuanWali(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      statusPersetujuan: jsonSerialization['statusPersetujuan'] as String?,
      izinBerbagiTbm: jsonSerialization['izinBerbagiTbm'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['izinBerbagiTbm'],
            ),
      metodePersetujuan: jsonSerialization['metodePersetujuan'] as String?,
      pathBuktiForm: jsonSerialization['pathBuktiForm'] as String?,
      waktuPersetujuan: jsonSerialization['waktuPersetujuan'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuPersetujuan'],
            ),
      waktuIzinTbmDicabut: jsonSerialization['waktuIzinTbmDicabut'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuIzinTbmDicabut'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  _isc.UuidValue idSiswa;

  String statusPersetujuan;

  bool izinBerbagiTbm;

  String? metodePersetujuan;

  String? pathBuktiForm;

  DateTime? waktuPersetujuan;

  DateTime? waktuIzinTbmDicabut;

  /// Returns a shallow copy of this [PersetujuanWali]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PersetujuanWali copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    String? metodePersetujuan,
    String? pathBuktiForm,
    DateTime? waktuPersetujuan = const _isc.$UndefinedDateTime(),
    DateTime? waktuIzinTbmDicabut = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PersetujuanWali',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      if (metodePersetujuan != null) 'metodePersetujuan': metodePersetujuan,
      if (pathBuktiForm != null) 'pathBuktiForm': pathBuktiForm,
      if (waktuPersetujuan != null)
        'waktuPersetujuan': waktuPersetujuan?.toJson(),
      if (waktuIzinTbmDicabut != null)
        'waktuIzinTbmDicabut': waktuIzinTbmDicabut?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PersetujuanWali',
      if (id != null) 'id': id?.toJson(),
      'idSiswa': idSiswa.toJson(),
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      if (metodePersetujuan != null) 'metodePersetujuan': metodePersetujuan,
      if (pathBuktiForm != null) 'pathBuktiForm': pathBuktiForm,
      if (waktuPersetujuan != null)
        'waktuPersetujuan': waktuPersetujuan?.toJson(),
      if (waktuIzinTbmDicabut != null)
        'waktuIzinTbmDicabut': waktuIzinTbmDicabut?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PersetujuanWaliImpl extends PersetujuanWali {
  _PersetujuanWaliImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    String? metodePersetujuan,
    String? pathBuktiForm,
    DateTime? waktuPersetujuan,
    DateTime? waktuIzinTbmDicabut,
  }) : super._(
         id: id,
         idSiswa: idSiswa,
         statusPersetujuan: statusPersetujuan,
         izinBerbagiTbm: izinBerbagiTbm,
         metodePersetujuan: metodePersetujuan,
         pathBuktiForm: pathBuktiForm,
         waktuPersetujuan: waktuPersetujuan,
         waktuIzinTbmDicabut: waktuIzinTbmDicabut,
       );

  /// Returns a shallow copy of this [PersetujuanWali]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PersetujuanWali copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    Object? metodePersetujuan = _Undefined,
    Object? pathBuktiForm = _Undefined,
    DateTime? waktuPersetujuan = const _isc.$UndefinedDateTime(),
    DateTime? waktuIzinTbmDicabut = const _isc.$UndefinedDateTime(),
  }) {
    return PersetujuanWali(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      idSiswa: idSiswa ?? this.idSiswa,
      statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
      izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
      metodePersetujuan: metodePersetujuan is String?
          ? metodePersetujuan
          : this.metodePersetujuan,
      pathBuktiForm: pathBuktiForm is String?
          ? pathBuktiForm
          : this.pathBuktiForm,
      waktuPersetujuan: waktuPersetujuan is _isc.UndefinedSentinel
          ? this.waktuPersetujuan
          : waktuPersetujuan,
      waktuIzinTbmDicabut: waktuIzinTbmDicabut is _isc.UndefinedSentinel
          ? this.waktuIzinTbmDicabut
          : waktuIzinTbmDicabut,
    );
  }
}
