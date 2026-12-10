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
import 'siswa_rombel.dart' as _ikevhcru;

abstract class HasilPendaftaranSiswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HasilPendaftaranSiswa._({
    required this.siswa,
    required this.waliSudahPunyaAkun,
  });

  factory HasilPendaftaranSiswa({
    required _ikevhcru.SiswaRombel siswa,
    required bool waliSudahPunyaAkun,
  }) = _HasilPendaftaranSiswaImpl;

  factory HasilPendaftaranSiswa.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HasilPendaftaranSiswa(
      siswa: _ijo09xsh.Protocol().deserialize<_ikevhcru.SiswaRombel>(
        jsonSerialization['siswa'],
      ),
      waliSudahPunyaAkun: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['waliSudahPunyaAkun'],
      ),
    );
  }

  _ikevhcru.SiswaRombel siswa;

  /// true bila akun wali yang sudah ada ditautkan (kata sandinya tidak
  /// berubah); false bila akun wali baru dibuat.
  bool waliSudahPunyaAkun;

  /// Returns a shallow copy of this [HasilPendaftaranSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HasilPendaftaranSiswa copyWith({
    _ikevhcru.SiswaRombel? siswa,
    bool? waliSudahPunyaAkun,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HasilPendaftaranSiswa',
      'siswa': siswa.toJson(),
      'waliSudahPunyaAkun': waliSudahPunyaAkun,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HasilPendaftaranSiswa',
      'siswa': siswa.toJsonForProtocol(),
      'waliSudahPunyaAkun': waliSudahPunyaAkun,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HasilPendaftaranSiswaImpl extends HasilPendaftaranSiswa {
  _HasilPendaftaranSiswaImpl({
    required _ikevhcru.SiswaRombel siswa,
    required bool waliSudahPunyaAkun,
  }) : super._(
         siswa: siswa,
         waliSudahPunyaAkun: waliSudahPunyaAkun,
       );

  /// Returns a shallow copy of this [HasilPendaftaranSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HasilPendaftaranSiswa copyWith({
    _ikevhcru.SiswaRombel? siswa,
    bool? waliSudahPunyaAkun,
  }) {
    return HasilPendaftaranSiswa(
      siswa: siswa ?? this.siswa.copyWith(),
      waliSudahPunyaAkun: waliSudahPunyaAkun ?? this.waliSudahPunyaAkun,
    );
  }
}
