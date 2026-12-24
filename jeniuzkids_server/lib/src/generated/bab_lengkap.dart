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
import 'isian_bab.dart' as _ixb23gpg;
import 'isian_soal.dart' as _iqyi8l0t;

/// Satu bab beserta semua soalnya untuk formulir Guru Kelas.
abstract class BabLengkap
    implements _is.SerializableModel, _is.ProtocolSerialization {
  BabLengkap._({
    required this.bab,
    required this.soal,
    required this.ukuranPaketKb,
  });

  factory BabLengkap({
    required _ixb23gpg.IsianBab bab,
    required List<_iqyi8l0t.IsianSoal> soal,
    required int ukuranPaketKb,
  }) = _BabLengkapImpl;

  factory BabLengkap.fromJson(Map<String, dynamic> jsonSerialization) {
    return BabLengkap(
      bab: _iz87jvfn.Protocol().deserialize<_ixb23gpg.IsianBab>(
        jsonSerialization['bab'],
      ),
      soal: _iz87jvfn.Protocol().deserialize<List<_iqyi8l0t.IsianSoal>>(
        jsonSerialization['soal'],
      ),
      ukuranPaketKb: jsonSerialization['ukuranPaketKb'] as int,
    );
  }

  _ixb23gpg.IsianBab bab;

  List<_iqyi8l0t.IsianSoal> soal;

  int ukuranPaketKb;

  /// Returns a shallow copy of this [BabLengkap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  BabLengkap copyWith({
    _ixb23gpg.IsianBab? bab,
    List<_iqyi8l0t.IsianSoal>? soal,
    int? ukuranPaketKb,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BabLengkap',
      'bab': bab.toJson(),
      'soal': soal.toJson(valueToJson: (v) => v.toJson()),
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BabLengkap',
      'bab': bab.toJsonForProtocol(),
      'soal': soal.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'ukuranPaketKb': ukuranPaketKb,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _BabLengkapImpl extends BabLengkap {
  _BabLengkapImpl({
    required _ixb23gpg.IsianBab bab,
    required List<_iqyi8l0t.IsianSoal> soal,
    required int ukuranPaketKb,
  }) : super._(
         bab: bab,
         soal: soal,
         ukuranPaketKb: ukuranPaketKb,
       );

  /// Returns a shallow copy of this [BabLengkap]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  BabLengkap copyWith({
    _ixb23gpg.IsianBab? bab,
    List<_iqyi8l0t.IsianSoal>? soal,
    int? ukuranPaketKb,
  }) {
    return BabLengkap(
      bab: bab ?? this.bab.copyWith(),
      soal: soal ?? this.soal.map((e0) => e0.copyWith()).toList(),
      ukuranPaketKb: ukuranPaketKb ?? this.ukuranPaketKb,
    );
  }
}
