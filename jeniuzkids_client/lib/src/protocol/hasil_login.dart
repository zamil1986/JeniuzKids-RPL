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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class HasilLogin
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HasilLogin._({
    required this.token,
    required this.peran,
    required this.namaLengkap,
    this.idRombelPerangkat,
  });

  factory HasilLogin({
    required _iacc.AuthSuccess token,
    required String peran,
    required String namaLengkap,
    _isc.UuidValue? idRombelPerangkat,
  }) = _HasilLoginImpl;

  factory HasilLogin.fromJson(Map<String, dynamic> jsonSerialization) {
    return HasilLogin(
      token: _ijo09xsh.Protocol().deserialize<_iacc.AuthSuccess>(
        jsonSerialization['token'],
      ),
      peran: jsonSerialization['peran'] as String,
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      idRombelPerangkat: jsonSerialization['idRombelPerangkat'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(
              jsonSerialization['idRombelPerangkat'],
            ),
    );
  }

  _iacc.AuthSuccess token;

  String peran;

  String namaLengkap;

  _isc.UuidValue? idRombelPerangkat;

  /// Returns a shallow copy of this [HasilLogin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HasilLogin copyWith({
    _iacc.AuthSuccess? token,
    String? peran,
    String? namaLengkap,
    _isc.UuidValue? idRombelPerangkat = const _isc.$UndefinedUuidValue(),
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
    return _isc.SerializationManager.encode(this);
  }
}

class _HasilLoginImpl extends HasilLogin {
  _HasilLoginImpl({
    required _iacc.AuthSuccess token,
    required String peran,
    required String namaLengkap,
    _isc.UuidValue? idRombelPerangkat,
  }) : super._(
         token: token,
         peran: peran,
         namaLengkap: namaLengkap,
         idRombelPerangkat: idRombelPerangkat,
       );

  /// Returns a shallow copy of this [HasilLogin]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HasilLogin copyWith({
    _iacc.AuthSuccess? token,
    String? peran,
    String? namaLengkap,
    _isc.UuidValue? idRombelPerangkat = const _isc.$UndefinedUuidValue(),
  }) {
    return HasilLogin(
      token: token ?? this.token.copyWith(),
      peran: peran ?? this.peran,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      idRombelPerangkat: idRombelPerangkat is _isc.UndefinedSentinel
          ? this.idRombelPerangkat
          : idRombelPerangkat,
    );
  }
}
