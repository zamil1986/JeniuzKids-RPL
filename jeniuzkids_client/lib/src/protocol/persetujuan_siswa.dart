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

abstract class PersetujuanSiswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PersetujuanSiswa._({
    required this.idSiswa,
    required this.statusPersetujuan,
    required this.izinBerbagiTbm,
    this.waktuPersetujuan,
  });

  factory PersetujuanSiswa({
    required _isc.UuidValue idSiswa,
    required String statusPersetujuan,
    required bool izinBerbagiTbm,
    DateTime? waktuPersetujuan,
  }) = _PersetujuanSiswaImpl;

  factory PersetujuanSiswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return PersetujuanSiswa(
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      statusPersetujuan: jsonSerialization['statusPersetujuan'] as String,
      izinBerbagiTbm: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['izinBerbagiTbm'],
      ),
      waktuPersetujuan: jsonSerialization['waktuPersetujuan'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['waktuPersetujuan'],
            ),
    );
  }

  _isc.UuidValue idSiswa;

  /// `StatusPersetujuan.kode`.
  String statusPersetujuan;

  bool izinBerbagiTbm;

  DateTime? waktuPersetujuan;

  /// Returns a shallow copy of this [PersetujuanSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PersetujuanSiswa copyWith({
    _isc.UuidValue? idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    DateTime? waktuPersetujuan = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PersetujuanSiswa',
      'idSiswa': idSiswa.toJson(),
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      if (waktuPersetujuan != null)
        'waktuPersetujuan': waktuPersetujuan?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PersetujuanSiswa',
      'idSiswa': idSiswa.toJson(),
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      if (waktuPersetujuan != null)
        'waktuPersetujuan': waktuPersetujuan?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PersetujuanSiswaImpl extends PersetujuanSiswa {
  _PersetujuanSiswaImpl({
    required _isc.UuidValue idSiswa,
    required String statusPersetujuan,
    required bool izinBerbagiTbm,
    DateTime? waktuPersetujuan,
  }) : super._(
         idSiswa: idSiswa,
         statusPersetujuan: statusPersetujuan,
         izinBerbagiTbm: izinBerbagiTbm,
         waktuPersetujuan: waktuPersetujuan,
       );

  /// Returns a shallow copy of this [PersetujuanSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PersetujuanSiswa copyWith({
    _isc.UuidValue? idSiswa,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    DateTime? waktuPersetujuan = const _isc.$UndefinedDateTime(),
  }) {
    return PersetujuanSiswa(
      idSiswa: idSiswa ?? this.idSiswa,
      statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
      izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
      waktuPersetujuan: waktuPersetujuan is _isc.UndefinedSentinel
          ? this.waktuPersetujuan
          : waktuPersetujuan,
    );
  }
}
