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

abstract class RombelSekolah
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RombelSekolah._({
    required this.idRombel,
    required this.namaRombel,
    required this.tingkatKelas,
    required this.tahunAjaran,
    required this.namaGuru,
    required this.kuotaMaksimal,
    required this.jumlahSiswaAktif,
    required this.kuotaDipatuhi,
    required this.jumlahDisetujui,
    required this.persentasePersetujuan,
    required this.belumAsesmenAwal,
    required this.jumlahLevel1,
    required this.jumlahLevel2,
    required this.jumlahLevel3,
  });

  factory RombelSekolah({
    required _isc.UuidValue idRombel,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    required String namaGuru,
    required int kuotaMaksimal,
    required int jumlahSiswaAktif,
    required bool kuotaDipatuhi,
    required int jumlahDisetujui,
    required double persentasePersetujuan,
    required int belumAsesmenAwal,
    required int jumlahLevel1,
    required int jumlahLevel2,
    required int jumlahLevel3,
  }) = _RombelSekolahImpl;

  factory RombelSekolah.fromJson(Map<String, dynamic> jsonSerialization) {
    return RombelSekolah(
      idRombel: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['idRombel'],
      ),
      namaRombel: jsonSerialization['namaRombel'] as String,
      tingkatKelas: jsonSerialization['tingkatKelas'] as int,
      tahunAjaran: jsonSerialization['tahunAjaran'] as String,
      namaGuru: jsonSerialization['namaGuru'] as String,
      kuotaMaksimal: jsonSerialization['kuotaMaksimal'] as int,
      jumlahSiswaAktif: jsonSerialization['jumlahSiswaAktif'] as int,
      kuotaDipatuhi: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['kuotaDipatuhi'],
      ),
      jumlahDisetujui: jsonSerialization['jumlahDisetujui'] as int,
      persentasePersetujuan: (jsonSerialization['persentasePersetujuan'] as num)
          .toDouble(),
      belumAsesmenAwal: jsonSerialization['belumAsesmenAwal'] as int,
      jumlahLevel1: jsonSerialization['jumlahLevel1'] as int,
      jumlahLevel2: jsonSerialization['jumlahLevel2'] as int,
      jumlahLevel3: jsonSerialization['jumlahLevel3'] as int,
    );
  }

  _isc.UuidValue idRombel;

  String namaRombel;

  int tingkatKelas;

  String tahunAjaran;

  String namaGuru;

  int kuotaMaksimal;

  int jumlahSiswaAktif;

  bool kuotaDipatuhi;

  /// Siswa aktif yang persetujuan walinya `DISETUJUI`.
  int jumlahDisetujui;

  /// Persen dua desimal; 0 bila rombel tanpa siswa aktif.
  double persentasePersetujuan;

  int belumAsesmenAwal;

  int jumlahLevel1;

  int jumlahLevel2;

  int jumlahLevel3;

  /// Returns a shallow copy of this [RombelSekolah]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RombelSekolah copyWith({
    _isc.UuidValue? idRombel,
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    String? namaGuru,
    int? kuotaMaksimal,
    int? jumlahSiswaAktif,
    bool? kuotaDipatuhi,
    int? jumlahDisetujui,
    double? persentasePersetujuan,
    int? belumAsesmenAwal,
    int? jumlahLevel1,
    int? jumlahLevel2,
    int? jumlahLevel3,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RombelSekolah',
      'idRombel': idRombel.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'namaGuru': namaGuru,
      'kuotaMaksimal': kuotaMaksimal,
      'jumlahSiswaAktif': jumlahSiswaAktif,
      'kuotaDipatuhi': kuotaDipatuhi,
      'jumlahDisetujui': jumlahDisetujui,
      'persentasePersetujuan': persentasePersetujuan,
      'belumAsesmenAwal': belumAsesmenAwal,
      'jumlahLevel1': jumlahLevel1,
      'jumlahLevel2': jumlahLevel2,
      'jumlahLevel3': jumlahLevel3,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RombelSekolah',
      'idRombel': idRombel.toJson(),
      'namaRombel': namaRombel,
      'tingkatKelas': tingkatKelas,
      'tahunAjaran': tahunAjaran,
      'namaGuru': namaGuru,
      'kuotaMaksimal': kuotaMaksimal,
      'jumlahSiswaAktif': jumlahSiswaAktif,
      'kuotaDipatuhi': kuotaDipatuhi,
      'jumlahDisetujui': jumlahDisetujui,
      'persentasePersetujuan': persentasePersetujuan,
      'belumAsesmenAwal': belumAsesmenAwal,
      'jumlahLevel1': jumlahLevel1,
      'jumlahLevel2': jumlahLevel2,
      'jumlahLevel3': jumlahLevel3,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RombelSekolahImpl extends RombelSekolah {
  _RombelSekolahImpl({
    required _isc.UuidValue idRombel,
    required String namaRombel,
    required int tingkatKelas,
    required String tahunAjaran,
    required String namaGuru,
    required int kuotaMaksimal,
    required int jumlahSiswaAktif,
    required bool kuotaDipatuhi,
    required int jumlahDisetujui,
    required double persentasePersetujuan,
    required int belumAsesmenAwal,
    required int jumlahLevel1,
    required int jumlahLevel2,
    required int jumlahLevel3,
  }) : super._(
         idRombel: idRombel,
         namaRombel: namaRombel,
         tingkatKelas: tingkatKelas,
         tahunAjaran: tahunAjaran,
         namaGuru: namaGuru,
         kuotaMaksimal: kuotaMaksimal,
         jumlahSiswaAktif: jumlahSiswaAktif,
         kuotaDipatuhi: kuotaDipatuhi,
         jumlahDisetujui: jumlahDisetujui,
         persentasePersetujuan: persentasePersetujuan,
         belumAsesmenAwal: belumAsesmenAwal,
         jumlahLevel1: jumlahLevel1,
         jumlahLevel2: jumlahLevel2,
         jumlahLevel3: jumlahLevel3,
       );

  /// Returns a shallow copy of this [RombelSekolah]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RombelSekolah copyWith({
    _isc.UuidValue? idRombel,
    String? namaRombel,
    int? tingkatKelas,
    String? tahunAjaran,
    String? namaGuru,
    int? kuotaMaksimal,
    int? jumlahSiswaAktif,
    bool? kuotaDipatuhi,
    int? jumlahDisetujui,
    double? persentasePersetujuan,
    int? belumAsesmenAwal,
    int? jumlahLevel1,
    int? jumlahLevel2,
    int? jumlahLevel3,
  }) {
    return RombelSekolah(
      idRombel: idRombel ?? this.idRombel,
      namaRombel: namaRombel ?? this.namaRombel,
      tingkatKelas: tingkatKelas ?? this.tingkatKelas,
      tahunAjaran: tahunAjaran ?? this.tahunAjaran,
      namaGuru: namaGuru ?? this.namaGuru,
      kuotaMaksimal: kuotaMaksimal ?? this.kuotaMaksimal,
      jumlahSiswaAktif: jumlahSiswaAktif ?? this.jumlahSiswaAktif,
      kuotaDipatuhi: kuotaDipatuhi ?? this.kuotaDipatuhi,
      jumlahDisetujui: jumlahDisetujui ?? this.jumlahDisetujui,
      persentasePersetujuan:
          persentasePersetujuan ?? this.persentasePersetujuan,
      belumAsesmenAwal: belumAsesmenAwal ?? this.belumAsesmenAwal,
      jumlahLevel1: jumlahLevel1 ?? this.jumlahLevel1,
      jumlahLevel2: jumlahLevel2 ?? this.jumlahLevel2,
      jumlahLevel3: jumlahLevel3 ?? this.jumlahLevel3,
    );
  }
}
