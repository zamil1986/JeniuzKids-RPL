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

abstract class JejakRingkas
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  JejakRingkas._({
    required this.jenisPerubahan,
    required this.namaPelaku,
    required this.waktu,
  });

  factory JejakRingkas({
    required String jenisPerubahan,
    required String namaPelaku,
    required DateTime waktu,
  }) = _JejakRingkasImpl;

  factory JejakRingkas.fromJson(Map<String, dynamic> jsonSerialization) {
    return JejakRingkas(
      jenisPerubahan: jsonSerialization['jenisPerubahan'] as String,
      namaPelaku: jsonSerialization['namaPelaku'] as String,
      waktu: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['waktu']),
    );
  }

  /// `JenisPerubahan.kode`
  String jenisPerubahan;

  String namaPelaku;

  DateTime waktu;

  /// Returns a shallow copy of this [JejakRingkas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  JejakRingkas copyWith({
    String? jenisPerubahan,
    String? namaPelaku,
    DateTime? waktu,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JejakRingkas',
      'jenisPerubahan': jenisPerubahan,
      'namaPelaku': namaPelaku,
      'waktu': waktu.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JejakRingkas',
      'jenisPerubahan': jenisPerubahan,
      'namaPelaku': namaPelaku,
      'waktu': waktu.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _JejakRingkasImpl extends JejakRingkas {
  _JejakRingkasImpl({
    required String jenisPerubahan,
    required String namaPelaku,
    required DateTime waktu,
  }) : super._(
         jenisPerubahan: jenisPerubahan,
         namaPelaku: namaPelaku,
         waktu: waktu,
       );

  /// Returns a shallow copy of this [JejakRingkas]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  JejakRingkas copyWith({
    String? jenisPerubahan,
    String? namaPelaku,
    DateTime? waktu,
  }) {
    return JejakRingkas(
      jenisPerubahan: jenisPerubahan ?? this.jenisPerubahan,
      namaPelaku: namaPelaku ?? this.namaPelaku,
      waktu: waktu ?? this.waktu,
    );
  }
}
