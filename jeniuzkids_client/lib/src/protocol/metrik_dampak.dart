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

abstract class MetrikDampak
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MetrikDampak._({
    required this.jumlahPercobaanDiterima,
    required this.jumlahPerangkat,
    this.sinkronTerakhir,
    required this.jumlahSiapAsesmenUlang,
  });

  factory MetrikDampak({
    required int jumlahPercobaanDiterima,
    required int jumlahPerangkat,
    DateTime? sinkronTerakhir,
    required int jumlahSiapAsesmenUlang,
  }) = _MetrikDampakImpl;

  factory MetrikDampak.fromJson(Map<String, dynamic> jsonSerialization) {
    return MetrikDampak(
      jumlahPercobaanDiterima:
          jsonSerialization['jumlahPercobaanDiterima'] as int,
      jumlahPerangkat: jsonSerialization['jumlahPerangkat'] as int,
      sinkronTerakhir: jsonSerialization['sinkronTerakhir'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['sinkronTerakhir'],
            ),
      jumlahSiapAsesmenUlang:
          jsonSerialization['jumlahSiapAsesmenUlang'] as int,
    );
  }

  /// MD-02: baris `riwayat_latihan`, yaitu percobaan yang diterima server
  /// (ack), termasuk milik siswa yang sudah dianonimkan.
  int jumlahPercobaanDiterima;

  /// MD-02: HP berbeda yang pernah mengirim percobaan.
  int jumlahPerangkat;

  /// MD-02: `waktu_sinkron_server` terbaru; null bila belum ada sinkron.
  DateTime? sinkronTerakhir;

  /// MD-04: siswa aktif yang saat ini Siap Asesmen Ulang; statusnya dihitung
  /// dalam transaksi sinkron yang sama.
  int jumlahSiapAsesmenUlang;

  /// Returns a shallow copy of this [MetrikDampak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MetrikDampak copyWith({
    int? jumlahPercobaanDiterima,
    int? jumlahPerangkat,
    DateTime? sinkronTerakhir = const _isc.$UndefinedDateTime(),
    int? jumlahSiapAsesmenUlang,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MetrikDampak',
      'jumlahPercobaanDiterima': jumlahPercobaanDiterima,
      'jumlahPerangkat': jumlahPerangkat,
      if (sinkronTerakhir != null) 'sinkronTerakhir': sinkronTerakhir?.toJson(),
      'jumlahSiapAsesmenUlang': jumlahSiapAsesmenUlang,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MetrikDampak',
      'jumlahPercobaanDiterima': jumlahPercobaanDiterima,
      'jumlahPerangkat': jumlahPerangkat,
      if (sinkronTerakhir != null) 'sinkronTerakhir': sinkronTerakhir?.toJson(),
      'jumlahSiapAsesmenUlang': jumlahSiapAsesmenUlang,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MetrikDampakImpl extends MetrikDampak {
  _MetrikDampakImpl({
    required int jumlahPercobaanDiterima,
    required int jumlahPerangkat,
    DateTime? sinkronTerakhir,
    required int jumlahSiapAsesmenUlang,
  }) : super._(
         jumlahPercobaanDiterima: jumlahPercobaanDiterima,
         jumlahPerangkat: jumlahPerangkat,
         sinkronTerakhir: sinkronTerakhir,
         jumlahSiapAsesmenUlang: jumlahSiapAsesmenUlang,
       );

  /// Returns a shallow copy of this [MetrikDampak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MetrikDampak copyWith({
    int? jumlahPercobaanDiterima,
    int? jumlahPerangkat,
    DateTime? sinkronTerakhir = const _isc.$UndefinedDateTime(),
    int? jumlahSiapAsesmenUlang,
  }) {
    return MetrikDampak(
      jumlahPercobaanDiterima:
          jumlahPercobaanDiterima ?? this.jumlahPercobaanDiterima,
      jumlahPerangkat: jumlahPerangkat ?? this.jumlahPerangkat,
      sinkronTerakhir: sinkronTerakhir is _isc.UndefinedSentinel
          ? this.sinkronTerakhir
          : sinkronTerakhir,
      jumlahSiapAsesmenUlang:
          jumlahSiapAsesmenUlang ?? this.jumlahSiapAsesmenUlang,
    );
  }
}
