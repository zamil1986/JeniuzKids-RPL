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

abstract class Pengguna
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Pengguna._({
    this.id,
    required this.namaLengkap,
    required this.noHpAtauUsername,
    required this.passwordHash,
    required this.peran,
    this.idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) : statusAktif = statusAktif ?? true,
       createdAt = createdAt ?? DateTime.now();

  factory Pengguna({
    _isc.UuidValue? id,
    required String namaLengkap,
    required String noHpAtauUsername,
    required String passwordHash,
    required String peran,
    _isc.UuidValue? idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) = _PenggunaImpl;

  factory Pengguna.fromJson(Map<String, dynamic> jsonSerialization) {
    return Pengguna(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      noHpAtauUsername: jsonSerialization['noHpAtauUsername'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
      peran: jsonSerialization['peran'] as String,
      idRombelPerangkat: jsonSerialization['idRombelPerangkat'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['idRombelPerangkat'],
            ),
      statusAktif: jsonSerialization['statusAktif'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['statusAktif']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String namaLengkap;

  String noHpAtauUsername;

  String passwordHash;

  String peran;

  _isc.UuidValue? idRombelPerangkat;

  bool statusAktif;

  DateTime createdAt;

  /// Returns a shallow copy of this [Pengguna]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Pengguna copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? namaLengkap,
    String? noHpAtauUsername,
    String? passwordHash,
    String? peran,
    _isc.UuidValue? idRombelPerangkat = const _isc.$UndefinedUuidValue(),
    bool? statusAktif,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Pengguna',
      if (id != null) 'id': id?.toJson(),
      'namaLengkap': namaLengkap,
      'noHpAtauUsername': noHpAtauUsername,
      'passwordHash': passwordHash,
      'peran': peran,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
      'statusAktif': statusAktif,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Pengguna',
      if (id != null) 'id': id?.toJson(),
      'namaLengkap': namaLengkap,
      'noHpAtauUsername': noHpAtauUsername,
      'passwordHash': passwordHash,
      'peran': peran,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
      'statusAktif': statusAktif,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PenggunaImpl extends Pengguna {
  _PenggunaImpl({
    _isc.UuidValue? id,
    required String namaLengkap,
    required String noHpAtauUsername,
    required String passwordHash,
    required String peran,
    _isc.UuidValue? idRombelPerangkat,
    bool? statusAktif,
    DateTime? createdAt,
  }) : super._(
         id: id,
         namaLengkap: namaLengkap,
         noHpAtauUsername: noHpAtauUsername,
         passwordHash: passwordHash,
         peran: peran,
         idRombelPerangkat: idRombelPerangkat,
         statusAktif: statusAktif,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Pengguna]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Pengguna copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? namaLengkap,
    String? noHpAtauUsername,
    String? passwordHash,
    String? peran,
    _isc.UuidValue? idRombelPerangkat = const _isc.$UndefinedUuidValue(),
    bool? statusAktif,
    DateTime? createdAt,
  }) {
    return Pengguna(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      noHpAtauUsername: noHpAtauUsername ?? this.noHpAtauUsername,
      passwordHash: passwordHash ?? this.passwordHash,
      peran: peran ?? this.peran,
      idRombelPerangkat: idRombelPerangkat is _isc.UndefinedSentinel
          ? this.idRombelPerangkat
          : idRombelPerangkat,
      statusAktif: statusAktif ?? this.statusAktif,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
