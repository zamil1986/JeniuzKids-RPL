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
import 'package:jeniuzkids_server/src/generated/protocol.dart' as _iz87jvfn;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;

abstract class HasilLogin
    implements _is.SerializableModel, _is.ProtocolSerialization {
  HasilLogin._({
    required this.token,
    required this.peran,
    required this.namaLengkap,
    this.idRombelPerangkat,
  });

  factory HasilLogin({
    required _iacs.AuthSuccess token,
    required String peran,
    required String namaLengkap,
    _is.UuidValue? idRombelPerangkat,
  }) = _HasilLoginImpl;

  factory HasilLogin.fromJson(Map<String, dynamic> jsonSerialization) {
    return HasilLogin(
      token: _iz87jvfn.Protocol().deserialize<_iacs.AuthSuccess>(
        jsonSerialization['token'],
      ),
      peran: jsonSerialization['peran'] as String,
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      idRombelPerangkat: jsonSerialization['idRombelPerangkat'] == null
          ? null
          : _is.UuidValueJsonExtension.fromJson(
              jsonSerialization['idRombelPerangkat'],
            ),
    );
  }

  _iacs.AuthSuccess token;

  String peran;

  String namaLengkap;

  _is.UuidValue? idRombelPerangkat;

  /// Returns a shallow copy of this [HasilLogin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HasilLogin copyWith({
    _iacs.AuthSuccess? token,
    String? peran,
    String? namaLengkap,
    _is.UuidValue? idRombelPerangkat = const _is.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HasilLogin',
      'token': token.toJson(),
      'peran': peran,
      'namaLengkap': namaLengkap,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HasilLogin',
      'token': token.toJson(),
      'peran': peran,
      'namaLengkap': namaLengkap,
      if (idRombelPerangkat != null)
        'idRombelPerangkat': idRombelPerangkat?.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _HasilLoginImpl extends HasilLogin {
  _HasilLoginImpl({
    required _iacs.AuthSuccess token,
    required String peran,
    required String namaLengkap,
    _is.UuidValue? idRombelPerangkat,
  }) : super._(
         token: token,
         peran: peran,
         namaLengkap: namaLengkap,
         idRombelPerangkat: idRombelPerangkat,
       );

  /// Returns a shallow copy of this [HasilLogin]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HasilLogin copyWith({
    _iacs.AuthSuccess? token,
    String? peran,
    String? namaLengkap,
    _is.UuidValue? idRombelPerangkat = const _is.$UndefinedUuidValue(),
  }) {
    return HasilLogin(
      token: token ?? this.token.copyWith(),
      peran: peran ?? this.peran,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      idRombelPerangkat: idRombelPerangkat is _is.UndefinedSentinel
          ? this.idRombelPerangkat
          : idRombelPerangkat,
    );
  }
}
