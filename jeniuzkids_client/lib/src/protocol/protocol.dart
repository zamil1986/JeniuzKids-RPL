/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'galat_jeniuzkids.dart' as _il5xf3vz;
import 'hasil_login.dart' as _i8ygdml8;
import 'jawaban_sesi.dart' as _ik4bshbc;
import 'jejak_perubahan.dart' as _i25hr5gz;
import 'level_pembelajaran.dart' as _iyivjlai;
import 'materi_bab.dart' as _i3hf9ts8;
import 'persetujuan_wali.dart' as _iyznchs6;
import 'riwayat_asesmen.dart' as _ih6po2fq;
import 'riwayat_latihan.dart' as _iiobrg3q;
import 'rombel.dart' as _iqc9upb4;
import 'sesi_asesmen_ulang.dart' as _isu1c9hn;
import 'siswa.dart' as _ijkgezli;
import 'soal.dart' as _icz042aj;
import 'status_bab_siswa.dart' as _icdt435a;
export 'galat_jeniuzkids.dart';
export 'hasil_login.dart';
export 'jawaban_sesi.dart';
export 'jejak_perubahan.dart';
export 'level_pembelajaran.dart';
export 'materi_bab.dart';
export 'persetujuan_wali.dart';
export 'riwayat_asesmen.dart';
export 'riwayat_latihan.dart';
export 'rombel.dart';
export 'sesi_asesmen_ulang.dart';
export 'siswa.dart';
export 'soal.dart';
export 'status_bab_siswa.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_il5xf3vz.GalatJeniuzKids>,
          _isc.getType<_i8ygdml8.HasilLogin>,
          _isc.getType<_ik4bshbc.JawabanSesi>,
          _isc.getType<_i25hr5gz.JejakPerubahan>,
          _isc.getType<_iyivjlai.LevelPembelajaran>,
          _isc.getType<_i3hf9ts8.MateriBab>,
          _isc.getType<_iyznchs6.PersetujuanWali>,
          _isc.getType<_ih6po2fq.RiwayatAsesmen>,
          _isc.getType<_iiobrg3q.RiwayatLatihan>,
          _isc.getType<_iqc9upb4.Rombel>,
          _isc.getType<_isu1c9hn.SesiAsesmenUlang>,
          _isc.getType<_ijkgezli.Siswa>,
          _isc.getType<_icz042aj.Soal>,
          _isc.getType<_icdt435a.StatusBabSiswa>,
          _isc.getType<_il5xf3vz.GalatJeniuzKids?>,
          _isc.getType<_i8ygdml8.HasilLogin?>,
          _isc.getType<_ik4bshbc.JawabanSesi?>,
          _isc.getType<_i25hr5gz.JejakPerubahan?>,
          _isc.getType<_iyivjlai.LevelPembelajaran?>,
          _isc.getType<_i3hf9ts8.MateriBab?>,
          _isc.getType<_iyznchs6.PersetujuanWali?>,
          _isc.getType<_ih6po2fq.RiwayatAsesmen?>,
          _isc.getType<_iiobrg3q.RiwayatLatihan?>,
          _isc.getType<_iqc9upb4.Rombel?>,
          _isc.getType<_isu1c9hn.SesiAsesmenUlang?>,
          _isc.getType<_ijkgezli.Siswa?>,
          _isc.getType<_icz042aj.Soal?>,
          _isc.getType<_icdt435a.StatusBabSiswa?>,
          _isc.getType<Map<String, double>>,
          _isc.getType<Map<String, double>?>,
          _isc.getType<List<_ik4bshbc.JawabanSesi>>,
          _isc.getType<List<_ik4bshbc.JawabanSesi>?>,
        ],
        modules: const [_iacc.Protocol.new],
        classNames: const [
          'GalatJeniuzKids',
          'HasilLogin',
          'JawabanSesi',
          'JejakPerubahan',
          'LevelPembelajaran',
          'MateriBab',
          'PersetujuanWali',
          'RiwayatAsesmen',
          'RiwayatLatihan',
          'Rombel',
          'SesiAsesmenUlang',
          'Siswa',
          'Soal',
          'StatusBabSiswa',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _il5xf3vz.GalatJeniuzKids) {
      return _il5xf3vz.GalatJeniuzKids.fromJson(data) as T;
    }
    if (t == _i8ygdml8.HasilLogin) {
      return _i8ygdml8.HasilLogin.fromJson(data) as T;
    }
    if (t == _ik4bshbc.JawabanSesi) {
      return _ik4bshbc.JawabanSesi.fromJson(data) as T;
    }
    if (t == _i25hr5gz.JejakPerubahan) {
      return _i25hr5gz.JejakPerubahan.fromJson(data) as T;
    }
    if (t == _iyivjlai.LevelPembelajaran) {
      return _iyivjlai.LevelPembelajaran.fromJson(data) as T;
    }
    if (t == _i3hf9ts8.MateriBab) {
      return _i3hf9ts8.MateriBab.fromJson(data) as T;
    }
    if (t == _iyznchs6.PersetujuanWali) {
      return _iyznchs6.PersetujuanWali.fromJson(data) as T;
    }
    if (t == _ih6po2fq.RiwayatAsesmen) {
      return _ih6po2fq.RiwayatAsesmen.fromJson(data) as T;
    }
    if (t == _iiobrg3q.RiwayatLatihan) {
      return _iiobrg3q.RiwayatLatihan.fromJson(data) as T;
    }
    if (t == _iqc9upb4.Rombel) {
      return _iqc9upb4.Rombel.fromJson(data) as T;
    }
    if (t == _isu1c9hn.SesiAsesmenUlang) {
      return _isu1c9hn.SesiAsesmenUlang.fromJson(data) as T;
    }
    if (t == _ijkgezli.Siswa) {
      return _ijkgezli.Siswa.fromJson(data) as T;
    }
    if (t == _icz042aj.Soal) {
      return _icz042aj.Soal.fromJson(data) as T;
    }
    if (t == _icdt435a.StatusBabSiswa) {
      return _icdt435a.StatusBabSiswa.fromJson(data) as T;
    }
    if (t == _isc.getType<_il5xf3vz.GalatJeniuzKids?>()) {
      return (data != null ? _il5xf3vz.GalatJeniuzKids.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8ygdml8.HasilLogin?>()) {
      return (data != null ? _i8ygdml8.HasilLogin.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ik4bshbc.JawabanSesi?>()) {
      return (data != null ? _ik4bshbc.JawabanSesi.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i25hr5gz.JejakPerubahan?>()) {
      return (data != null ? _i25hr5gz.JejakPerubahan.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyivjlai.LevelPembelajaran?>()) {
      return (data != null ? _iyivjlai.LevelPembelajaran.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3hf9ts8.MateriBab?>()) {
      return (data != null ? _i3hf9ts8.MateriBab.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iyznchs6.PersetujuanWali?>()) {
      return (data != null ? _iyznchs6.PersetujuanWali.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ih6po2fq.RiwayatAsesmen?>()) {
      return (data != null ? _ih6po2fq.RiwayatAsesmen.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iiobrg3q.RiwayatLatihan?>()) {
      return (data != null ? _iiobrg3q.RiwayatLatihan.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqc9upb4.Rombel?>()) {
      return (data != null ? _iqc9upb4.Rombel.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isu1c9hn.SesiAsesmenUlang?>()) {
      return (data != null ? _isu1c9hn.SesiAsesmenUlang.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijkgezli.Siswa?>()) {
      return (data != null ? _ijkgezli.Siswa.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icz042aj.Soal?>()) {
      return (data != null ? _icz042aj.Soal.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icdt435a.StatusBabSiswa?>()) {
      return (data != null ? _icdt435a.StatusBabSiswa.fromJson(data) : null)
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == _isc.getType<Map<String, double>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<double>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_ik4bshbc.JawabanSesi>) {
      return (data as List)
              .map((e) => deserialize<_ik4bshbc.JawabanSesi>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_ik4bshbc.JawabanSesi>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ik4bshbc.JawabanSesi>(e))
                    .toList()
              : null)
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _il5xf3vz.GalatJeniuzKids => 'GalatJeniuzKids',
      _i8ygdml8.HasilLogin => 'HasilLogin',
      _ik4bshbc.JawabanSesi => 'JawabanSesi',
      _i25hr5gz.JejakPerubahan => 'JejakPerubahan',
      _iyivjlai.LevelPembelajaran => 'LevelPembelajaran',
      _i3hf9ts8.MateriBab => 'MateriBab',
      _iyznchs6.PersetujuanWali => 'PersetujuanWali',
      _ih6po2fq.RiwayatAsesmen => 'RiwayatAsesmen',
      _iiobrg3q.RiwayatLatihan => 'RiwayatLatihan',
      _iqc9upb4.Rombel => 'Rombel',
      _isu1c9hn.SesiAsesmenUlang => 'SesiAsesmenUlang',
      _ijkgezli.Siswa => 'Siswa',
      _icz042aj.Soal => 'Soal',
      _icdt435a.StatusBabSiswa => 'StatusBabSiswa',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('jeniuzkids.', '');
    }

    switch (data) {
      case _il5xf3vz.GalatJeniuzKids():
        return 'GalatJeniuzKids';
      case _i8ygdml8.HasilLogin():
        return 'HasilLogin';
      case _ik4bshbc.JawabanSesi():
        return 'JawabanSesi';
      case _i25hr5gz.JejakPerubahan():
        return 'JejakPerubahan';
      case _iyivjlai.LevelPembelajaran():
        return 'LevelPembelajaran';
      case _i3hf9ts8.MateriBab():
        return 'MateriBab';
      case _iyznchs6.PersetujuanWali():
        return 'PersetujuanWali';
      case _ih6po2fq.RiwayatAsesmen():
        return 'RiwayatAsesmen';
      case _iiobrg3q.RiwayatLatihan():
        return 'RiwayatLatihan';
      case _iqc9upb4.Rombel():
        return 'Rombel';
      case _isu1c9hn.SesiAsesmenUlang():
        return 'SesiAsesmenUlang';
      case _ijkgezli.Siswa():
        return 'Siswa';
      case _icz042aj.Soal():
        return 'Soal';
      case _icdt435a.StatusBabSiswa():
        return 'StatusBabSiswa';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'GalatJeniuzKids') {
      return deserialize<_il5xf3vz.GalatJeniuzKids>(data['data']);
    }
    if (dataClassName == 'HasilLogin') {
      return deserialize<_i8ygdml8.HasilLogin>(data['data']);
    }
    if (dataClassName == 'JawabanSesi') {
      return deserialize<_ik4bshbc.JawabanSesi>(data['data']);
    }
    if (dataClassName == 'JejakPerubahan') {
      return deserialize<_i25hr5gz.JejakPerubahan>(data['data']);
    }
    if (dataClassName == 'LevelPembelajaran') {
      return deserialize<_iyivjlai.LevelPembelajaran>(data['data']);
    }
    if (dataClassName == 'MateriBab') {
      return deserialize<_i3hf9ts8.MateriBab>(data['data']);
    }
    if (dataClassName == 'PersetujuanWali') {
      return deserialize<_iyznchs6.PersetujuanWali>(data['data']);
    }
    if (dataClassName == 'RiwayatAsesmen') {
      return deserialize<_ih6po2fq.RiwayatAsesmen>(data['data']);
    }
    if (dataClassName == 'RiwayatLatihan') {
      return deserialize<_iiobrg3q.RiwayatLatihan>(data['data']);
    }
    if (dataClassName == 'Rombel') {
      return deserialize<_iqc9upb4.Rombel>(data['data']);
    }
    if (dataClassName == 'SesiAsesmenUlang') {
      return deserialize<_isu1c9hn.SesiAsesmenUlang>(data['data']);
    }
    if (dataClassName == 'Siswa') {
      return deserialize<_ijkgezli.Siswa>(data['data']);
    }
    if (dataClassName == 'Soal') {
      return deserialize<_icz042aj.Soal>(data['data']);
    }
    if (dataClassName == 'StatusBabSiswa') {
      return deserialize<_icdt435a.StatusBabSiswa>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacc.Protocol().registerHostProtocol('jeniuzkids', this);
  }

  @override
  String getModuleName() => 'jeniuzkids';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
