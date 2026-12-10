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

abstract class DataSiswaBaru
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DataSiswaBaru._({
    required this.namaLengkap,
    required this.namaPanggilan,
    required this.nisnLokal,
    required this.tanggalLahir,
    required this.pin,
    required this.usernameWali,
    this.namaWali,
    this.kataSandiWali,
  });

  factory DataSiswaBaru({
    required String namaLengkap,
    required String namaPanggilan,
    required String nisnLokal,
    required DateTime tanggalLahir,
    required String pin,
    required String usernameWali,
    String? namaWali,
    String? kataSandiWali,
  }) = _DataSiswaBaruImpl;

  factory DataSiswaBaru.fromJson(Map<String, dynamic> jsonSerialization) {
    return DataSiswaBaru(
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      nisnLokal: jsonSerialization['nisnLokal'] as String,
      tanggalLahir: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['tanggalLahir'],
      ),
      pin: jsonSerialization['pin'] as String,
      usernameWali: jsonSerialization['usernameWali'] as String,
      namaWali: jsonSerialization['namaWali'] as String?,
      kataSandiWali: jsonSerialization['kataSandiWali'] as String?,
    );
  }

  String namaLengkap;

  String namaPanggilan;

  String nisnLokal;

  DateTime tanggalLahir;

  /// PIN Profil 4 angka; server hanya menyimpan hash-nya.
  String pin;

  String usernameWali;

  /// Wajib bila akun wali belum ada; diabaikan bila akun lama ditautkan.
  String? namaWali;

  String? kataSandiWali;

  /// Returns a shallow copy of this [DataSiswaBaru]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DataSiswaBaru copyWith({
    String? namaLengkap,
    String? namaPanggilan,
    String? nisnLokal,
    DateTime? tanggalLahir,
    String? pin,
    String? usernameWali,
    String? namaWali,
    String? kataSandiWali,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DataSiswaBaru',
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      'nisnLokal': nisnLokal,
      'tanggalLahir': tanggalLahir.toJson(),
      'pin': pin,
      'usernameWali': usernameWali,
      if (namaWali != null) 'namaWali': namaWali,
      if (kataSandiWali != null) 'kataSandiWali': kataSandiWali,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DataSiswaBaru',
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      'nisnLokal': nisnLokal,
      'tanggalLahir': tanggalLahir.toJson(),
      'pin': pin,
      'usernameWali': usernameWali,
      if (namaWali != null) 'namaWali': namaWali,
      if (kataSandiWali != null) 'kataSandiWali': kataSandiWali,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DataSiswaBaruImpl extends DataSiswaBaru {
  _DataSiswaBaruImpl({
    required String namaLengkap,
    required String namaPanggilan,
    required String nisnLokal,
    required DateTime tanggalLahir,
    required String pin,
    required String usernameWali,
    String? namaWali,
    String? kataSandiWali,
  }) : super._(
         namaLengkap: namaLengkap,
         namaPanggilan: namaPanggilan,
         nisnLokal: nisnLokal,
         tanggalLahir: tanggalLahir,
         pin: pin,
         usernameWali: usernameWali,
         namaWali: namaWali,
         kataSandiWali: kataSandiWali,
       );

  /// Returns a shallow copy of this [DataSiswaBaru]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DataSiswaBaru copyWith({
    String? namaLengkap,
    String? namaPanggilan,
    String? nisnLokal,
    DateTime? tanggalLahir,
    String? pin,
    String? usernameWali,
    Object? namaWali = _Undefined,
    Object? kataSandiWali = _Undefined,
  }) {
    return DataSiswaBaru(
      namaLengkap: namaLengkap ?? this.namaLengkap,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      nisnLokal: nisnLokal ?? this.nisnLokal,
      tanggalLahir: tanggalLahir ?? this.tanggalLahir,
      pin: pin ?? this.pin,
      usernameWali: usernameWali ?? this.usernameWali,
      namaWali: namaWali is String? ? namaWali : this.namaWali,
      kataSandiWali: kataSandiWali is String?
          ? kataSandiWali
          : this.kataSandiWali,
    );
  }
}
