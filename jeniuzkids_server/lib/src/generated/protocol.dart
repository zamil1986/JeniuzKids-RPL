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
import 'package:jeniuzkids_server/src/generated/isian_soal.dart' as _i2nkxq60;
import 'package:jeniuzkids_server/src/generated/jawaban_sesi.dart' as _iig152yn;
import 'package:jeniuzkids_server/src/generated/profil_anak_perangkat.dart'
    as _igcxhurn;
import 'package:jeniuzkids_server/src/generated/ringkasan_bab.dart'
    as _i1725rj3;
import 'package:jeniuzkids_server/src/generated/ringkasan_rombel.dart'
    as _iwj8vu2v;
import 'package:jeniuzkids_server/src/generated/siswa_binaan.dart' as _i0xfjgpj;
import 'package:jeniuzkids_server/src/generated/siswa_rombel.dart' as _i5h7cg4o;
import 'package:jeniuzkids_server/src/generated/soal_diagnostik.dart'
    as _iu54sic8;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'asesmen_rapor.dart' as _irbwxij2;
import 'bab_belum_tuntas.dart' as _ii6k2x8b;
import 'bab_lengkap.dart' as _i72ndifs;
import 'bab_paket.dart' as _ie5ah0za;
import 'bab_rapor.dart' as _ioclkpw2;
import 'batch_latihan.dart' as _i5sii672;
import 'dasbor_sekolah.dart' as _ibir10fb;
import 'data_siswa_baru.dart' as _ij57t0q0;
import 'galat_jeniuzkids.dart' as _il5xf3vz;
import 'hasil_asesmen_awal.dart' as _ib841n3s;
import 'hasil_asesmen_ulang.dart' as _i72uf0pl;
import 'hasil_login.dart' as _i8ygdml8;
import 'hasil_pendaftaran_siswa.dart' as _iec2mrn0;
import 'hasil_sinkron.dart' as _ivvk71di;
import 'isian_bab.dart' as _ixb23gpg;
import 'isian_soal.dart' as _iqyi8l0t;
import 'jawaban_sesi.dart' as _ik4bshbc;
import 'jejak_perubahan.dart' as _i25hr5gz;
import 'jejak_ringkas.dart' as _i7t85psr;
import 'level_pembelajaran.dart' as _iyivjlai;
import 'login_gagal.dart' as _irql0dai;
import 'materi_bab.dart' as _i3hf9ts8;
import 'metrik_dampak.dart' as _iq2nln0h;
import 'paket_offline.dart' as _iym0fnj5;
import 'pengguna.dart' as _ih72qjt8;
import 'percobaan_ditolak.dart' as _i4bqn1uw;
import 'percobaan_kirim.dart' as _ix2cyj2k;
import 'persetujuan_siswa.dart' as _il9n6nk5;
import 'persetujuan_wali.dart' as _iyznchs6;
import 'profil_anak_perangkat.dart' as _i01r05e6;
import 'rapor_siswa.dart' as _imdbyodg;
import 'ringkasan_bab.dart' as _ifx1l2vo;
import 'ringkasan_rombel.dart' as _i6h04wke;
import 'ringkasan_siswa.dart' as _ij343wox;
import 'riwayat_asesmen.dart' as _ih6po2fq;
import 'riwayat_latihan.dart' as _iiobrg3q;
import 'rombel.dart' as _iqc9upb4;
import 'rombel_sekolah.dart' as _ifvf4s2h;
import 'sesi_asesmen_masuk.dart' as _ib61enbf;
import 'sesi_asesmen_ringkas.dart' as _i5v1adcc;
import 'sesi_asesmen_ulang.dart' as _isu1c9hn;
import 'sinkron_perangkat.dart' as _iamy36xm;
import 'siswa.dart' as _ijkgezli;
import 'siswa_binaan.dart' as _izsin0o4;
import 'siswa_keluar.dart' as _ig9l0q1s;
import 'siswa_rombel.dart' as _ikevhcru;
import 'skor_bab_sesi.dart' as _in9ap628;
import 'soal.dart' as _icz042aj;
import 'soal_asesmen_ulang.dart' as _icept1j2;
import 'soal_diagnostik.dart' as _ispwv8as;
import 'soal_paket.dart' as _ij5uctl8;
import 'status_bab_profil.dart' as _iijpjqfq;
import 'status_bab_siswa.dart' as _icdt435a;
import 'tinjauan_sesi_asesmen.dart' as _ikh0uruq;
import 'token_sesi_asesmen.dart' as _iqceok83;
import 'token_sesi_gagal.dart' as _iqvubsrb;
export 'asesmen_rapor.dart';
export 'bab_belum_tuntas.dart';
export 'bab_lengkap.dart';
export 'bab_paket.dart';
export 'bab_rapor.dart';
export 'batch_latihan.dart';
export 'dasbor_sekolah.dart';
export 'data_siswa_baru.dart';
export 'galat_jeniuzkids.dart';
export 'hasil_asesmen_awal.dart';
export 'hasil_asesmen_ulang.dart';
export 'hasil_login.dart';
export 'hasil_pendaftaran_siswa.dart';
export 'hasil_sinkron.dart';
export 'isian_bab.dart';
export 'isian_soal.dart';
export 'jawaban_sesi.dart';
export 'jejak_perubahan.dart';
export 'jejak_ringkas.dart';
export 'level_pembelajaran.dart';
export 'login_gagal.dart';
export 'materi_bab.dart';
export 'metrik_dampak.dart';
export 'paket_offline.dart';
export 'pengguna.dart';
export 'percobaan_ditolak.dart';
export 'percobaan_kirim.dart';
export 'persetujuan_siswa.dart';
export 'persetujuan_wali.dart';
export 'profil_anak_perangkat.dart';
export 'rapor_siswa.dart';
export 'ringkasan_bab.dart';
export 'ringkasan_rombel.dart';
export 'ringkasan_siswa.dart';
export 'riwayat_asesmen.dart';
export 'riwayat_latihan.dart';
export 'rombel.dart';
export 'rombel_sekolah.dart';
export 'sesi_asesmen_masuk.dart';
export 'sesi_asesmen_ringkas.dart';
export 'sesi_asesmen_ulang.dart';
export 'sinkron_perangkat.dart';
export 'siswa.dart';
export 'siswa_binaan.dart';
export 'siswa_keluar.dart';
export 'siswa_rombel.dart';
export 'skor_bab_sesi.dart';
export 'soal.dart';
export 'soal_asesmen_ulang.dart';
export 'soal_diagnostik.dart';
export 'soal_paket.dart';
export 'status_bab_profil.dart';
export 'status_bab_siswa.dart';
export 'tinjauan_sesi_asesmen.dart';
export 'token_sesi_asesmen.dart';
export 'token_sesi_gagal.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_irbwxij2.AsesmenRapor>,
          _is.getType<_ii6k2x8b.BabBelumTuntas>,
          _is.getType<_i72ndifs.BabLengkap>,
          _is.getType<_ie5ah0za.BabPaket>,
          _is.getType<_ioclkpw2.BabRapor>,
          _is.getType<_i5sii672.BatchLatihan>,
          _is.getType<_ibir10fb.DasborSekolah>,
          _is.getType<_ij57t0q0.DataSiswaBaru>,
          _is.getType<_il5xf3vz.GalatJeniuzKids>,
          _is.getType<_ib841n3s.HasilAsesmenAwal>,
          _is.getType<_i72uf0pl.HasilAsesmenUlang>,
          _is.getType<_i8ygdml8.HasilLogin>,
          _is.getType<_iec2mrn0.HasilPendaftaranSiswa>,
          _is.getType<_ivvk71di.HasilSinkron>,
          _is.getType<_ixb23gpg.IsianBab>,
          _is.getType<_iqyi8l0t.IsianSoal>,
          _is.getType<_ik4bshbc.JawabanSesi>,
          _is.getType<_i25hr5gz.JejakPerubahan>,
          _is.getType<_i7t85psr.JejakRingkas>,
          _is.getType<_iyivjlai.LevelPembelajaran>,
          _is.getType<_irql0dai.LoginGagal>,
          _is.getType<_i3hf9ts8.MateriBab>,
          _is.getType<_iq2nln0h.MetrikDampak>,
          _is.getType<_iym0fnj5.PaketOffline>,
          _is.getType<_ih72qjt8.Pengguna>,
          _is.getType<_i4bqn1uw.PercobaanDitolak>,
          _is.getType<_ix2cyj2k.PercobaanKirim>,
          _is.getType<_il9n6nk5.PersetujuanSiswa>,
          _is.getType<_iyznchs6.PersetujuanWali>,
          _is.getType<_i01r05e6.ProfilAnakPerangkat>,
          _is.getType<_imdbyodg.RaporSiswa>,
          _is.getType<_ifx1l2vo.RingkasanBab>,
          _is.getType<_i6h04wke.RingkasanRombel>,
          _is.getType<_ij343wox.RingkasanSiswa>,
          _is.getType<_ih6po2fq.RiwayatAsesmen>,
          _is.getType<_iiobrg3q.RiwayatLatihan>,
          _is.getType<_iqc9upb4.Rombel>,
          _is.getType<_ifvf4s2h.RombelSekolah>,
          _is.getType<_ib61enbf.SesiAsesmenMasuk>,
          _is.getType<_i5v1adcc.SesiAsesmenRingkas>,
          _is.getType<_isu1c9hn.SesiAsesmenUlang>,
          _is.getType<_iamy36xm.SinkronPerangkat>,
          _is.getType<_ijkgezli.Siswa>,
          _is.getType<_izsin0o4.SiswaBinaan>,
          _is.getType<_ig9l0q1s.SiswaKeluar>,
          _is.getType<_ikevhcru.SiswaRombel>,
          _is.getType<_in9ap628.SkorBabSesi>,
          _is.getType<_icz042aj.Soal>,
          _is.getType<_icept1j2.SoalAsesmenUlang>,
          _is.getType<_ispwv8as.SoalDiagnostik>,
          _is.getType<_ij5uctl8.SoalPaket>,
          _is.getType<_iijpjqfq.StatusBabProfil>,
          _is.getType<_icdt435a.StatusBabSiswa>,
          _is.getType<_ikh0uruq.TinjauanSesiAsesmen>,
          _is.getType<_iqceok83.TokenSesiAsesmen>,
          _is.getType<_iqvubsrb.TokenSesiGagal>,
          _is.getType<_irbwxij2.AsesmenRapor?>,
          _is.getType<_ii6k2x8b.BabBelumTuntas?>,
          _is.getType<_i72ndifs.BabLengkap?>,
          _is.getType<_ie5ah0za.BabPaket?>,
          _is.getType<_ioclkpw2.BabRapor?>,
          _is.getType<_i5sii672.BatchLatihan?>,
          _is.getType<_ibir10fb.DasborSekolah?>,
          _is.getType<_ij57t0q0.DataSiswaBaru?>,
          _is.getType<_il5xf3vz.GalatJeniuzKids?>,
          _is.getType<_ib841n3s.HasilAsesmenAwal?>,
          _is.getType<_i72uf0pl.HasilAsesmenUlang?>,
          _is.getType<_i8ygdml8.HasilLogin?>,
          _is.getType<_iec2mrn0.HasilPendaftaranSiswa?>,
          _is.getType<_ivvk71di.HasilSinkron?>,
          _is.getType<_ixb23gpg.IsianBab?>,
          _is.getType<_iqyi8l0t.IsianSoal?>,
          _is.getType<_ik4bshbc.JawabanSesi?>,
          _is.getType<_i25hr5gz.JejakPerubahan?>,
          _is.getType<_i7t85psr.JejakRingkas?>,
          _is.getType<_iyivjlai.LevelPembelajaran?>,
          _is.getType<_irql0dai.LoginGagal?>,
          _is.getType<_i3hf9ts8.MateriBab?>,
          _is.getType<_iq2nln0h.MetrikDampak?>,
          _is.getType<_iym0fnj5.PaketOffline?>,
          _is.getType<_ih72qjt8.Pengguna?>,
          _is.getType<_i4bqn1uw.PercobaanDitolak?>,
          _is.getType<_ix2cyj2k.PercobaanKirim?>,
          _is.getType<_il9n6nk5.PersetujuanSiswa?>,
          _is.getType<_iyznchs6.PersetujuanWali?>,
          _is.getType<_i01r05e6.ProfilAnakPerangkat?>,
          _is.getType<_imdbyodg.RaporSiswa?>,
          _is.getType<_ifx1l2vo.RingkasanBab?>,
          _is.getType<_i6h04wke.RingkasanRombel?>,
          _is.getType<_ij343wox.RingkasanSiswa?>,
          _is.getType<_ih6po2fq.RiwayatAsesmen?>,
          _is.getType<_iiobrg3q.RiwayatLatihan?>,
          _is.getType<_iqc9upb4.Rombel?>,
          _is.getType<_ifvf4s2h.RombelSekolah?>,
          _is.getType<_ib61enbf.SesiAsesmenMasuk?>,
          _is.getType<_i5v1adcc.SesiAsesmenRingkas?>,
          _is.getType<_isu1c9hn.SesiAsesmenUlang?>,
          _is.getType<_iamy36xm.SinkronPerangkat?>,
          _is.getType<_ijkgezli.Siswa?>,
          _is.getType<_izsin0o4.SiswaBinaan?>,
          _is.getType<_ig9l0q1s.SiswaKeluar?>,
          _is.getType<_ikevhcru.SiswaRombel?>,
          _is.getType<_in9ap628.SkorBabSesi?>,
          _is.getType<_icz042aj.Soal?>,
          _is.getType<_icept1j2.SoalAsesmenUlang?>,
          _is.getType<_ispwv8as.SoalDiagnostik?>,
          _is.getType<_ij5uctl8.SoalPaket?>,
          _is.getType<_iijpjqfq.StatusBabProfil?>,
          _is.getType<_icdt435a.StatusBabSiswa?>,
          _is.getType<_ikh0uruq.TinjauanSesiAsesmen?>,
          _is.getType<_iqceok83.TokenSesiAsesmen?>,
          _is.getType<_iqvubsrb.TokenSesiGagal?>,
          _is.getType<List<_iqyi8l0t.IsianSoal>>,
          _is.getType<List<_ij5uctl8.SoalPaket>>,
          _is.getType<List<_ix2cyj2k.PercobaanKirim>>,
          _is.getType<List<_ifvf4s2h.RombelSekolah>>,
          _is.getType<List<_ig9l0q1s.SiswaKeluar>>,
          _is.getType<Map<String, double>>,
          _is.getType<List<_is.UuidValue>>,
          _is.getType<List<_i4bqn1uw.PercobaanDitolak>>,
          _is.getType<List<_ij343wox.RingkasanSiswa>>,
          _is.getType<List<_ie5ah0za.BabPaket>>,
          _is.getType<List<_iijpjqfq.StatusBabProfil>>,
          _is.getType<List<_ioclkpw2.BabRapor>>,
          _is.getType<List<_irbwxij2.AsesmenRapor>>,
          _is.getType<Map<String, double>?>,
          _is.getType<List<_icept1j2.SoalAsesmenUlang>>,
          _is.getType<List<_ik4bshbc.JawabanSesi>>,
          _is.getType<List<_ik4bshbc.JawabanSesi>?>,
          _is.getType<List<_ii6k2x8b.BabBelumTuntas>>,
          _is.getType<List<int>>,
          _is.getType<List<_iamy36xm.SinkronPerangkat>>,
          _is.getType<List<_in9ap628.SkorBabSesi>>,
          _is.getType<List<_iu54sic8.SoalDiagnostik>>,
          _is.getType<Map<String, double>>,
          _is.getType<List<_iig152yn.JawabanSesi>>,
          _is.getType<Map<String, double>?>,
          _is.getType<List<_igcxhurn.ProfilAnakPerangkat>>,
          _is.getType<List<_i1725rj3.RingkasanBab>>,
          _is.getType<List<_i2nkxq60.IsianSoal>>,
          _is.getType<List<_iwj8vu2v.RingkasanRombel>>,
          _is.getType<List<_i5h7cg4o.SiswaRombel>>,
          _is.getType<List<_i0xfjgpj.SiswaBinaan>>,
        ],
        modules: const [
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'AsesmenRapor',
          'BabBelumTuntas',
          'BabLengkap',
          'BabPaket',
          'BabRapor',
          'BatchLatihan',
          'DasborSekolah',
          'DataSiswaBaru',
          'GalatJeniuzKids',
          'HasilAsesmenAwal',
          'HasilAsesmenUlang',
          'HasilLogin',
          'HasilPendaftaranSiswa',
          'HasilSinkron',
          'IsianBab',
          'IsianSoal',
          'JawabanSesi',
          'JejakPerubahan',
          'JejakRingkas',
          'LevelPembelajaran',
          'LoginGagal',
          'MateriBab',
          'MetrikDampak',
          'PaketOffline',
          'Pengguna',
          'PercobaanDitolak',
          'PercobaanKirim',
          'PersetujuanSiswa',
          'PersetujuanWali',
          'ProfilAnakPerangkat',
          'RaporSiswa',
          'RingkasanBab',
          'RingkasanRombel',
          'RingkasanSiswa',
          'RiwayatAsesmen',
          'RiwayatLatihan',
          'Rombel',
          'RombelSekolah',
          'SesiAsesmenMasuk',
          'SesiAsesmenRingkas',
          'SesiAsesmenUlang',
          'SinkronPerangkat',
          'Siswa',
          'SiswaBinaan',
          'SiswaKeluar',
          'SiswaRombel',
          'SkorBabSesi',
          'Soal',
          'SoalAsesmenUlang',
          'SoalDiagnostik',
          'SoalPaket',
          'StatusBabProfil',
          'StatusBabSiswa',
          'TinjauanSesiAsesmen',
          'TokenSesiAsesmen',
          'TokenSesiGagal',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'jejak_perubahan',
      dartName: 'JejakPerubahan',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'jenis_perubahan',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'id_pengguna_pelaku',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'waktu',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'jejak_perubahan_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'jejak_perubahan_fk_1',
          columns: ['id_pengguna_pelaku'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'level_pembelajaran',
      dartName: 'LevelPembelajaran',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_level',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kode_jenjang_bskap',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nama_level_lapangan',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'urutan_level',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'syarat_progres_latihan',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '85.0',
        ),
        _isp.ColumnDefinition(
          name: 'syarat_nilai_asesmen',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '80.0',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_level_id_level',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_level',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'uq_level_urutan',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'urutan_level',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'login_gagal',
      dartName: 'LoginGagal',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'waktu',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'idx_login_gagal_username',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'username',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'waktu',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'materi_bab',
      dartName: 'MateriBab',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_level',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kategori_kompetensi',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nomor_urut_bab',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'judul_bab',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'teks_bacaan',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'ambang_lulus_bab',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '80.0',
        ),
        _isp.ColumnDefinition(
          name: 'ukuran_paket_kb',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_bab_level_kompetensi_urut',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_level',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'kategori_kompetensi',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nomor_urut_bab',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'pengguna',
      dartName: 'Pengguna',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'nama_lengkap',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'no_hp_atau_username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'password_hash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'peran',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'id_rombel_perangkat',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'status_aktif',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'created_at',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'pengguna_fk_0',
          columns: ['id_rombel_perangkat'],
          referenceTable: 'rombel',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_pengguna_username',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'no_hp_atau_username',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'persetujuan_wali',
      dartName: 'PersetujuanWali',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'status_persetujuan',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'MENUNGGU\'',
        ),
        _isp.ColumnDefinition(
          name: 'izin_berbagi_tbm',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'metode_persetujuan',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'path_bukti_form',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_persetujuan',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_izin_tbm_dicabut',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'persetujuan_wali_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_persetujuan_siswa',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_siswa',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'riwayat_asesmen',
      dartName: 'RiwayatAsesmen',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'jenis_asesmen',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'id_sesi',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'id_level_diuji',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'id_level_rekomendasi',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'id_level_hasil',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'id_guru_penguji',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'skor_observasi_lisan',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,double>?',
        ),
        _isp.ColumnDefinition(
          name: 'skor_diagnostik',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'rincian_skor_per_bab',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'Map<String,double>?',
        ),
        _isp.ColumnDefinition(
          name: 'nilai_total',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'keputusan_asesmen',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'catatan_pedagogis_guru',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_mulai',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_pengesahan',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_asesmen_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_asesmen_fk_1',
          columns: ['id_sesi'],
          referenceTable: 'sesi_asesmen_ulang',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_asesmen_fk_2',
          columns: ['id_guru_penguji'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'riwayat_latihan',
      dartName: 'RiwayatLatihan',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_percobaan_lokal',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_bab',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_pendamping',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'id_perangkat',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'skor_latihan',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'is_tuntas',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_kerja_asli',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_sinkron_server',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_latihan_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_latihan_fk_1',
          columns: ['id_bab'],
          referenceTable: 'materi_bab',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'riwayat_latihan_fk_2',
          columns: ['id_pendamping'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_riwayat_percobaan_lokal',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_percobaan_lokal',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'rombel',
      dartName: 'Rombel',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'nama_rombel',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tingkat_kelas',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tahun_ajaran',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kuota_maksimal',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '28',
        ),
        _isp.ColumnDefinition(
          name: 'id_guru_wali',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'rombel_fk_0',
          columns: ['id_guru_wali'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'sesi_asesmen_ulang',
      dartName: 'SesiAsesmenUlang',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_rombel',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_level_diuji',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'id_guru_pembuat',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'token',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kedaluwarsa_pada',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'status_sesi',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'MENUNGGU\'',
        ),
        _isp.ColumnDefinition(
          name: 'id_perangkat_pengguna',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'jawaban',
          columnType: _isp.ColumnType.json,
          isNullable: true,
          dartType: 'List<protocol:JawabanSesi>?',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_mulai',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_dikirim',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'sesi_asesmen_ulang_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'sesi_asesmen_ulang_fk_1',
          columns: ['id_rombel'],
          referenceTable: 'rombel',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'sesi_asesmen_ulang_fk_2',
          columns: ['id_guru_pembuat'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'sesi_asesmen_ulang_fk_3',
          columns: ['id_perangkat_pengguna'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'siswa',
      dartName: 'Siswa',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'nisn_lokal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nama_lengkap',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nama_panggilan',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'tanggal_lahir',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'pin_hash',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'pin_salt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'id_rombel',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_wali',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'id_level_aktif',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'status_belajar',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'BELUM_ASESMEN_AWAL\'',
        ),
        _isp.ColumnDefinition(
          name: 'persentase_progres',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '0.0',
        ),
        _isp.ColumnDefinition(
          name: 'jumlah_gagal_asesmen_beruntun',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'perlu_pendampingan_khusus',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'status_keanggotaan',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'AKTIF\'',
        ),
        _isp.ColumnDefinition(
          name: 'dianonimkan_pada',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'siswa_fk_0',
          columns: ['id_rombel'],
          referenceTable: 'rombel',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'siswa_fk_1',
          columns: ['id_wali'],
          referenceTable: 'pengguna',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_siswa_nisn_lokal',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'nisn_lokal',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'soal',
      dartName: 'Soal',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_bab',
          columnType: _isp.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isp.ColumnDefinition(
          name: 'peruntukan_soal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'jenis_kompetensi_soal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pertanyaan_teks',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'teks_audio_prompt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'url_audio_prompt',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'url_ilustrasi',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'opsi_a',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'opsi_b',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'opsi_c',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kunci_jawaban',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'soal_fk_0',
          columns: ['id_bab'],
          referenceTable: 'materi_bab',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'status_bab_siswa',
      dartName: 'StatusBabSiswa',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random',
        ),
        _isp.ColumnDefinition(
          name: 'id_siswa',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'id_bab',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'skor_bab',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'skor_asesmen_terakhir',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'is_tuntas',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'sumber_tuntas',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'wajib_ulang_remedial',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'waktu_remedial_ditetapkan',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'diperbarui_pada',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'status_bab_siswa_fk_0',
          columns: ['id_siswa'],
          referenceTable: 'siswa',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'status_bab_siswa_fk_1',
          columns: ['id_bab'],
          referenceTable: 'materi_bab',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'uq_status_bab_siswa',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_siswa',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_bab',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'token_sesi_gagal',
      dartName: 'TokenSesiGagal',
      schema: 'public',
      module: 'jeniuzkids',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'id_perangkat',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'waktu',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'idx_token_sesi_gagal_perangkat',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'id_perangkat',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'waktu',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _irbwxij2.AsesmenRapor) {
      return _irbwxij2.AsesmenRapor.fromJson(data) as T;
    }
    if (t == _ii6k2x8b.BabBelumTuntas) {
      return _ii6k2x8b.BabBelumTuntas.fromJson(data) as T;
    }
    if (t == _i72ndifs.BabLengkap) {
      return _i72ndifs.BabLengkap.fromJson(data) as T;
    }
    if (t == _ie5ah0za.BabPaket) {
      return _ie5ah0za.BabPaket.fromJson(data) as T;
    }
    if (t == _ioclkpw2.BabRapor) {
      return _ioclkpw2.BabRapor.fromJson(data) as T;
    }
    if (t == _i5sii672.BatchLatihan) {
      return _i5sii672.BatchLatihan.fromJson(data) as T;
    }
    if (t == _ibir10fb.DasborSekolah) {
      return _ibir10fb.DasborSekolah.fromJson(data) as T;
    }
    if (t == _ij57t0q0.DataSiswaBaru) {
      return _ij57t0q0.DataSiswaBaru.fromJson(data) as T;
    }
    if (t == _il5xf3vz.GalatJeniuzKids) {
      return _il5xf3vz.GalatJeniuzKids.fromJson(data) as T;
    }
    if (t == _ib841n3s.HasilAsesmenAwal) {
      return _ib841n3s.HasilAsesmenAwal.fromJson(data) as T;
    }
    if (t == _i72uf0pl.HasilAsesmenUlang) {
      return _i72uf0pl.HasilAsesmenUlang.fromJson(data) as T;
    }
    if (t == _i8ygdml8.HasilLogin) {
      return _i8ygdml8.HasilLogin.fromJson(data) as T;
    }
    if (t == _iec2mrn0.HasilPendaftaranSiswa) {
      return _iec2mrn0.HasilPendaftaranSiswa.fromJson(data) as T;
    }
    if (t == _ivvk71di.HasilSinkron) {
      return _ivvk71di.HasilSinkron.fromJson(data) as T;
    }
    if (t == _ixb23gpg.IsianBab) {
      return _ixb23gpg.IsianBab.fromJson(data) as T;
    }
    if (t == _iqyi8l0t.IsianSoal) {
      return _iqyi8l0t.IsianSoal.fromJson(data) as T;
    }
    if (t == _ik4bshbc.JawabanSesi) {
      return _ik4bshbc.JawabanSesi.fromJson(data) as T;
    }
    if (t == _i25hr5gz.JejakPerubahan) {
      return _i25hr5gz.JejakPerubahan.fromJson(data) as T;
    }
    if (t == _i7t85psr.JejakRingkas) {
      return _i7t85psr.JejakRingkas.fromJson(data) as T;
    }
    if (t == _iyivjlai.LevelPembelajaran) {
      return _iyivjlai.LevelPembelajaran.fromJson(data) as T;
    }
    if (t == _irql0dai.LoginGagal) {
      return _irql0dai.LoginGagal.fromJson(data) as T;
    }
    if (t == _i3hf9ts8.MateriBab) {
      return _i3hf9ts8.MateriBab.fromJson(data) as T;
    }
    if (t == _iq2nln0h.MetrikDampak) {
      return _iq2nln0h.MetrikDampak.fromJson(data) as T;
    }
    if (t == _iym0fnj5.PaketOffline) {
      return _iym0fnj5.PaketOffline.fromJson(data) as T;
    }
    if (t == _ih72qjt8.Pengguna) {
      return _ih72qjt8.Pengguna.fromJson(data) as T;
    }
    if (t == _i4bqn1uw.PercobaanDitolak) {
      return _i4bqn1uw.PercobaanDitolak.fromJson(data) as T;
    }
    if (t == _ix2cyj2k.PercobaanKirim) {
      return _ix2cyj2k.PercobaanKirim.fromJson(data) as T;
    }
    if (t == _il9n6nk5.PersetujuanSiswa) {
      return _il9n6nk5.PersetujuanSiswa.fromJson(data) as T;
    }
    if (t == _iyznchs6.PersetujuanWali) {
      return _iyznchs6.PersetujuanWali.fromJson(data) as T;
    }
    if (t == _i01r05e6.ProfilAnakPerangkat) {
      return _i01r05e6.ProfilAnakPerangkat.fromJson(data) as T;
    }
    if (t == _imdbyodg.RaporSiswa) {
      return _imdbyodg.RaporSiswa.fromJson(data) as T;
    }
    if (t == _ifx1l2vo.RingkasanBab) {
      return _ifx1l2vo.RingkasanBab.fromJson(data) as T;
    }
    if (t == _i6h04wke.RingkasanRombel) {
      return _i6h04wke.RingkasanRombel.fromJson(data) as T;
    }
    if (t == _ij343wox.RingkasanSiswa) {
      return _ij343wox.RingkasanSiswa.fromJson(data) as T;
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
    if (t == _ifvf4s2h.RombelSekolah) {
      return _ifvf4s2h.RombelSekolah.fromJson(data) as T;
    }
    if (t == _ib61enbf.SesiAsesmenMasuk) {
      return _ib61enbf.SesiAsesmenMasuk.fromJson(data) as T;
    }
    if (t == _i5v1adcc.SesiAsesmenRingkas) {
      return _i5v1adcc.SesiAsesmenRingkas.fromJson(data) as T;
    }
    if (t == _isu1c9hn.SesiAsesmenUlang) {
      return _isu1c9hn.SesiAsesmenUlang.fromJson(data) as T;
    }
    if (t == _iamy36xm.SinkronPerangkat) {
      return _iamy36xm.SinkronPerangkat.fromJson(data) as T;
    }
    if (t == _ijkgezli.Siswa) {
      return _ijkgezli.Siswa.fromJson(data) as T;
    }
    if (t == _izsin0o4.SiswaBinaan) {
      return _izsin0o4.SiswaBinaan.fromJson(data) as T;
    }
    if (t == _ig9l0q1s.SiswaKeluar) {
      return _ig9l0q1s.SiswaKeluar.fromJson(data) as T;
    }
    if (t == _ikevhcru.SiswaRombel) {
      return _ikevhcru.SiswaRombel.fromJson(data) as T;
    }
    if (t == _in9ap628.SkorBabSesi) {
      return _in9ap628.SkorBabSesi.fromJson(data) as T;
    }
    if (t == _icz042aj.Soal) {
      return _icz042aj.Soal.fromJson(data) as T;
    }
    if (t == _icept1j2.SoalAsesmenUlang) {
      return _icept1j2.SoalAsesmenUlang.fromJson(data) as T;
    }
    if (t == _ispwv8as.SoalDiagnostik) {
      return _ispwv8as.SoalDiagnostik.fromJson(data) as T;
    }
    if (t == _ij5uctl8.SoalPaket) {
      return _ij5uctl8.SoalPaket.fromJson(data) as T;
    }
    if (t == _iijpjqfq.StatusBabProfil) {
      return _iijpjqfq.StatusBabProfil.fromJson(data) as T;
    }
    if (t == _icdt435a.StatusBabSiswa) {
      return _icdt435a.StatusBabSiswa.fromJson(data) as T;
    }
    if (t == _ikh0uruq.TinjauanSesiAsesmen) {
      return _ikh0uruq.TinjauanSesiAsesmen.fromJson(data) as T;
    }
    if (t == _iqceok83.TokenSesiAsesmen) {
      return _iqceok83.TokenSesiAsesmen.fromJson(data) as T;
    }
    if (t == _iqvubsrb.TokenSesiGagal) {
      return _iqvubsrb.TokenSesiGagal.fromJson(data) as T;
    }
    if (t == _is.getType<_irbwxij2.AsesmenRapor?>()) {
      return (data != null ? _irbwxij2.AsesmenRapor.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ii6k2x8b.BabBelumTuntas?>()) {
      return (data != null ? _ii6k2x8b.BabBelumTuntas.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i72ndifs.BabLengkap?>()) {
      return (data != null ? _i72ndifs.BabLengkap.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ie5ah0za.BabPaket?>()) {
      return (data != null ? _ie5ah0za.BabPaket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ioclkpw2.BabRapor?>()) {
      return (data != null ? _ioclkpw2.BabRapor.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i5sii672.BatchLatihan?>()) {
      return (data != null ? _i5sii672.BatchLatihan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ibir10fb.DasborSekolah?>()) {
      return (data != null ? _ibir10fb.DasborSekolah.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij57t0q0.DataSiswaBaru?>()) {
      return (data != null ? _ij57t0q0.DataSiswaBaru.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il5xf3vz.GalatJeniuzKids?>()) {
      return (data != null ? _il5xf3vz.GalatJeniuzKids.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ib841n3s.HasilAsesmenAwal?>()) {
      return (data != null ? _ib841n3s.HasilAsesmenAwal.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i72uf0pl.HasilAsesmenUlang?>()) {
      return (data != null ? _i72uf0pl.HasilAsesmenUlang.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8ygdml8.HasilLogin?>()) {
      return (data != null ? _i8ygdml8.HasilLogin.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iec2mrn0.HasilPendaftaranSiswa?>()) {
      return (data != null
              ? _iec2mrn0.HasilPendaftaranSiswa.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ivvk71di.HasilSinkron?>()) {
      return (data != null ? _ivvk71di.HasilSinkron.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ixb23gpg.IsianBab?>()) {
      return (data != null ? _ixb23gpg.IsianBab.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqyi8l0t.IsianSoal?>()) {
      return (data != null ? _iqyi8l0t.IsianSoal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ik4bshbc.JawabanSesi?>()) {
      return (data != null ? _ik4bshbc.JawabanSesi.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i25hr5gz.JejakPerubahan?>()) {
      return (data != null ? _i25hr5gz.JejakPerubahan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i7t85psr.JejakRingkas?>()) {
      return (data != null ? _i7t85psr.JejakRingkas.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iyivjlai.LevelPembelajaran?>()) {
      return (data != null ? _iyivjlai.LevelPembelajaran.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_irql0dai.LoginGagal?>()) {
      return (data != null ? _irql0dai.LoginGagal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3hf9ts8.MateriBab?>()) {
      return (data != null ? _i3hf9ts8.MateriBab.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iq2nln0h.MetrikDampak?>()) {
      return (data != null ? _iq2nln0h.MetrikDampak.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iym0fnj5.PaketOffline?>()) {
      return (data != null ? _iym0fnj5.PaketOffline.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ih72qjt8.Pengguna?>()) {
      return (data != null ? _ih72qjt8.Pengguna.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i4bqn1uw.PercobaanDitolak?>()) {
      return (data != null ? _i4bqn1uw.PercobaanDitolak.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix2cyj2k.PercobaanKirim?>()) {
      return (data != null ? _ix2cyj2k.PercobaanKirim.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_il9n6nk5.PersetujuanSiswa?>()) {
      return (data != null ? _il9n6nk5.PersetujuanSiswa.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iyznchs6.PersetujuanWali?>()) {
      return (data != null ? _iyznchs6.PersetujuanWali.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i01r05e6.ProfilAnakPerangkat?>()) {
      return (data != null
              ? _i01r05e6.ProfilAnakPerangkat.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_imdbyodg.RaporSiswa?>()) {
      return (data != null ? _imdbyodg.RaporSiswa.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifx1l2vo.RingkasanBab?>()) {
      return (data != null ? _ifx1l2vo.RingkasanBab.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6h04wke.RingkasanRombel?>()) {
      return (data != null ? _i6h04wke.RingkasanRombel.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij343wox.RingkasanSiswa?>()) {
      return (data != null ? _ij343wox.RingkasanSiswa.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ih6po2fq.RiwayatAsesmen?>()) {
      return (data != null ? _ih6po2fq.RiwayatAsesmen.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iiobrg3q.RiwayatLatihan?>()) {
      return (data != null ? _iiobrg3q.RiwayatLatihan.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqc9upb4.Rombel?>()) {
      return (data != null ? _iqc9upb4.Rombel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ifvf4s2h.RombelSekolah?>()) {
      return (data != null ? _ifvf4s2h.RombelSekolah.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ib61enbf.SesiAsesmenMasuk?>()) {
      return (data != null ? _ib61enbf.SesiAsesmenMasuk.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5v1adcc.SesiAsesmenRingkas?>()) {
      return (data != null ? _i5v1adcc.SesiAsesmenRingkas.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_isu1c9hn.SesiAsesmenUlang?>()) {
      return (data != null ? _isu1c9hn.SesiAsesmenUlang.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iamy36xm.SinkronPerangkat?>()) {
      return (data != null ? _iamy36xm.SinkronPerangkat.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ijkgezli.Siswa?>()) {
      return (data != null ? _ijkgezli.Siswa.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izsin0o4.SiswaBinaan?>()) {
      return (data != null ? _izsin0o4.SiswaBinaan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ig9l0q1s.SiswaKeluar?>()) {
      return (data != null ? _ig9l0q1s.SiswaKeluar.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikevhcru.SiswaRombel?>()) {
      return (data != null ? _ikevhcru.SiswaRombel.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_in9ap628.SkorBabSesi?>()) {
      return (data != null ? _in9ap628.SkorBabSesi.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icz042aj.Soal?>()) {
      return (data != null ? _icz042aj.Soal.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icept1j2.SoalAsesmenUlang?>()) {
      return (data != null ? _icept1j2.SoalAsesmenUlang.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ispwv8as.SoalDiagnostik?>()) {
      return (data != null ? _ispwv8as.SoalDiagnostik.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ij5uctl8.SoalPaket?>()) {
      return (data != null ? _ij5uctl8.SoalPaket.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iijpjqfq.StatusBabProfil?>()) {
      return (data != null ? _iijpjqfq.StatusBabProfil.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icdt435a.StatusBabSiswa?>()) {
      return (data != null ? _icdt435a.StatusBabSiswa.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikh0uruq.TinjauanSesiAsesmen?>()) {
      return (data != null
              ? _ikh0uruq.TinjauanSesiAsesmen.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqceok83.TokenSesiAsesmen?>()) {
      return (data != null ? _iqceok83.TokenSesiAsesmen.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqvubsrb.TokenSesiGagal?>()) {
      return (data != null ? _iqvubsrb.TokenSesiGagal.fromJson(data) : null)
          as T;
    }
    if (t == List<_iqyi8l0t.IsianSoal>) {
      return (data as List)
              .map((e) => deserialize<_iqyi8l0t.IsianSoal>(e))
              .toList()
          as T;
    }
    if (t == List<_ij5uctl8.SoalPaket>) {
      return (data as List)
              .map((e) => deserialize<_ij5uctl8.SoalPaket>(e))
              .toList()
          as T;
    }
    if (t == List<_ix2cyj2k.PercobaanKirim>) {
      return (data as List)
              .map((e) => deserialize<_ix2cyj2k.PercobaanKirim>(e))
              .toList()
          as T;
    }
    if (t == List<_ifvf4s2h.RombelSekolah>) {
      return (data as List)
              .map((e) => deserialize<_ifvf4s2h.RombelSekolah>(e))
              .toList()
          as T;
    }
    if (t == List<_ig9l0q1s.SiswaKeluar>) {
      return (data as List)
              .map((e) => deserialize<_ig9l0q1s.SiswaKeluar>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<_is.UuidValue>) {
      return (data as List).map((e) => deserialize<_is.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_i4bqn1uw.PercobaanDitolak>) {
      return (data as List)
              .map((e) => deserialize<_i4bqn1uw.PercobaanDitolak>(e))
              .toList()
          as T;
    }
    if (t == List<_ij343wox.RingkasanSiswa>) {
      return (data as List)
              .map((e) => deserialize<_ij343wox.RingkasanSiswa>(e))
              .toList()
          as T;
    }
    if (t == List<_ie5ah0za.BabPaket>) {
      return (data as List)
              .map((e) => deserialize<_ie5ah0za.BabPaket>(e))
              .toList()
          as T;
    }
    if (t == List<_iijpjqfq.StatusBabProfil>) {
      return (data as List)
              .map((e) => deserialize<_iijpjqfq.StatusBabProfil>(e))
              .toList()
          as T;
    }
    if (t == List<_ioclkpw2.BabRapor>) {
      return (data as List)
              .map((e) => deserialize<_ioclkpw2.BabRapor>(e))
              .toList()
          as T;
    }
    if (t == List<_irbwxij2.AsesmenRapor>) {
      return (data as List)
              .map((e) => deserialize<_irbwxij2.AsesmenRapor>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<Map<String, double>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<double>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_icept1j2.SoalAsesmenUlang>) {
      return (data as List)
              .map((e) => deserialize<_icept1j2.SoalAsesmenUlang>(e))
              .toList()
          as T;
    }
    if (t == List<_ik4bshbc.JawabanSesi>) {
      return (data as List)
              .map((e) => deserialize<_ik4bshbc.JawabanSesi>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ik4bshbc.JawabanSesi>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ik4bshbc.JawabanSesi>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_ii6k2x8b.BabBelumTuntas>) {
      return (data as List)
              .map((e) => deserialize<_ii6k2x8b.BabBelumTuntas>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_iamy36xm.SinkronPerangkat>) {
      return (data as List)
              .map((e) => deserialize<_iamy36xm.SinkronPerangkat>(e))
              .toList()
          as T;
    }
    if (t == List<_in9ap628.SkorBabSesi>) {
      return (data as List)
              .map((e) => deserialize<_in9ap628.SkorBabSesi>(e))
              .toList()
          as T;
    }
    if (t == List<_iu54sic8.SoalDiagnostik>) {
      return (data as List)
              .map((e) => deserialize<_iu54sic8.SoalDiagnostik>(e))
              .toList()
          as T;
    }
    if (t == Map<String, double>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<double>(v)),
          )
          as T;
    }
    if (t == List<_iig152yn.JawabanSesi>) {
      return (data as List)
              .map((e) => deserialize<_iig152yn.JawabanSesi>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<Map<String, double>?>()) {
      return (data != null
              ? (data as Map).map(
                  (k, v) =>
                      MapEntry(deserialize<String>(k), deserialize<double>(v)),
                )
              : null)
          as T;
    }
    if (t == List<_igcxhurn.ProfilAnakPerangkat>) {
      return (data as List)
              .map((e) => deserialize<_igcxhurn.ProfilAnakPerangkat>(e))
              .toList()
          as T;
    }
    if (t == List<_i1725rj3.RingkasanBab>) {
      return (data as List)
              .map((e) => deserialize<_i1725rj3.RingkasanBab>(e))
              .toList()
          as T;
    }
    if (t == List<_i2nkxq60.IsianSoal>) {
      return (data as List)
              .map((e) => deserialize<_i2nkxq60.IsianSoal>(e))
              .toList()
          as T;
    }
    if (t == List<_iwj8vu2v.RingkasanRombel>) {
      return (data as List)
              .map((e) => deserialize<_iwj8vu2v.RingkasanRombel>(e))
              .toList()
          as T;
    }
    if (t == List<_i5h7cg4o.SiswaRombel>) {
      return (data as List)
              .map((e) => deserialize<_i5h7cg4o.SiswaRombel>(e))
              .toList()
          as T;
    }
    if (t == List<_i0xfjgpj.SiswaBinaan>) {
      return (data as List)
              .map((e) => deserialize<_i0xfjgpj.SiswaBinaan>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _irbwxij2.AsesmenRapor => 'AsesmenRapor',
      _ii6k2x8b.BabBelumTuntas => 'BabBelumTuntas',
      _i72ndifs.BabLengkap => 'BabLengkap',
      _ie5ah0za.BabPaket => 'BabPaket',
      _ioclkpw2.BabRapor => 'BabRapor',
      _i5sii672.BatchLatihan => 'BatchLatihan',
      _ibir10fb.DasborSekolah => 'DasborSekolah',
      _ij57t0q0.DataSiswaBaru => 'DataSiswaBaru',
      _il5xf3vz.GalatJeniuzKids => 'GalatJeniuzKids',
      _ib841n3s.HasilAsesmenAwal => 'HasilAsesmenAwal',
      _i72uf0pl.HasilAsesmenUlang => 'HasilAsesmenUlang',
      _i8ygdml8.HasilLogin => 'HasilLogin',
      _iec2mrn0.HasilPendaftaranSiswa => 'HasilPendaftaranSiswa',
      _ivvk71di.HasilSinkron => 'HasilSinkron',
      _ixb23gpg.IsianBab => 'IsianBab',
      _iqyi8l0t.IsianSoal => 'IsianSoal',
      _ik4bshbc.JawabanSesi => 'JawabanSesi',
      _i25hr5gz.JejakPerubahan => 'JejakPerubahan',
      _i7t85psr.JejakRingkas => 'JejakRingkas',
      _iyivjlai.LevelPembelajaran => 'LevelPembelajaran',
      _irql0dai.LoginGagal => 'LoginGagal',
      _i3hf9ts8.MateriBab => 'MateriBab',
      _iq2nln0h.MetrikDampak => 'MetrikDampak',
      _iym0fnj5.PaketOffline => 'PaketOffline',
      _ih72qjt8.Pengguna => 'Pengguna',
      _i4bqn1uw.PercobaanDitolak => 'PercobaanDitolak',
      _ix2cyj2k.PercobaanKirim => 'PercobaanKirim',
      _il9n6nk5.PersetujuanSiswa => 'PersetujuanSiswa',
      _iyznchs6.PersetujuanWali => 'PersetujuanWali',
      _i01r05e6.ProfilAnakPerangkat => 'ProfilAnakPerangkat',
      _imdbyodg.RaporSiswa => 'RaporSiswa',
      _ifx1l2vo.RingkasanBab => 'RingkasanBab',
      _i6h04wke.RingkasanRombel => 'RingkasanRombel',
      _ij343wox.RingkasanSiswa => 'RingkasanSiswa',
      _ih6po2fq.RiwayatAsesmen => 'RiwayatAsesmen',
      _iiobrg3q.RiwayatLatihan => 'RiwayatLatihan',
      _iqc9upb4.Rombel => 'Rombel',
      _ifvf4s2h.RombelSekolah => 'RombelSekolah',
      _ib61enbf.SesiAsesmenMasuk => 'SesiAsesmenMasuk',
      _i5v1adcc.SesiAsesmenRingkas => 'SesiAsesmenRingkas',
      _isu1c9hn.SesiAsesmenUlang => 'SesiAsesmenUlang',
      _iamy36xm.SinkronPerangkat => 'SinkronPerangkat',
      _ijkgezli.Siswa => 'Siswa',
      _izsin0o4.SiswaBinaan => 'SiswaBinaan',
      _ig9l0q1s.SiswaKeluar => 'SiswaKeluar',
      _ikevhcru.SiswaRombel => 'SiswaRombel',
      _in9ap628.SkorBabSesi => 'SkorBabSesi',
      _icz042aj.Soal => 'Soal',
      _icept1j2.SoalAsesmenUlang => 'SoalAsesmenUlang',
      _ispwv8as.SoalDiagnostik => 'SoalDiagnostik',
      _ij5uctl8.SoalPaket => 'SoalPaket',
      _iijpjqfq.StatusBabProfil => 'StatusBabProfil',
      _icdt435a.StatusBabSiswa => 'StatusBabSiswa',
      _ikh0uruq.TinjauanSesiAsesmen => 'TinjauanSesiAsesmen',
      _iqceok83.TokenSesiAsesmen => 'TokenSesiAsesmen',
      _iqvubsrb.TokenSesiGagal => 'TokenSesiGagal',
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
      case _irbwxij2.AsesmenRapor():
        return 'AsesmenRapor';
      case _ii6k2x8b.BabBelumTuntas():
        return 'BabBelumTuntas';
      case _i72ndifs.BabLengkap():
        return 'BabLengkap';
      case _ie5ah0za.BabPaket():
        return 'BabPaket';
      case _ioclkpw2.BabRapor():
        return 'BabRapor';
      case _i5sii672.BatchLatihan():
        return 'BatchLatihan';
      case _ibir10fb.DasborSekolah():
        return 'DasborSekolah';
      case _ij57t0q0.DataSiswaBaru():
        return 'DataSiswaBaru';
      case _il5xf3vz.GalatJeniuzKids():
        return 'GalatJeniuzKids';
      case _ib841n3s.HasilAsesmenAwal():
        return 'HasilAsesmenAwal';
      case _i72uf0pl.HasilAsesmenUlang():
        return 'HasilAsesmenUlang';
      case _i8ygdml8.HasilLogin():
        return 'HasilLogin';
      case _iec2mrn0.HasilPendaftaranSiswa():
        return 'HasilPendaftaranSiswa';
      case _ivvk71di.HasilSinkron():
        return 'HasilSinkron';
      case _ixb23gpg.IsianBab():
        return 'IsianBab';
      case _iqyi8l0t.IsianSoal():
        return 'IsianSoal';
      case _ik4bshbc.JawabanSesi():
        return 'JawabanSesi';
      case _i25hr5gz.JejakPerubahan():
        return 'JejakPerubahan';
      case _i7t85psr.JejakRingkas():
        return 'JejakRingkas';
      case _iyivjlai.LevelPembelajaran():
        return 'LevelPembelajaran';
      case _irql0dai.LoginGagal():
        return 'LoginGagal';
      case _i3hf9ts8.MateriBab():
        return 'MateriBab';
      case _iq2nln0h.MetrikDampak():
        return 'MetrikDampak';
      case _iym0fnj5.PaketOffline():
        return 'PaketOffline';
      case _ih72qjt8.Pengguna():
        return 'Pengguna';
      case _i4bqn1uw.PercobaanDitolak():
        return 'PercobaanDitolak';
      case _ix2cyj2k.PercobaanKirim():
        return 'PercobaanKirim';
      case _il9n6nk5.PersetujuanSiswa():
        return 'PersetujuanSiswa';
      case _iyznchs6.PersetujuanWali():
        return 'PersetujuanWali';
      case _i01r05e6.ProfilAnakPerangkat():
        return 'ProfilAnakPerangkat';
      case _imdbyodg.RaporSiswa():
        return 'RaporSiswa';
      case _ifx1l2vo.RingkasanBab():
        return 'RingkasanBab';
      case _i6h04wke.RingkasanRombel():
        return 'RingkasanRombel';
      case _ij343wox.RingkasanSiswa():
        return 'RingkasanSiswa';
      case _ih6po2fq.RiwayatAsesmen():
        return 'RiwayatAsesmen';
      case _iiobrg3q.RiwayatLatihan():
        return 'RiwayatLatihan';
      case _iqc9upb4.Rombel():
        return 'Rombel';
      case _ifvf4s2h.RombelSekolah():
        return 'RombelSekolah';
      case _ib61enbf.SesiAsesmenMasuk():
        return 'SesiAsesmenMasuk';
      case _i5v1adcc.SesiAsesmenRingkas():
        return 'SesiAsesmenRingkas';
      case _isu1c9hn.SesiAsesmenUlang():
        return 'SesiAsesmenUlang';
      case _iamy36xm.SinkronPerangkat():
        return 'SinkronPerangkat';
      case _ijkgezli.Siswa():
        return 'Siswa';
      case _izsin0o4.SiswaBinaan():
        return 'SiswaBinaan';
      case _ig9l0q1s.SiswaKeluar():
        return 'SiswaKeluar';
      case _ikevhcru.SiswaRombel():
        return 'SiswaRombel';
      case _in9ap628.SkorBabSesi():
        return 'SkorBabSesi';
      case _icz042aj.Soal():
        return 'Soal';
      case _icept1j2.SoalAsesmenUlang():
        return 'SoalAsesmenUlang';
      case _ispwv8as.SoalDiagnostik():
        return 'SoalDiagnostik';
      case _ij5uctl8.SoalPaket():
        return 'SoalPaket';
      case _iijpjqfq.StatusBabProfil():
        return 'StatusBabProfil';
      case _icdt435a.StatusBabSiswa():
        return 'StatusBabSiswa';
      case _ikh0uruq.TinjauanSesiAsesmen():
        return 'TinjauanSesiAsesmen';
      case _iqceok83.TokenSesiAsesmen():
        return 'TokenSesiAsesmen';
      case _iqvubsrb.TokenSesiGagal():
        return 'TokenSesiGagal';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AsesmenRapor') {
      return deserialize<_irbwxij2.AsesmenRapor>(data['data']);
    }
    if (dataClassName == 'BabBelumTuntas') {
      return deserialize<_ii6k2x8b.BabBelumTuntas>(data['data']);
    }
    if (dataClassName == 'BabLengkap') {
      return deserialize<_i72ndifs.BabLengkap>(data['data']);
    }
    if (dataClassName == 'BabPaket') {
      return deserialize<_ie5ah0za.BabPaket>(data['data']);
    }
    if (dataClassName == 'BabRapor') {
      return deserialize<_ioclkpw2.BabRapor>(data['data']);
    }
    if (dataClassName == 'BatchLatihan') {
      return deserialize<_i5sii672.BatchLatihan>(data['data']);
    }
    if (dataClassName == 'DasborSekolah') {
      return deserialize<_ibir10fb.DasborSekolah>(data['data']);
    }
    if (dataClassName == 'DataSiswaBaru') {
      return deserialize<_ij57t0q0.DataSiswaBaru>(data['data']);
    }
    if (dataClassName == 'GalatJeniuzKids') {
      return deserialize<_il5xf3vz.GalatJeniuzKids>(data['data']);
    }
    if (dataClassName == 'HasilAsesmenAwal') {
      return deserialize<_ib841n3s.HasilAsesmenAwal>(data['data']);
    }
    if (dataClassName == 'HasilAsesmenUlang') {
      return deserialize<_i72uf0pl.HasilAsesmenUlang>(data['data']);
    }
    if (dataClassName == 'HasilLogin') {
      return deserialize<_i8ygdml8.HasilLogin>(data['data']);
    }
    if (dataClassName == 'HasilPendaftaranSiswa') {
      return deserialize<_iec2mrn0.HasilPendaftaranSiswa>(data['data']);
    }
    if (dataClassName == 'HasilSinkron') {
      return deserialize<_ivvk71di.HasilSinkron>(data['data']);
    }
    if (dataClassName == 'IsianBab') {
      return deserialize<_ixb23gpg.IsianBab>(data['data']);
    }
    if (dataClassName == 'IsianSoal') {
      return deserialize<_iqyi8l0t.IsianSoal>(data['data']);
    }
    if (dataClassName == 'JawabanSesi') {
      return deserialize<_ik4bshbc.JawabanSesi>(data['data']);
    }
    if (dataClassName == 'JejakPerubahan') {
      return deserialize<_i25hr5gz.JejakPerubahan>(data['data']);
    }
    if (dataClassName == 'JejakRingkas') {
      return deserialize<_i7t85psr.JejakRingkas>(data['data']);
    }
    if (dataClassName == 'LevelPembelajaran') {
      return deserialize<_iyivjlai.LevelPembelajaran>(data['data']);
    }
    if (dataClassName == 'LoginGagal') {
      return deserialize<_irql0dai.LoginGagal>(data['data']);
    }
    if (dataClassName == 'MateriBab') {
      return deserialize<_i3hf9ts8.MateriBab>(data['data']);
    }
    if (dataClassName == 'MetrikDampak') {
      return deserialize<_iq2nln0h.MetrikDampak>(data['data']);
    }
    if (dataClassName == 'PaketOffline') {
      return deserialize<_iym0fnj5.PaketOffline>(data['data']);
    }
    if (dataClassName == 'Pengguna') {
      return deserialize<_ih72qjt8.Pengguna>(data['data']);
    }
    if (dataClassName == 'PercobaanDitolak') {
      return deserialize<_i4bqn1uw.PercobaanDitolak>(data['data']);
    }
    if (dataClassName == 'PercobaanKirim') {
      return deserialize<_ix2cyj2k.PercobaanKirim>(data['data']);
    }
    if (dataClassName == 'PersetujuanSiswa') {
      return deserialize<_il9n6nk5.PersetujuanSiswa>(data['data']);
    }
    if (dataClassName == 'PersetujuanWali') {
      return deserialize<_iyznchs6.PersetujuanWali>(data['data']);
    }
    if (dataClassName == 'ProfilAnakPerangkat') {
      return deserialize<_i01r05e6.ProfilAnakPerangkat>(data['data']);
    }
    if (dataClassName == 'RaporSiswa') {
      return deserialize<_imdbyodg.RaporSiswa>(data['data']);
    }
    if (dataClassName == 'RingkasanBab') {
      return deserialize<_ifx1l2vo.RingkasanBab>(data['data']);
    }
    if (dataClassName == 'RingkasanRombel') {
      return deserialize<_i6h04wke.RingkasanRombel>(data['data']);
    }
    if (dataClassName == 'RingkasanSiswa') {
      return deserialize<_ij343wox.RingkasanSiswa>(data['data']);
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
    if (dataClassName == 'RombelSekolah') {
      return deserialize<_ifvf4s2h.RombelSekolah>(data['data']);
    }
    if (dataClassName == 'SesiAsesmenMasuk') {
      return deserialize<_ib61enbf.SesiAsesmenMasuk>(data['data']);
    }
    if (dataClassName == 'SesiAsesmenRingkas') {
      return deserialize<_i5v1adcc.SesiAsesmenRingkas>(data['data']);
    }
    if (dataClassName == 'SesiAsesmenUlang') {
      return deserialize<_isu1c9hn.SesiAsesmenUlang>(data['data']);
    }
    if (dataClassName == 'SinkronPerangkat') {
      return deserialize<_iamy36xm.SinkronPerangkat>(data['data']);
    }
    if (dataClassName == 'Siswa') {
      return deserialize<_ijkgezli.Siswa>(data['data']);
    }
    if (dataClassName == 'SiswaBinaan') {
      return deserialize<_izsin0o4.SiswaBinaan>(data['data']);
    }
    if (dataClassName == 'SiswaKeluar') {
      return deserialize<_ig9l0q1s.SiswaKeluar>(data['data']);
    }
    if (dataClassName == 'SiswaRombel') {
      return deserialize<_ikevhcru.SiswaRombel>(data['data']);
    }
    if (dataClassName == 'SkorBabSesi') {
      return deserialize<_in9ap628.SkorBabSesi>(data['data']);
    }
    if (dataClassName == 'Soal') {
      return deserialize<_icz042aj.Soal>(data['data']);
    }
    if (dataClassName == 'SoalAsesmenUlang') {
      return deserialize<_icept1j2.SoalAsesmenUlang>(data['data']);
    }
    if (dataClassName == 'SoalDiagnostik') {
      return deserialize<_ispwv8as.SoalDiagnostik>(data['data']);
    }
    if (dataClassName == 'SoalPaket') {
      return deserialize<_ij5uctl8.SoalPaket>(data['data']);
    }
    if (dataClassName == 'StatusBabProfil') {
      return deserialize<_iijpjqfq.StatusBabProfil>(data['data']);
    }
    if (dataClassName == 'StatusBabSiswa') {
      return deserialize<_icdt435a.StatusBabSiswa>(data['data']);
    }
    if (dataClassName == 'TinjauanSesiAsesmen') {
      return deserialize<_ikh0uruq.TinjauanSesiAsesmen>(data['data']);
    }
    if (dataClassName == 'TokenSesiAsesmen') {
      return deserialize<_iqceok83.TokenSesiAsesmen>(data['data']);
    }
    if (dataClassName == 'TokenSesiGagal') {
      return deserialize<_iqvubsrb.TokenSesiGagal>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacs.Protocol().registerHostProtocol('jeniuzkids', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i25hr5gz.JejakPerubahan:
        return _i25hr5gz.JejakPerubahan.t;
      case _iyivjlai.LevelPembelajaran:
        return _iyivjlai.LevelPembelajaran.t;
      case _irql0dai.LoginGagal:
        return _irql0dai.LoginGagal.t;
      case _i3hf9ts8.MateriBab:
        return _i3hf9ts8.MateriBab.t;
      case _ih72qjt8.Pengguna:
        return _ih72qjt8.Pengguna.t;
      case _iyznchs6.PersetujuanWali:
        return _iyznchs6.PersetujuanWali.t;
      case _ih6po2fq.RiwayatAsesmen:
        return _ih6po2fq.RiwayatAsesmen.t;
      case _iiobrg3q.RiwayatLatihan:
        return _iiobrg3q.RiwayatLatihan.t;
      case _iqc9upb4.Rombel:
        return _iqc9upb4.Rombel.t;
      case _isu1c9hn.SesiAsesmenUlang:
        return _isu1c9hn.SesiAsesmenUlang.t;
      case _ijkgezli.Siswa:
        return _ijkgezli.Siswa.t;
      case _icz042aj.Soal:
        return _icz042aj.Soal.t;
      case _icdt435a.StatusBabSiswa:
        return _icdt435a.StatusBabSiswa.t;
      case _iqvubsrb.TokenSesiGagal:
        return _iqvubsrb.TokenSesiGagal.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
