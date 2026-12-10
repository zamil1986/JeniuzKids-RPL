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
import 'percobaan_ditolak.dart' as _i4bqn1uw;
import 'ringkasan_siswa.dart' as _ij343wox;

abstract class HasilSinkron
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HasilSinkron._({
    required this.ackIds,
    required this.ditolak,
    required this.ringkasanSiswa,
    required this.profilDicabut,
  });

  factory HasilSinkron({
    required List<_isc.UuidValue> ackIds,
    required List<_i4bqn1uw.PercobaanDitolak> ditolak,
    required List<_ij343wox.RingkasanSiswa> ringkasanSiswa,
    required List<_isc.UuidValue> profilDicabut,
  }) = _HasilSinkronImpl;

  factory HasilSinkron.fromJson(Map<String, dynamic> jsonSerialization) {
    return HasilSinkron(
      ackIds: _ijo09xsh.Protocol().deserialize<List<_isc.UuidValue>>(
        jsonSerialization['ackIds'],
      ),
      ditolak: _ijo09xsh.Protocol()
          .deserialize<List<_i4bqn1uw.PercobaanDitolak>>(
            jsonSerialization['ditolak'],
          ),
      ringkasanSiswa: _ijo09xsh.Protocol()
          .deserialize<List<_ij343wox.RingkasanSiswa>>(
            jsonSerialization['ringkasanSiswa'],
          ),
      profilDicabut: _ijo09xsh.Protocol().deserialize<List<_isc.UuidValue>>(
        jsonSerialization['profilDicabut'],
      ),
    );
  }

  /// Percobaan yang sudah tersimpan di server, termasuk kiriman ulang.
  List<_isc.UuidValue> ackIds;

  List<_i4bqn1uw.PercobaanDitolak> ditolak;

  /// Siswa di batch yang masih boleh didampingi pengirim.
  List<_ij343wox.RingkasanSiswa> ringkasanSiswa;

  /// Id siswa di batch yang profilnya harus dihapus dari HP pengirim.
  List<_isc.UuidValue> profilDicabut;

  /// Returns a shallow copy of this [HasilSinkron]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HasilSinkron copyWith({
    List<_isc.UuidValue>? ackIds,
    List<_i4bqn1uw.PercobaanDitolak>? ditolak,
    List<_ij343wox.RingkasanSiswa>? ringkasanSiswa,
    List<_isc.UuidValue>? profilDicabut,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HasilSinkron',
      'ackIds': ackIds.toJson(valueToJson: (v) => v.toJson()),
      'ditolak': ditolak.toJson(valueToJson: (v) => v.toJson()),
      'ringkasanSiswa': ringkasanSiswa.toJson(valueToJson: (v) => v.toJson()),
      'profilDicabut': profilDicabut.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HasilSinkron',
      'ackIds': ackIds.toJson(valueToJson: (v) => v.toJson()),
      'ditolak': ditolak.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'ringkasanSiswa': ringkasanSiswa.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'profilDicabut': profilDicabut.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _HasilSinkronImpl extends HasilSinkron {
  _HasilSinkronImpl({
    required List<_isc.UuidValue> ackIds,
    required List<_i4bqn1uw.PercobaanDitolak> ditolak,
    required List<_ij343wox.RingkasanSiswa> ringkasanSiswa,
    required List<_isc.UuidValue> profilDicabut,
  }) : super._(
         ackIds: ackIds,
         ditolak: ditolak,
         ringkasanSiswa: ringkasanSiswa,
         profilDicabut: profilDicabut,
       );

  /// Returns a shallow copy of this [HasilSinkron]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HasilSinkron copyWith({
    List<_isc.UuidValue>? ackIds,
    List<_i4bqn1uw.PercobaanDitolak>? ditolak,
    List<_ij343wox.RingkasanSiswa>? ringkasanSiswa,
    List<_isc.UuidValue>? profilDicabut,
  }) {
    return HasilSinkron(
      ackIds: ackIds ?? this.ackIds.map((e0) => e0).toList(),
      ditolak: ditolak ?? this.ditolak.map((e0) => e0.copyWith()).toList(),
      ringkasanSiswa:
          ringkasanSiswa ??
          this.ringkasanSiswa.map((e0) => e0.copyWith()).toList(),
      profilDicabut:
          profilDicabut ?? this.profilDicabut.map((e0) => e0).toList(),
    );
  }
}
