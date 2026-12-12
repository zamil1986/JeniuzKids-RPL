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
import 'metrik_dampak.dart' as _iq2nln0h;
import 'rombel_sekolah.dart' as _ifvf4s2h;
import 'siswa_keluar.dart' as _ig9l0q1s;

abstract class DasborSekolah
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DasborSekolah._({
    required this.rombel,
    required this.metrik,
    required this.siswaKeluar,
  });

  factory DasborSekolah({
    required List<_ifvf4s2h.RombelSekolah> rombel,
    required _iq2nln0h.MetrikDampak metrik,
    required List<_ig9l0q1s.SiswaKeluar> siswaKeluar,
  }) = _DasborSekolahImpl;

  factory DasborSekolah.fromJson(Map<String, dynamic> jsonSerialization) {
    return DasborSekolah(
      rombel: _ijo09xsh.Protocol().deserialize<List<_ifvf4s2h.RombelSekolah>>(
        jsonSerialization['rombel'],
      ),
      metrik: _ijo09xsh.Protocol().deserialize<_iq2nln0h.MetrikDampak>(
        jsonSerialization['metrik'],
      ),
      siswaKeluar: _ijo09xsh.Protocol()
          .deserialize<List<_ig9l0q1s.SiswaKeluar>>(
            jsonSerialization['siswaKeluar'],
          ),
    );
  }

  List<_ifvf4s2h.RombelSekolah> rombel;

  _iq2nln0h.MetrikDampak metrik;

  /// Siswa `LULUS` dan `PINDAH`, termasuk yang sudah dianonimkan; urut
  /// rombel lalu nama.
  List<_ig9l0q1s.SiswaKeluar> siswaKeluar;

  /// Returns a shallow copy of this [DasborSekolah]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DasborSekolah copyWith({
    List<_ifvf4s2h.RombelSekolah>? rombel,
    _iq2nln0h.MetrikDampak? metrik,
    List<_ig9l0q1s.SiswaKeluar>? siswaKeluar,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DasborSekolah',
      'rombel': rombel.toJson(valueToJson: (v) => v.toJson()),
      'metrik': metrik.toJson(),
      'siswaKeluar': siswaKeluar.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DasborSekolah',
      'rombel': rombel.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'metrik': metrik.toJsonForProtocol(),
      'siswaKeluar': siswaKeluar.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DasborSekolahImpl extends DasborSekolah {
  _DasborSekolahImpl({
    required List<_ifvf4s2h.RombelSekolah> rombel,
    required _iq2nln0h.MetrikDampak metrik,
    required List<_ig9l0q1s.SiswaKeluar> siswaKeluar,
  }) : super._(
         rombel: rombel,
         metrik: metrik,
         siswaKeluar: siswaKeluar,
       );

  /// Returns a shallow copy of this [DasborSekolah]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DasborSekolah copyWith({
    List<_ifvf4s2h.RombelSekolah>? rombel,
    _iq2nln0h.MetrikDampak? metrik,
    List<_ig9l0q1s.SiswaKeluar>? siswaKeluar,
  }) {
    return DasborSekolah(
      rombel: rombel ?? this.rombel.map((e0) => e0.copyWith()).toList(),
      metrik: metrik ?? this.metrik.copyWith(),
      siswaKeluar:
          siswaKeluar ?? this.siswaKeluar.map((e0) => e0.copyWith()).toList(),
    );
  }
}
