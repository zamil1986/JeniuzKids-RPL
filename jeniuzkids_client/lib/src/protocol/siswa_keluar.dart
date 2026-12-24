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
import 'jejak_ringkas.dart' as _i7t85psr;

abstract class SiswaKeluar
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SiswaKeluar._({
    required this.idSiswa,
    required this.namaLengkap,
    required this.namaRombel,
    required this.statusKeanggotaan,
    required this.sudahDianonimkan,
    this.jejakTerakhir,
  });

  factory SiswaKeluar({
    required _isc.UuidValue idSiswa,
    required String namaLengkap,
    required String namaRombel,
    required String statusKeanggotaan,
    required bool sudahDianonimkan,
    _i7t85psr.JejakRingkas? jejakTerakhir,
  }) = _SiswaKeluarImpl;

  factory SiswaKeluar.fromJson(Map<String, dynamic> jsonSerialization) {
    return SiswaKeluar(
      idSiswa: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idSiswa'],
      ),
      namaLengkap: jsonSerialization['namaLengkap'] as String,
      namaRombel: jsonSerialization['namaRombel'] as String,
      statusKeanggotaan: jsonSerialization['statusKeanggotaan'] as String,
      sudahDianonimkan: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['sudahDianonimkan'],
      ),
      jejakTerakhir: jsonSerialization['jejakTerakhir'] == null
          ? null
          : _ijo09xsh.Protocol().deserialize<_i7t85psr.JejakRingkas>(
              jsonSerialization['jejakTerakhir'],
            ),
    );
  }

  _isc.UuidValue idSiswa;

  /// Pseudonim bila sudah dianonimkan.
  String namaLengkap;

  String namaRombel;

  /// `StatusKeanggotaan.kode`: `LULUS` atau `PINDAH`.
  String statusKeanggotaan;

  bool sudahDianonimkan;

  /// Jejak Perubahan terbaru; null bila tidak ada.
  _i7t85psr.JejakRingkas? jejakTerakhir;

  /// Returns a shallow copy of this [SiswaKeluar]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SiswaKeluar copyWith({
    _isc.UuidValue? idSiswa,
    String? namaLengkap,
    String? namaRombel,
    String? statusKeanggotaan,
    bool? sudahDianonimkan,
    _i7t85psr.JejakRingkas? jejakTerakhir =
        const _UndefinedSiswaKeluar$jejakTerakhir(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SiswaKeluar',
      'idSiswa': idSiswa.toJson(),
      'namaLengkap': namaLengkap,
      'namaRombel': namaRombel,
      'statusKeanggotaan': statusKeanggotaan,
      'sudahDianonimkan': sudahDianonimkan,
      if (jejakTerakhir != null) 'jejakTerakhir': jejakTerakhir?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SiswaKeluar',
      'idSiswa': idSiswa.toJson(),
      'namaLengkap': namaLengkap,
      'namaRombel': namaRombel,
      'statusKeanggotaan': statusKeanggotaan,
      'sudahDianonimkan': sudahDianonimkan,
      if (jejakTerakhir != null)
        'jejakTerakhir': jejakTerakhir?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedSiswaKeluar$jejakTerakhir extends _isc.UndefinedSentinel
    implements _i7t85psr.JejakRingkas {
  const _UndefinedSiswaKeluar$jejakTerakhir();
}

class _SiswaKeluarImpl extends SiswaKeluar {
  _SiswaKeluarImpl({
    required _isc.UuidValue idSiswa,
    required String namaLengkap,
    required String namaRombel,
    required String statusKeanggotaan,
    required bool sudahDianonimkan,
    _i7t85psr.JejakRingkas? jejakTerakhir,
  }) : super._(
         idSiswa: idSiswa,
         namaLengkap: namaLengkap,
         namaRombel: namaRombel,
         statusKeanggotaan: statusKeanggotaan,
         sudahDianonimkan: sudahDianonimkan,
         jejakTerakhir: jejakTerakhir,
       );

  /// Returns a shallow copy of this [SiswaKeluar]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SiswaKeluar copyWith({
    _isc.UuidValue? idSiswa,
    String? namaLengkap,
    String? namaRombel,
    String? statusKeanggotaan,
    bool? sudahDianonimkan,
    _i7t85psr.JejakRingkas? jejakTerakhir =
        const _UndefinedSiswaKeluar$jejakTerakhir(),
  }) {
    return SiswaKeluar(
      idSiswa: idSiswa ?? this.idSiswa,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      namaRombel: namaRombel ?? this.namaRombel,
      statusKeanggotaan: statusKeanggotaan ?? this.statusKeanggotaan,
      sudahDianonimkan: sudahDianonimkan ?? this.sudahDianonimkan,
      jejakTerakhir: jejakTerakhir is _isc.UndefinedSentinel
          ? this.jejakTerakhir?.copyWith()
          : jejakTerakhir,
    );
  }
}
