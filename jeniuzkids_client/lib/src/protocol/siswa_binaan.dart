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
import 'bab_belum_tuntas.dart' as _ii6k2x8b;

abstract class SiswaBinaan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SiswaBinaan._({
    required this.idSiswa,
    required this.namaPanggilan,
    required this.namaRombel,
    this.idLevelAktif,
    required this.statusBelajar,
    required this.persentaseProgres,
    required this.babBelumTuntas,
  });

  factory SiswaBinaan({
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required List<_ii6k2x8b.BabBelumTuntas> babBelumTuntas,
  }) = _SiswaBinaanImpl;

  factory SiswaBinaan.fromJson(Map<String, dynamic> jsonSerialization) {
    return SiswaBinaan(
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      namaPanggilan: jsonSerialization['namaPanggilan'] as String,
      namaRombel: jsonSerialization['namaRombel'] as String,
      idLevelAktif: jsonSerialization['idLevelAktif'] as String?,
      statusBelajar: jsonSerialization['statusBelajar'] as String,
      persentaseProgres: (jsonSerialization['persentaseProgres'] as num)
          .toDouble(),
      babBelumTuntas: _ijo09xsh.Protocol()
          .deserialize<List<_ii6k2x8b.BabBelumTuntas>>(
            jsonSerialization['babBelumTuntas'],
          ),
    );
  }

  _isc.UuidValue idSiswa;

  String namaPanggilan;

  String namaRombel;

  /// `Level.kode`; kosong sampai asesmen awal disahkan.
  String? idLevelAktif;

  String statusBelajar;

  double persentaseProgres;

  /// Bab level aktif yang belum tuntas, urut nomor bab.
  List<_ii6k2x8b.BabBelumTuntas> babBelumTuntas;

  /// Returns a shallow copy of this [SiswaBinaan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SiswaBinaan copyWith({
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    String? idLevelAktif,
    String? statusBelajar,
    double? persentaseProgres,
    List<_ii6k2x8b.BabBelumTuntas>? babBelumTuntas,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SiswaBinaan',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'babBelumTuntas': babBelumTuntas.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SiswaBinaan',
      'idSiswa': idSiswa.toJson(),
      'namaPanggilan': namaPanggilan,
      'namaRombel': namaRombel,
      if (idLevelAktif != null) 'idLevelAktif': idLevelAktif,
      'statusBelajar': statusBelajar,
      'persentaseProgres': persentaseProgres,
      'babBelumTuntas': babBelumTuntas.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SiswaBinaanImpl extends SiswaBinaan {
  _SiswaBinaanImpl({
    required _isc.UuidValue idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    String? idLevelAktif,
    required String statusBelajar,
    required double persentaseProgres,
    required List<_ii6k2x8b.BabBelumTuntas> babBelumTuntas,
  }) : super._(
         idSiswa: idSiswa,
         namaPanggilan: namaPanggilan,
         namaRombel: namaRombel,
         idLevelAktif: idLevelAktif,
         statusBelajar: statusBelajar,
         persentaseProgres: persentaseProgres,
         babBelumTuntas: babBelumTuntas,
       );

  /// Returns a shallow copy of this [SiswaBinaan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SiswaBinaan copyWith({
    _isc.UuidValue? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    Object? idLevelAktif = _Undefined,
    String? statusBelajar,
    double? persentaseProgres,
    List<_ii6k2x8b.BabBelumTuntas>? babBelumTuntas,
  }) {
    return SiswaBinaan(
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      namaRombel: namaRombel ?? this.namaRombel,
      idLevelAktif: idLevelAktif is String? ? idLevelAktif : this.idLevelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      babBelumTuntas:
          babBelumTuntas ??
          this.babBelumTuntas.map((e0) => e0.copyWith()).toList(),
    );
  }
}
