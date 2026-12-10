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
import 'status_bab_profil.dart' as _iijpjqfq;

abstract class RingkasanSiswa
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RingkasanSiswa._({
    required this.idSiswa,
    this.idLevelAktif,
    required this.persentaseProgres,
    required this.statusBelajar,
    required this.statusBab,
  });

  factory RingkasanSiswa({
    required _isc.UuidValue idSiswa,
    String? idLevelAktif,
    required double persentaseProgres,
    required String statusBelajar,
    required List<_iijpjqfq.StatusBabProfil> statusBab,
  }) = _RingkasanSiswaImpl;

  factory RingkasanSiswa.fromJson(Map<String, dynamic> jsonSerialization) {
    return RingkasanSiswa(
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num)
          .toDouble(),
      statusBelajar: jsonSerialization['statusBelajar'] as String,
      statusBab: _ijo09xsh.Protocol()
          .deserialize<List<_iijpjqfq.StatusBabProfil>>(
            jsonSerialization['statusBab'],
          ),
    );
  }

  _isc.UuidValue idSiswa;

  /// `Level.kode`; null bila asesmen awal belum disahkan.
  String? idLevelAktif;

  double persentaseProgres;

  /// `StatusBelajar.kode`.
  String statusBelajar;

  /// Semua bab yang pernah dilatih atau diases, dari semua level.
  List<_iijpjqfq.StatusBabProfil> statusBab;

  /// Returns a shallow copy of this [RingkasanSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RingkasanSiswa copyWith({
    _isc.UuidValue? idSiswa,
    String? idLevelAktif,
    double? persentaseProgres,
    String? statusBelajar,
    List<_iijpjqfq.StatusBabProfil>? statusBab,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RingkasanSiswa',
      'idSiswa': idSiswa.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'persentaseProgres': persentaseProgres,
      'statusBelajar': statusBelajar,
      'statusBab': statusBab.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RingkasanSiswa',
      'idSiswa': idSiswa.toJson(),
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'persentaseProgres': persentaseProgres,
      'statusBelajar': statusBelajar,
      'statusBab': statusBab.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RingkasanSiswaImpl extends RingkasanSiswa {
  _RingkasanSiswaImpl({
    required _isc.UuidValue idSiswa,
    String? idLevelAktif,
    required double persentaseProgres,
    required String statusBelajar,
    required List<_iijpjqfq.StatusBabProfil> statusBab,
  }) : super._(
         idSiswa: idSiswa,
         idLevelAktif: idLevelAktif,
         persentaseProgres: persentaseProgres,
         statusBelajar: statusBelajar,
         statusBab: statusBab,
       );

  /// Returns a shallow copy of this [RingkasanSiswa]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RingkasanSiswa copyWith({
    _isc.UuidValue? idSiswa,
    Object? idLevelAktif = _Undefined,
    double? persentaseProgres,
    String? statusBelajar,
    List<_iijpjqfq.StatusBabProfil>? statusBab,
  }) {
    return RingkasanSiswa(
      idSiswa: idSiswa ?? this.idSiswa,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      statusBab:
          statusBab ?? this.statusBab.map((e0) => e0.copyWith()).toList(),
    );
  }
}
