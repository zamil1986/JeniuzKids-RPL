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
import 'status_bab_profil.dart' as _iijpjqfq;

abstract class ProfilAnakPerangkat
    implements _is.SerializableModel, _is.ProtocolSerialization {
  ProfilAnakPerangkat._({
    required this.idSiswa,
    required this.namaPanggilan,
    required this.namaRombel,
    this.idLevelAktif,
    required this.statusBelajar,
    required this.persentaseProgres,
    required this.pinHash,
    required this.pinSalt,
    required this.statusPersetujuan,
    required this.izinBerbagiTbm,
    required this.statusBab,
    this.ukuranPaketKb,
  });

  factory ProfilAnakPerangkat({
    required _is.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required String pinHash,
    required String pinSalt,
    required String statusPersetujuan,
    required bool izinBerbagiTbm,
    required List<_iijpjqfq.StatusBabProfil> statusBab,
    int? ukuranPaketKb,
  }) = _ProfilAnakPerangkatImpl;

  factory ProfilAnakPerangkat.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfilAnakPerangkat(
      idSiswa: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      namaRombel: jsonSerialization['namaRombel'] as String,
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num)
          .toDouble(),
      pinHash: jsonSerialization['pinHash'] as String,
      pinSalt: jsonSerialization['pinSalt'] as String,
      statusPersetujuan: jsonSerialization['statusPersetujuan'] as String,
      izinBerbagiTbm: _is.BoolJsonExtension.fromJson(
        jsonSerialization['izinBerbagiTbm'],
      ),
      statusBab: _iz87jvfn.Protocol()
          .deserialize<List<_iijpjqfq.StatusBabProfil>>(
            jsonSerialization['statusBab'],
          ),
      ukuranPaketKb: jsonSerialization['ukuranPaketKb'] as int?,
    );
  }

  _is.UuidValue idSiswa;

  String namaPanggilan;

  String namaRombel;

  /// `Level.kode`; kosong sampai asesmen awal disahkan.
  String? idLevelAktif;

  String statusBelajar;

  double persentaseProgres;

  String pinHash;

  String pinSalt;

  String statusPersetujuan;

  bool izinBerbagiTbm;

  /// Status bab di level aktif. Bab tanpa baris tidak dikirim.
  List<_iijpjqfq.StatusBabProfil> statusBab;

  /// Perkiraan ukuran Paket Offline level aktif, untuk ditampilkan sebelum
  /// diunduh. Kosong bila belum ada level atau babnya.
  int? ukuranPaketKb;

  /// Returns a shallow copy of this [ProfilAnakPerangkat]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ProfilAnakPerangkat copyWith({
    _is.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    String? pinHash,
    String? pinSalt,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    List<_iijpjqfq.StatusBabProfil>? statusBab,
    int? ukuranPaketKb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfilAnakPerangkat',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'pinHash': pinHash,
      'pinSalt': pinSalt,
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      'statusBab': statusBab.toJson(valueToJson: (v) => v.toJson()),
      if (ukuranPaketKb != null) 'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfilAnakPerangkat',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'pinHash': pinHash,
      'pinSalt': pinSalt,
      'statusPersetujuan': statusPersetujuan,
      'izinBerbagiTbm': izinBerbagiTbm,
      'statusBab': statusBab.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (ukuranPaketKb != null) 'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfilAnakPerangkatImpl extends ProfilAnakPerangkat {
  _ProfilAnakPerangkatImpl({
    required _is.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required String pinHash,
    required String pinSalt,
    required String statusPersetujuan,
    required bool izinBerbagiTbm,
    required List<_iijpjqfq.StatusBabProfil> statusBab,
    int? ukuranPaketKb,
  }) : super._(
         idSiswa: idSiswa,
         namaPanggilan: namaPanggilan,
         namaRombel: namaRombel,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         pinHash: pinHash,
         pinSalt: pinSalt,
         statusPersetujuan: statusPersetujuan,
         izinBerbagiTbm: izinBerbagiTbm,
         statusBab: statusBab,
         ukuranPaketKb: ukuranPaketKb,
       );

  /// Returns a shallow copy of this [ProfilAnakPerangkat]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ProfilAnakPerangkat copyWith({
    _is.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    String? pinHash,
    String? pinSalt,
    String? statusPersetujuan,
    bool? izinBerbagiTbm,
    List<_iijpjqfq.StatusBabProfil>? statusBab,
    Object? ukuranPaketKb = _Undefined,
  }) {
    return ProfilAnakPerangkat(
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      namaRombel: namaRombel ?? this.namaRombel,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
      izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
      statusBab:
          statusBab ?? this.statusBab.map((e0) => e0.copyWith()).toList(),
      ukuranPaketKb: ukuranPaketKb is int? ? ukuranPaketKb : this.ukuranPaketKb,
    );
  }
}
