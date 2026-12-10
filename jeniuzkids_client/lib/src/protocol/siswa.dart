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

abstract class Siswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Siswa._({
    this.id,
    required this.nisnLokal,
    required this.namaLengkap,
    required this.namaPanggilan,
    this.tanggalLahir,
    this.pinHash,
    this.pinSalt,
    required this.idRombel,
    this.idWali,
    this.idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    this.dianonimkanPada,
  }) : statusBelajar = statusBelajar ?? 'BELUM_ASESMEN_AWAL',
       persentaseProgres = persentaseProgres ?? 0.0,
       jumlahGagalAsesmenBeruntun = jumlahGagalAsesmenBeruntun ?? 0,
       perluPendampinganKhusus = perluPendampinganKhusus ?? false,
       statusKeanggotaan = statusKeanggotaan ?? 'AKTIF';

  factory Siswa({
    _isc.UuidValue? id,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    DateTime? tanggalLahir,
    String? pinHash,
    String? pinSalt,
    required _isc.UuidValue idRombel,
    _isc.UuidValue? idWali,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada,
  }) = _SiswaImpl;

  factory Siswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return Siswa(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      nisnLokal: jsonSerialization['nisnLokal'] as String,
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      tanggalLahir: jsonSerialization['tanggalLahir'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['tanggalLahir'],
            ),
      pinHash: jsonSerialization['pinHash'] as String?,
      pinSalt: jsonSerialization['pinSalt'] as String?,
      idRombel: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      idWali: jsonSerialization['idWali'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['idWali']),
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String?,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num?)
          ?.toDouble(),
      jumlahGagalAsesmenBeruntun:
          jsonSerialization['jumlahGagalAsesmenBeruntun'] as int?,
      perluPendampinganKhusus:
          jsonSerialization['perluPendampinganKhusus'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['perluPendampinganKhusus'],
            ),
      statusKeanggotaan: jsonSerialization['statusKeanggotaan'] as String?,
      dianonimkanPada: jsonSerialization['dianonimkanPada'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['dianonimkanPada'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  String nisnLokal;

  String namaLengkap;

  String namaPanggilan;

  DateTime? tanggalLahir;

  String? pinHash;

  String? pinSalt;

  _isc.UuidValue idRombel;

  _isc.UuidValue? idWali;

  String? idLevelAktif;

  String statusBelajar;

  double persentaseProgres;

  int jumlahGagalAsesmenBeruntun;

  bool perluPendampinganKhusus;

  String statusKeanggotaan;

  DateTime? dianonimkanPada;

  /// Returns a shallow copy of this [Siswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Siswa copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    DateTime? tanggalLahir = const _isc.$UndefinedDateTime(),
    String? pinHash,
    String? pinSalt,
    _isc.UuidValue? idRombel,
    _isc.UuidValue? idWali = const _isc.$UndefinedUuidValue(),
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Siswa',
      if (id != null) 'id': id?.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (tanggalLahir != null) 'tanggalLahir': tanggalLahir?.toJson(),
      if (pinHash != null) 'pinHash': pinHash,
      if (pinSalt != null) 'pinSalt': pinSalt,
      'idRombel': idRombel.toJson(),
      if (idWali != null) 'idWali': idWali?.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'jumlahGagalAsesmenBeruntun': jumlahGagalAsesmenBeruntun,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      if (dianonimkanPada != null) 'dianonimkanPada': dianonimkanPada?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Siswa',
      if (id != null) 'id': id?.toJson(),
      'nisnLokal': nisnLokal,
      'namaLengkap': namaLengkap,
      'namaPanggilan': namaPanggilan,
      if (tanggalLahir != null) 'tanggalLahir': tanggalLahir?.toJson(),
      if (pinHash != null) 'pinHash': pinHash,
      if (pinSalt != null) 'pinSalt': pinSalt,
      'idRombel': idRombel.toJson(),
      if (idWali != null) 'idWali': idWali?.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'jumlahGagalAsesmenBeruntun': jumlahGagalAsesmenBeruntun,
      'perluPendampinganKhusus': perluPendampinganKhusus,
      'statusKeanggotaan': statusKeanggotaan,
      if (dianonimkanPada != null) 'dianonimkanPada': dianonimkanPada?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiswaImpl extends Siswa {
  _SiswaImpl({
    _isc.UuidValue? id,
    required String nisnLokal,
    required String namaLengkap,
    required String namaPanggilan,
    DateTime? tanggalLahir,
    String? pinHash,
    String? pinSalt,
    required _isc.UuidValue idRombel,
    _isc.UuidValue? idWali,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada,
  }) : super._(
         id: id,
         nisnLokal: nisnLokal,
         namaLengkap: namaLengkap,
         namaPanggilan: namaPanggilan,
         tanggalLahir: tanggalLahir,
         pinHash: pinHash,
         pinSalt: pinSalt,
         idRombel: idRombel,
         idWali: idWali,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         jumlahGagalAsesmenBeruntun: jumlahGagalAsesmenBeruntun,
         perluPendampinganKhusus: perluPendampinganKhusus,
         statusKeanggotaan: statusKeanggotaan,
         dianonimkanPada: dianonimkanPada,
       );

  /// Returns a shallow copy of this [Siswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Siswa copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    String? nisnLokal,
    String? namaLengkap,
    String? namaPanggilan,
    DateTime? tanggalLahir = const _isc.$UndefinedDateTime(),
    Object? pinHash = _Undefined,
    Object? pinSalt = _Undefined,
    _isc.UuidValue? idRombel,
    _isc.UuidValue? idWali = const _isc.$UndefinedUuidValue(),
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    int? jumlahGagalAsesmenBeruntun,
    bool? perluPendampinganKhusus,
    String? statusKeanggotaan,
    DateTime? dianonimkanPada = const _isc.$UndefinedDateTime(),
  }) {
    return Siswa(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      nisnLokal: nisnLokal ?? this.nisnLokal,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      tanggalLahir: tanggalLahir is _isc.UndefinedSentinel
          ? this.tanggalLahir
          : tanggalLahir,
      pinHash: pinHash is String? ? pinHash : this.pinHash,
      pinSalt: pinSalt is String? ? pinSalt : this.pinSalt,
      idRombel: idRombel ?? this.idRombel,
      idWali: idWali is _isc.UndefinedSentinel ? this.idWali : idWali,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      jumlahGagalAsesmenBeruntun:
          jumlahGagalAsesmenBeruntun ?? this.jumlahGagalAsesmenBeruntun,
      perluPendampinganKhusus:
          perluPendampinganKhusus ?? this.perluPendampinganKhusus,
      statusKeanggotaan: statusKeanggotaan ?? this.statusKeanggotaan,
      dianonimkanPada: dianonimkanPada is _isc.UndefinedSentinel
          ? this.dianonimkanPada
          : dianonimkanPada,
    );
  }
}
