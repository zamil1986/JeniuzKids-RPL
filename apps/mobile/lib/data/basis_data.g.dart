// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basis_data.dart';

// ignore_for_file: type=lint
class $ProfilAnakTable extends ProfilAnak
    with TableInfo<$ProfilAnakTable, BarisProfilAnak> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilAnakTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idPendampingMeta = const VerificationMeta(
    'idPendamping',
  );
  @override
  late final GeneratedColumn<String> idPendamping = GeneratedColumn<String>(
    'id_pendamping',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idSiswaMeta = const VerificationMeta(
    'idSiswa',
  );
  @override
  late final GeneratedColumn<String> idSiswa = GeneratedColumn<String>(
    'id_siswa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaPanggilanMeta = const VerificationMeta(
    'namaPanggilan',
  );
  @override
  late final GeneratedColumn<String> namaPanggilan = GeneratedColumn<String>(
    'nama_panggilan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaRombelMeta = const VerificationMeta(
    'namaRombel',
  );
  @override
  late final GeneratedColumn<String> namaRombel = GeneratedColumn<String>(
    'nama_rombel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Level?, String> levelAktif =
      GeneratedColumn<String>(
        'level_aktif',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Level?>($ProfilAnakTable.$converterlevelAktifn);
  @override
  late final GeneratedColumnWithTypeConverter<StatusBelajar, String>
  statusBelajar = GeneratedColumn<String>(
    'status_belajar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<StatusBelajar>($ProfilAnakTable.$converterstatusBelajar);
  static const VerificationMeta _persentaseProgresMeta = const VerificationMeta(
    'persentaseProgres',
  );
  @override
  late final GeneratedColumn<double> persentaseProgres =
      GeneratedColumn<double>(
        'persentase_progres',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinSaltMeta = const VerificationMeta(
    'pinSalt',
  );
  @override
  late final GeneratedColumn<String> pinSalt = GeneratedColumn<String>(
    'pin_salt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<StatusPersetujuan, String>
  statusPersetujuan =
      GeneratedColumn<String>(
        'status_persetujuan',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<StatusPersetujuan>(
        $ProfilAnakTable.$converterstatusPersetujuan,
      );
  static const VerificationMeta _izinBerbagiTbmMeta = const VerificationMeta(
    'izinBerbagiTbm',
  );
  @override
  late final GeneratedColumn<bool> izinBerbagiTbm = GeneratedColumn<bool>(
    'izin_berbagi_tbm',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("izin_berbagi_tbm" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<StatusBabProfil>, String>
  statusBab = GeneratedColumn<String>(
    'status_bab',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<StatusBabProfil>>($ProfilAnakTable.$converterstatusBab);
  static const VerificationMeta _ukuranPaketKbMeta = const VerificationMeta(
    'ukuranPaketKb',
  );
  @override
  late final GeneratedColumn<int> ukuranPaketKb = GeneratedColumn<int>(
    'ukuran_paket_kb',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncedAtMeta = const VerificationMeta(
    'lastSyncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncedAt = GeneratedColumn<DateTime>(
    'last_synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dicabutPadaMeta = const VerificationMeta(
    'dicabutPada',
  );
  @override
  late final GeneratedColumn<DateTime> dicabutPada = GeneratedColumn<DateTime>(
    'dicabut_pada',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idPendamping,
    idSiswa,
    namaPanggilan,
    namaRombel,
    levelAktif,
    statusBelajar,
    persentaseProgres,
    pinHash,
    pinSalt,
    statusPersetujuan,
    izinBerbagiTbm,
    statusBab,
    ukuranPaketKb,
    lastSyncedAt,
    dicabutPada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profil_anak';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisProfilAnak> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_pendamping')) {
      context.handle(
        _idPendampingMeta,
        idPendamping.isAcceptableOrUnknown(
          data['id_pendamping']!,
          _idPendampingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idPendampingMeta);
    }
    if (data.containsKey('id_siswa')) {
      context.handle(
        _idSiswaMeta,
        idSiswa.isAcceptableOrUnknown(data['id_siswa']!, _idSiswaMeta),
      );
    } else if (isInserting) {
      context.missing(_idSiswaMeta);
    }
    if (data.containsKey('nama_panggilan')) {
      context.handle(
        _namaPanggilanMeta,
        namaPanggilan.isAcceptableOrUnknown(
          data['nama_panggilan']!,
          _namaPanggilanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_namaPanggilanMeta);
    }
    if (data.containsKey('nama_rombel')) {
      context.handle(
        _namaRombelMeta,
        namaRombel.isAcceptableOrUnknown(data['nama_rombel']!, _namaRombelMeta),
      );
    } else if (isInserting) {
      context.missing(_namaRombelMeta);
    }
    if (data.containsKey('persentase_progres')) {
      context.handle(
        _persentaseProgresMeta,
        persentaseProgres.isAcceptableOrUnknown(
          data['persentase_progres']!,
          _persentaseProgresMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_persentaseProgresMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('pin_salt')) {
      context.handle(
        _pinSaltMeta,
        pinSalt.isAcceptableOrUnknown(data['pin_salt']!, _pinSaltMeta),
      );
    } else if (isInserting) {
      context.missing(_pinSaltMeta);
    }
    if (data.containsKey('izin_berbagi_tbm')) {
      context.handle(
        _izinBerbagiTbmMeta,
        izinBerbagiTbm.isAcceptableOrUnknown(
          data['izin_berbagi_tbm']!,
          _izinBerbagiTbmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_izinBerbagiTbmMeta);
    }
    if (data.containsKey('ukuran_paket_kb')) {
      context.handle(
        _ukuranPaketKbMeta,
        ukuranPaketKb.isAcceptableOrUnknown(
          data['ukuran_paket_kb']!,
          _ukuranPaketKbMeta,
        ),
      );
    }
    if (data.containsKey('last_synced_at')) {
      context.handle(
        _lastSyncedAtMeta,
        lastSyncedAt.isAcceptableOrUnknown(
          data['last_synced_at']!,
          _lastSyncedAtMeta,
        ),
      );
    }
    if (data.containsKey('dicabut_pada')) {
      context.handle(
        _dicabutPadaMeta,
        dicabutPada.isAcceptableOrUnknown(
          data['dicabut_pada']!,
          _dicabutPadaMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idPendamping, idSiswa};
  @override
  BarisProfilAnak map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisProfilAnak(
      idPendamping: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_pendamping'],
      )!,
      idSiswa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_siswa'],
      )!,
      namaPanggilan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_panggilan'],
      )!,
      namaRombel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_rombel'],
      )!,
      levelAktif: $ProfilAnakTable.$converterlevelAktifn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}level_aktif'],
        ),
      ),
      statusBelajar: $ProfilAnakTable.$converterstatusBelajar.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status_belajar'],
        )!,
      ),
      persentaseProgres: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}persentase_progres'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      )!,
      pinSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_salt'],
      )!,
      statusPersetujuan: $ProfilAnakTable.$converterstatusPersetujuan.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status_persetujuan'],
        )!,
      ),
      izinBerbagiTbm: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}izin_berbagi_tbm'],
      )!,
      statusBab: $ProfilAnakTable.$converterstatusBab.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status_bab'],
        )!,
      ),
      ukuranPaketKb: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ukuran_paket_kb'],
      ),
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
      ),
      dicabutPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}dicabut_pada'],
      ),
    );
  }

  @override
  $ProfilAnakTable createAlias(String alias) {
    return $ProfilAnakTable(attachedDatabase, alias);
  }

  static TypeConverter<Level, String> $converterlevelAktif = _konverterLevel;
  static TypeConverter<Level?, String?> $converterlevelAktifn =
      NullAwareTypeConverter.wrap($converterlevelAktif);
  static TypeConverter<StatusBelajar, String> $converterstatusBelajar =
      _konverterStatusBelajar;
  static TypeConverter<StatusPersetujuan, String> $converterstatusPersetujuan =
      _konverterStatusPersetujuan;
  static TypeConverter<List<StatusBabProfil>, String> $converterstatusBab =
      const _KonverterStatusBab();
}

class BarisProfilAnak extends DataClass implements Insertable<BarisProfilAnak> {
  /// Akun pendamping yang menerima profil ini. HP Bersama bisa dipakai lebih
  /// dari satu akun, dan Relawan TBM tidak boleh melihat profil milik wali.
  final String idPendamping;
  final String idSiswa;
  final String namaPanggilan;
  final String namaRombel;

  /// Kosong sampai asesmen awal disahkan.
  final Level? levelAktif;
  final StatusBelajar statusBelajar;

  /// Progres Level resmi dari server. Angka perkiraan di layar dihitung
  /// `progresPerkiraan` dari [statusBab] dan antrean.
  final double persentaseProgres;
  final String pinHash;
  final String pinSalt;
  final StatusPersetujuan statusPersetujuan;
  final bool izinBerbagiTbm;

  /// Salinan status bab level aktif dari server. Bab yang tidak ada di sini
  /// memakai `StatusBab.awal`.
  final List<StatusBabProfil> statusBab;

  /// Perkiraan ukuran Paket Offline level aktif sebelum diunduh.
  final int? ukuranPaketKb;
  final DateTime? lastSyncedAt;

  /// Terisi bila server tidak lagi mengembalikan profil ini, tetapi masih ada
  /// Antrean Tertunda. Profil disembunyikan dan baru dihapus setelah
  /// antreannya dikirim (ADR-0003: percobaan TBM sebelum izin dicabut masih
  /// diterima server).
  final DateTime? dicabutPada;
  const BarisProfilAnak({
    required this.idPendamping,
    required this.idSiswa,
    required this.namaPanggilan,
    required this.namaRombel,
    this.levelAktif,
    required this.statusBelajar,
    required this.persentaseProgres,
    required this.pinHash,
    required this.pinSalt,
    required this.statusPersetujuan,
    required this.izinBerbagiTbm,
    required this.statusBab,
    this.ukuranPaketKb,
    this.lastSyncedAt,
    this.dicabutPada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_pendamping'] = Variable<String>(idPendamping);
    map['id_siswa'] = Variable<String>(idSiswa);
    map['nama_panggilan'] = Variable<String>(namaPanggilan);
    map['nama_rombel'] = Variable<String>(namaRombel);
    if (!nullToAbsent || levelAktif != null) {
      map['level_aktif'] = Variable<String>(
        $ProfilAnakTable.$converterlevelAktifn.toSql(levelAktif),
      );
    }
    {
      map['status_belajar'] = Variable<String>(
        $ProfilAnakTable.$converterstatusBelajar.toSql(statusBelajar),
      );
    }
    map['persentase_progres'] = Variable<double>(persentaseProgres);
    map['pin_hash'] = Variable<String>(pinHash);
    map['pin_salt'] = Variable<String>(pinSalt);
    {
      map['status_persetujuan'] = Variable<String>(
        $ProfilAnakTable.$converterstatusPersetujuan.toSql(statusPersetujuan),
      );
    }
    map['izin_berbagi_tbm'] = Variable<bool>(izinBerbagiTbm);
    {
      map['status_bab'] = Variable<String>(
        $ProfilAnakTable.$converterstatusBab.toSql(statusBab),
      );
    }
    if (!nullToAbsent || ukuranPaketKb != null) {
      map['ukuran_paket_kb'] = Variable<int>(ukuranPaketKb);
    }
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    if (!nullToAbsent || dicabutPada != null) {
      map['dicabut_pada'] = Variable<DateTime>(dicabutPada);
    }
    return map;
  }

  ProfilAnakCompanion toCompanion(bool nullToAbsent) {
    return ProfilAnakCompanion(
      idPendamping: Value(idPendamping),
      idSiswa: Value(idSiswa),
      namaPanggilan: Value(namaPanggilan),
      namaRombel: Value(namaRombel),
      levelAktif: levelAktif == null && nullToAbsent
          ? const Value.absent()
          : Value(levelAktif),
      statusBelajar: Value(statusBelajar),
      persentaseProgres: Value(persentaseProgres),
      pinHash: Value(pinHash),
      pinSalt: Value(pinSalt),
      statusPersetujuan: Value(statusPersetujuan),
      izinBerbagiTbm: Value(izinBerbagiTbm),
      statusBab: Value(statusBab),
      ukuranPaketKb: ukuranPaketKb == null && nullToAbsent
          ? const Value.absent()
          : Value(ukuranPaketKb),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
      dicabutPada: dicabutPada == null && nullToAbsent
          ? const Value.absent()
          : Value(dicabutPada),
    );
  }

  factory BarisProfilAnak.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisProfilAnak(
      idPendamping: serializer.fromJson<String>(json['idPendamping']),
      idSiswa: serializer.fromJson<String>(json['idSiswa']),
      namaPanggilan: serializer.fromJson<String>(json['namaPanggilan']),
      namaRombel: serializer.fromJson<String>(json['namaRombel']),
      levelAktif: serializer.fromJson<Level?>(json['levelAktif']),
      statusBelajar: serializer.fromJson<StatusBelajar>(json['statusBelajar']),
      persentaseProgres: serializer.fromJson<double>(json['persentaseProgres']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      pinSalt: serializer.fromJson<String>(json['pinSalt']),
      statusPersetujuan: serializer.fromJson<StatusPersetujuan>(
        json['statusPersetujuan'],
      ),
      izinBerbagiTbm: serializer.fromJson<bool>(json['izinBerbagiTbm']),
      statusBab: serializer.fromJson<List<StatusBabProfil>>(json['statusBab']),
      ukuranPaketKb: serializer.fromJson<int?>(json['ukuranPaketKb']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
      dicabutPada: serializer.fromJson<DateTime?>(json['dicabutPada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idPendamping': serializer.toJson<String>(idPendamping),
      'idSiswa': serializer.toJson<String>(idSiswa),
      'namaPanggilan': serializer.toJson<String>(namaPanggilan),
      'namaRombel': serializer.toJson<String>(namaRombel),
      'levelAktif': serializer.toJson<Level?>(levelAktif),
      'statusBelajar': serializer.toJson<StatusBelajar>(statusBelajar),
      'persentaseProgres': serializer.toJson<double>(persentaseProgres),
      'pinHash': serializer.toJson<String>(pinHash),
      'pinSalt': serializer.toJson<String>(pinSalt),
      'statusPersetujuan': serializer.toJson<StatusPersetujuan>(
        statusPersetujuan,
      ),
      'izinBerbagiTbm': serializer.toJson<bool>(izinBerbagiTbm),
      'statusBab': serializer.toJson<List<StatusBabProfil>>(statusBab),
      'ukuranPaketKb': serializer.toJson<int?>(ukuranPaketKb),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
      'dicabutPada': serializer.toJson<DateTime?>(dicabutPada),
    };
  }

  BarisProfilAnak copyWith({
    String? idPendamping,
    String? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    Value<Level?> levelAktif = const Value.absent(),
    StatusBelajar? statusBelajar,
    double? persentaseProgres,
    String? pinHash,
    String? pinSalt,
    StatusPersetujuan? statusPersetujuan,
    bool? izinBerbagiTbm,
    List<StatusBabProfil>? statusBab,
    Value<int?> ukuranPaketKb = const Value.absent(),
    Value<DateTime?> lastSyncedAt = const Value.absent(),
    Value<DateTime?> dicabutPada = const Value.absent(),
  }) => BarisProfilAnak(
    idPendamping: idPendamping ?? this.idPendamping,
    idSiswa: idSiswa ?? this.idSiswa,
    namaPanggilan: namaPanggilan ?? this.namaPanggilan,
    namaRombel: namaRombel ?? this.namaRombel,
    levelAktif: levelAktif.present ? levelAktif.value : this.levelAktif,
    statusBelajar: statusBelajar ?? this.statusBelajar,
    persentaseProgres: persentaseProgres ?? this.persentaseProgres,
    pinHash: pinHash ?? this.pinHash,
    pinSalt: pinSalt ?? this.pinSalt,
    statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
    izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
    statusBab: statusBab ?? this.statusBab,
    ukuranPaketKb: ukuranPaketKb.present
        ? ukuranPaketKb.value
        : this.ukuranPaketKb,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
    dicabutPada: dicabutPada.present ? dicabutPada.value : this.dicabutPada,
  );
  BarisProfilAnak copyWithCompanion(ProfilAnakCompanion data) {
    return BarisProfilAnak(
      idPendamping: data.idPendamping.present
          ? data.idPendamping.value
          : this.idPendamping,
      idSiswa: data.idSiswa.present ? data.idSiswa.value : this.idSiswa,
      namaPanggilan: data.namaPanggilan.present
          ? data.namaPanggilan.value
          : this.namaPanggilan,
      namaRombel: data.namaRombel.present
          ? data.namaRombel.value
          : this.namaRombel,
      levelAktif: data.levelAktif.present
          ? data.levelAktif.value
          : this.levelAktif,
      statusBelajar: data.statusBelajar.present
          ? data.statusBelajar.value
          : this.statusBelajar,
      persentaseProgres: data.persentaseProgres.present
          ? data.persentaseProgres.value
          : this.persentaseProgres,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      statusPersetujuan: data.statusPersetujuan.present
          ? data.statusPersetujuan.value
          : this.statusPersetujuan,
      izinBerbagiTbm: data.izinBerbagiTbm.present
          ? data.izinBerbagiTbm.value
          : this.izinBerbagiTbm,
      statusBab: data.statusBab.present ? data.statusBab.value : this.statusBab,
      ukuranPaketKb: data.ukuranPaketKb.present
          ? data.ukuranPaketKb.value
          : this.ukuranPaketKb,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
      dicabutPada: data.dicabutPada.present
          ? data.dicabutPada.value
          : this.dicabutPada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisProfilAnak(')
          ..write('idPendamping: $idPendamping, ')
          ..write('idSiswa: $idSiswa, ')
          ..write('namaPanggilan: $namaPanggilan, ')
          ..write('namaRombel: $namaRombel, ')
          ..write('levelAktif: $levelAktif, ')
          ..write('statusBelajar: $statusBelajar, ')
          ..write('persentaseProgres: $persentaseProgres, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('statusPersetujuan: $statusPersetujuan, ')
          ..write('izinBerbagiTbm: $izinBerbagiTbm, ')
          ..write('statusBab: $statusBab, ')
          ..write('ukuranPaketKb: $ukuranPaketKb, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('dicabutPada: $dicabutPada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idPendamping,
    idSiswa,
    namaPanggilan,
    namaRombel,
    levelAktif,
    statusBelajar,
    persentaseProgres,
    pinHash,
    pinSalt,
    statusPersetujuan,
    izinBerbagiTbm,
    statusBab,
    ukuranPaketKb,
    lastSyncedAt,
    dicabutPada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisProfilAnak &&
          other.idPendamping == this.idPendamping &&
          other.idSiswa == this.idSiswa &&
          other.namaPanggilan == this.namaPanggilan &&
          other.namaRombel == this.namaRombel &&
          other.levelAktif == this.levelAktif &&
          other.statusBelajar == this.statusBelajar &&
          other.persentaseProgres == this.persentaseProgres &&
          other.pinHash == this.pinHash &&
          other.pinSalt == this.pinSalt &&
          other.statusPersetujuan == this.statusPersetujuan &&
          other.izinBerbagiTbm == this.izinBerbagiTbm &&
          other.statusBab == this.statusBab &&
          other.ukuranPaketKb == this.ukuranPaketKb &&
          other.lastSyncedAt == this.lastSyncedAt &&
          other.dicabutPada == this.dicabutPada);
}

class ProfilAnakCompanion extends UpdateCompanion<BarisProfilAnak> {
  final Value<String> idPendamping;
  final Value<String> idSiswa;
  final Value<String> namaPanggilan;
  final Value<String> namaRombel;
  final Value<Level?> levelAktif;
  final Value<StatusBelajar> statusBelajar;
  final Value<double> persentaseProgres;
  final Value<String> pinHash;
  final Value<String> pinSalt;
  final Value<StatusPersetujuan> statusPersetujuan;
  final Value<bool> izinBerbagiTbm;
  final Value<List<StatusBabProfil>> statusBab;
  final Value<int?> ukuranPaketKb;
  final Value<DateTime?> lastSyncedAt;
  final Value<DateTime?> dicabutPada;
  final Value<int> rowid;
  const ProfilAnakCompanion({
    this.idPendamping = const Value.absent(),
    this.idSiswa = const Value.absent(),
    this.namaPanggilan = const Value.absent(),
    this.namaRombel = const Value.absent(),
    this.levelAktif = const Value.absent(),
    this.statusBelajar = const Value.absent(),
    this.persentaseProgres = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.statusPersetujuan = const Value.absent(),
    this.izinBerbagiTbm = const Value.absent(),
    this.statusBab = const Value.absent(),
    this.ukuranPaketKb = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.dicabutPada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilAnakCompanion.insert({
    required String idPendamping,
    required String idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    this.levelAktif = const Value.absent(),
    required StatusBelajar statusBelajar,
    required double persentaseProgres,
    required String pinHash,
    required String pinSalt,
    required StatusPersetujuan statusPersetujuan,
    required bool izinBerbagiTbm,
    required List<StatusBabProfil> statusBab,
    this.ukuranPaketKb = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.dicabutPada = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : idPendamping = Value(idPendamping),
       idSiswa = Value(idSiswa),
       namaPanggilan = Value(namaPanggilan),
       namaRombel = Value(namaRombel),
       statusBelajar = Value(statusBelajar),
       persentaseProgres = Value(persentaseProgres),
       pinHash = Value(pinHash),
       pinSalt = Value(pinSalt),
       statusPersetujuan = Value(statusPersetujuan),
       izinBerbagiTbm = Value(izinBerbagiTbm),
       statusBab = Value(statusBab);
  static Insertable<BarisProfilAnak> custom({
    Expression<String>? idPendamping,
    Expression<String>? idSiswa,
    Expression<String>? namaPanggilan,
    Expression<String>? namaRombel,
    Expression<String>? levelAktif,
    Expression<String>? statusBelajar,
    Expression<double>? persentaseProgres,
    Expression<String>? pinHash,
    Expression<String>? pinSalt,
    Expression<String>? statusPersetujuan,
    Expression<bool>? izinBerbagiTbm,
    Expression<String>? statusBab,
    Expression<int>? ukuranPaketKb,
    Expression<DateTime>? lastSyncedAt,
    Expression<DateTime>? dicabutPada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idPendamping != null) 'id_pendamping': idPendamping,
      if (idSiswa != null) 'id_siswa': idSiswa,
      if (namaPanggilan != null) 'nama_panggilan': namaPanggilan,
      if (namaRombel != null) 'nama_rombel': namaRombel,
      if (levelAktif != null) 'level_aktif': levelAktif,
      if (statusBelajar != null) 'status_belajar': statusBelajar,
      if (persentaseProgres != null) 'persentase_progres': persentaseProgres,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (statusPersetujuan != null) 'status_persetujuan': statusPersetujuan,
      if (izinBerbagiTbm != null) 'izin_berbagi_tbm': izinBerbagiTbm,
      if (statusBab != null) 'status_bab': statusBab,
      if (ukuranPaketKb != null) 'ukuran_paket_kb': ukuranPaketKb,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (dicabutPada != null) 'dicabut_pada': dicabutPada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilAnakCompanion copyWith({
    Value<String>? idPendamping,
    Value<String>? idSiswa,
    Value<String>? namaPanggilan,
    Value<String>? namaRombel,
    Value<Level?>? levelAktif,
    Value<StatusBelajar>? statusBelajar,
    Value<double>? persentaseProgres,
    Value<String>? pinHash,
    Value<String>? pinSalt,
    Value<StatusPersetujuan>? statusPersetujuan,
    Value<bool>? izinBerbagiTbm,
    Value<List<StatusBabProfil>>? statusBab,
    Value<int?>? ukuranPaketKb,
    Value<DateTime?>? lastSyncedAt,
    Value<DateTime?>? dicabutPada,
    Value<int>? rowid,
  }) {
    return ProfilAnakCompanion(
      idPendamping: idPendamping ?? this.idPendamping,
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      namaRombel: namaRombel ?? this.namaRombel,
      levelAktif: levelAktif ?? this.levelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      persentaseProgres: persentaseProgres ?? this.persentaseProgres,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      statusPersetujuan: statusPersetujuan ?? this.statusPersetujuan,
      izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
      statusBab: statusBab ?? this.statusBab,
      ukuranPaketKb: ukuranPaketKb ?? this.ukuranPaketKb,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      dicabutPada: dicabutPada ?? this.dicabutPada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idPendamping.present) {
      map['id_pendamping'] = Variable<String>(idPendamping.value);
    }
    if (idSiswa.present) {
      map['id_siswa'] = Variable<String>(idSiswa.value);
    }
    if (namaPanggilan.present) {
      map['nama_panggilan'] = Variable<String>(namaPanggilan.value);
    }
    if (namaRombel.present) {
      map['nama_rombel'] = Variable<String>(namaRombel.value);
    }
    if (levelAktif.present) {
      map['level_aktif'] = Variable<String>(
        $ProfilAnakTable.$converterlevelAktifn.toSql(levelAktif.value),
      );
    }
    if (statusBelajar.present) {
      map['status_belajar'] = Variable<String>(
        $ProfilAnakTable.$converterstatusBelajar.toSql(statusBelajar.value),
      );
    }
    if (persentaseProgres.present) {
      map['persentase_progres'] = Variable<double>(persentaseProgres.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (statusPersetujuan.present) {
      map['status_persetujuan'] = Variable<String>(
        $ProfilAnakTable.$converterstatusPersetujuan.toSql(
          statusPersetujuan.value,
        ),
      );
    }
    if (izinBerbagiTbm.present) {
      map['izin_berbagi_tbm'] = Variable<bool>(izinBerbagiTbm.value);
    }
    if (statusBab.present) {
      map['status_bab'] = Variable<String>(
        $ProfilAnakTable.$converterstatusBab.toSql(statusBab.value),
      );
    }
    if (ukuranPaketKb.present) {
      map['ukuran_paket_kb'] = Variable<int>(ukuranPaketKb.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (dicabutPada.present) {
      map['dicabut_pada'] = Variable<DateTime>(dicabutPada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilAnakCompanion(')
          ..write('idPendamping: $idPendamping, ')
          ..write('idSiswa: $idSiswa, ')
          ..write('namaPanggilan: $namaPanggilan, ')
          ..write('namaRombel: $namaRombel, ')
          ..write('levelAktif: $levelAktif, ')
          ..write('statusBelajar: $statusBelajar, ')
          ..write('persentaseProgres: $persentaseProgres, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('statusPersetujuan: $statusPersetujuan, ')
          ..write('izinBerbagiTbm: $izinBerbagiTbm, ')
          ..write('statusBab: $statusBab, ')
          ..write('ukuranPaketKb: $ukuranPaketKb, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
          ..write('dicabutPada: $dicabutPada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaketLevelTable extends PaketLevel
    with TableInfo<$PaketLevelTable, BarisPaketLevel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaketLevelTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<Level, String> idLevel =
      GeneratedColumn<String>(
        'id_level',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<Level>($PaketLevelTable.$converteridLevel);
  static const VerificationMeta _isiMeta = const VerificationMeta('isi');
  @override
  late final GeneratedColumn<String> isi = GeneratedColumn<String>(
    'isi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _folderBerkasMeta = const VerificationMeta(
    'folderBerkas',
  );
  @override
  late final GeneratedColumn<String> folderBerkas = GeneratedColumn<String>(
    'folder_berkas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ukuranByteMeta = const VerificationMeta(
    'ukuranByte',
  );
  @override
  late final GeneratedColumn<int> ukuranByte = GeneratedColumn<int>(
    'ukuran_byte',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diunduhPadaMeta = const VerificationMeta(
    'diunduhPada',
  );
  @override
  late final GeneratedColumn<DateTime> diunduhPada = GeneratedColumn<DateTime>(
    'diunduh_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idLevel,
    isi,
    folderBerkas,
    ukuranByte,
    diunduhPada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'paket_level';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPaketLevel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('isi')) {
      context.handle(
        _isiMeta,
        isi.isAcceptableOrUnknown(data['isi']!, _isiMeta),
      );
    } else if (isInserting) {
      context.missing(_isiMeta);
    }
    if (data.containsKey('folder_berkas')) {
      context.handle(
        _folderBerkasMeta,
        folderBerkas.isAcceptableOrUnknown(
          data['folder_berkas']!,
          _folderBerkasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_folderBerkasMeta);
    }
    if (data.containsKey('ukuran_byte')) {
      context.handle(
        _ukuranByteMeta,
        ukuranByte.isAcceptableOrUnknown(data['ukuran_byte']!, _ukuranByteMeta),
      );
    } else if (isInserting) {
      context.missing(_ukuranByteMeta);
    }
    if (data.containsKey('diunduh_pada')) {
      context.handle(
        _diunduhPadaMeta,
        diunduhPada.isAcceptableOrUnknown(
          data['diunduh_pada']!,
          _diunduhPadaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diunduhPadaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idLevel};
  @override
  BarisPaketLevel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPaketLevel(
      idLevel: $PaketLevelTable.$converteridLevel.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}id_level'],
        )!,
      ),
      isi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isi'],
      )!,
      folderBerkas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}folder_berkas'],
      )!,
      ukuranByte: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ukuran_byte'],
      )!,
      diunduhPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diunduh_pada'],
      )!,
    );
  }

  @override
  $PaketLevelTable createAlias(String alias) {
    return $PaketLevelTable(attachedDatabase, alias);
  }

  static TypeConverter<Level, String> $converteridLevel = _konverterLevel;
}

class BarisPaketLevel extends DataClass implements Insertable<BarisPaketLevel> {
  final Level idLevel;

  /// `PaketOffline` dari server, JSON.
  final String isi;

  /// Nama folder berkas audio dan ilustrasi, di dalam folder paket aplikasi.
  final String folderBerkas;
  final int ukuranByte;
  final DateTime diunduhPada;
  const BarisPaketLevel({
    required this.idLevel,
    required this.isi,
    required this.folderBerkas,
    required this.ukuranByte,
    required this.diunduhPada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['id_level'] = Variable<String>(
        $PaketLevelTable.$converteridLevel.toSql(idLevel),
      );
    }
    map['isi'] = Variable<String>(isi);
    map['folder_berkas'] = Variable<String>(folderBerkas);
    map['ukuran_byte'] = Variable<int>(ukuranByte);
    map['diunduh_pada'] = Variable<DateTime>(diunduhPada);
    return map;
  }

  PaketLevelCompanion toCompanion(bool nullToAbsent) {
    return PaketLevelCompanion(
      idLevel: Value(idLevel),
      isi: Value(isi),
      folderBerkas: Value(folderBerkas),
      ukuranByte: Value(ukuranByte),
      diunduhPada: Value(diunduhPada),
    );
  }

  factory BarisPaketLevel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPaketLevel(
      idLevel: serializer.fromJson<Level>(json['idLevel']),
      isi: serializer.fromJson<String>(json['isi']),
      folderBerkas: serializer.fromJson<String>(json['folderBerkas']),
      ukuranByte: serializer.fromJson<int>(json['ukuranByte']),
      diunduhPada: serializer.fromJson<DateTime>(json['diunduhPada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idLevel': serializer.toJson<Level>(idLevel),
      'isi': serializer.toJson<String>(isi),
      'folderBerkas': serializer.toJson<String>(folderBerkas),
      'ukuranByte': serializer.toJson<int>(ukuranByte),
      'diunduhPada': serializer.toJson<DateTime>(diunduhPada),
    };
  }

  BarisPaketLevel copyWith({
    Level? idLevel,
    String? isi,
    String? folderBerkas,
    int? ukuranByte,
    DateTime? diunduhPada,
  }) => BarisPaketLevel(
    idLevel: idLevel ?? this.idLevel,
    isi: isi ?? this.isi,
    folderBerkas: folderBerkas ?? this.folderBerkas,
    ukuranByte: ukuranByte ?? this.ukuranByte,
    diunduhPada: diunduhPada ?? this.diunduhPada,
  );
  BarisPaketLevel copyWithCompanion(PaketLevelCompanion data) {
    return BarisPaketLevel(
      idLevel: data.idLevel.present ? data.idLevel.value : this.idLevel,
      isi: data.isi.present ? data.isi.value : this.isi,
      folderBerkas: data.folderBerkas.present
          ? data.folderBerkas.value
          : this.folderBerkas,
      ukuranByte: data.ukuranByte.present
          ? data.ukuranByte.value
          : this.ukuranByte,
      diunduhPada: data.diunduhPada.present
          ? data.diunduhPada.value
          : this.diunduhPada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPaketLevel(')
          ..write('idLevel: $idLevel, ')
          ..write('isi: $isi, ')
          ..write('folderBerkas: $folderBerkas, ')
          ..write('ukuranByte: $ukuranByte, ')
          ..write('diunduhPada: $diunduhPada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(idLevel, isi, folderBerkas, ukuranByte, diunduhPada);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPaketLevel &&
          other.idLevel == this.idLevel &&
          other.isi == this.isi &&
          other.folderBerkas == this.folderBerkas &&
          other.ukuranByte == this.ukuranByte &&
          other.diunduhPada == this.diunduhPada);
}

class PaketLevelCompanion extends UpdateCompanion<BarisPaketLevel> {
  final Value<Level> idLevel;
  final Value<String> isi;
  final Value<String> folderBerkas;
  final Value<int> ukuranByte;
  final Value<DateTime> diunduhPada;
  final Value<int> rowid;
  const PaketLevelCompanion({
    this.idLevel = const Value.absent(),
    this.isi = const Value.absent(),
    this.folderBerkas = const Value.absent(),
    this.ukuranByte = const Value.absent(),
    this.diunduhPada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaketLevelCompanion.insert({
    required Level idLevel,
    required String isi,
    required String folderBerkas,
    required int ukuranByte,
    required DateTime diunduhPada,
    this.rowid = const Value.absent(),
  }) : idLevel = Value(idLevel),
       isi = Value(isi),
       folderBerkas = Value(folderBerkas),
       ukuranByte = Value(ukuranByte),
       diunduhPada = Value(diunduhPada);
  static Insertable<BarisPaketLevel> custom({
    Expression<String>? idLevel,
    Expression<String>? isi,
    Expression<String>? folderBerkas,
    Expression<int>? ukuranByte,
    Expression<DateTime>? diunduhPada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idLevel != null) 'id_level': idLevel,
      if (isi != null) 'isi': isi,
      if (folderBerkas != null) 'folder_berkas': folderBerkas,
      if (ukuranByte != null) 'ukuran_byte': ukuranByte,
      if (diunduhPada != null) 'diunduh_pada': diunduhPada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaketLevelCompanion copyWith({
    Value<Level>? idLevel,
    Value<String>? isi,
    Value<String>? folderBerkas,
    Value<int>? ukuranByte,
    Value<DateTime>? diunduhPada,
    Value<int>? rowid,
  }) {
    return PaketLevelCompanion(
      idLevel: idLevel ?? this.idLevel,
      isi: isi ?? this.isi,
      folderBerkas: folderBerkas ?? this.folderBerkas,
      ukuranByte: ukuranByte ?? this.ukuranByte,
      diunduhPada: diunduhPada ?? this.diunduhPada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idLevel.present) {
      map['id_level'] = Variable<String>(
        $PaketLevelTable.$converteridLevel.toSql(idLevel.value),
      );
    }
    if (isi.present) {
      map['isi'] = Variable<String>(isi.value);
    }
    if (folderBerkas.present) {
      map['folder_berkas'] = Variable<String>(folderBerkas.value);
    }
    if (ukuranByte.present) {
      map['ukuran_byte'] = Variable<int>(ukuranByte.value);
    }
    if (diunduhPada.present) {
      map['diunduh_pada'] = Variable<DateTime>(diunduhPada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaketLevelCompanion(')
          ..write('idLevel: $idLevel, ')
          ..write('isi: $isi, ')
          ..write('folderBerkas: $folderBerkas, ')
          ..write('ukuranByte: $ukuranByte, ')
          ..write('diunduhPada: $diunduhPada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AntreanLatihanTable extends AntreanLatihan
    with TableInfo<$AntreanLatihanTable, BarisAntreanLatihan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AntreanLatihanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idPercobaanLokalMeta = const VerificationMeta(
    'idPercobaanLokal',
  );
  @override
  late final GeneratedColumn<String> idPercobaanLokal = GeneratedColumn<String>(
    'id_percobaan_lokal',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idSiswaMeta = const VerificationMeta(
    'idSiswa',
  );
  @override
  late final GeneratedColumn<String> idSiswa = GeneratedColumn<String>(
    'id_siswa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idBabMeta = const VerificationMeta('idBab');
  @override
  late final GeneratedColumn<String> idBab = GeneratedColumn<String>(
    'id_bab',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idPendampingMeta = const VerificationMeta(
    'idPendamping',
  );
  @override
  late final GeneratedColumn<String> idPendamping = GeneratedColumn<String>(
    'id_pendamping',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _skorMeta = const VerificationMeta('skor');
  @override
  late final GeneratedColumn<double> skor = GeneratedColumn<double>(
    'skor',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuKerjaAsliMeta = const VerificationMeta(
    'waktuKerjaAsli',
  );
  @override
  late final GeneratedColumn<DateTime> waktuKerjaAsli =
      GeneratedColumn<DateTime>(
        'waktu_kerja_asli',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  late final GeneratedColumnWithTypeConverter<StatusAntrean, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(StatusAntrean.tertunda.kode),
      ).withConverter<StatusAntrean>($AntreanLatihanTable.$converterstatus);
  static const VerificationMeta _kodeTolakMeta = const VerificationMeta(
    'kodeTolak',
  );
  @override
  late final GeneratedColumn<String> kodeTolak = GeneratedColumn<String>(
    'kode_tolak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    idPercobaanLokal,
    idSiswa,
    idBab,
    idPendamping,
    skor,
    waktuKerjaAsli,
    status,
    kodeTolak,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'antrean_latihan';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisAntreanLatihan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_percobaan_lokal')) {
      context.handle(
        _idPercobaanLokalMeta,
        idPercobaanLokal.isAcceptableOrUnknown(
          data['id_percobaan_lokal']!,
          _idPercobaanLokalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idPercobaanLokalMeta);
    }
    if (data.containsKey('id_siswa')) {
      context.handle(
        _idSiswaMeta,
        idSiswa.isAcceptableOrUnknown(data['id_siswa']!, _idSiswaMeta),
      );
    } else if (isInserting) {
      context.missing(_idSiswaMeta);
    }
    if (data.containsKey('id_bab')) {
      context.handle(
        _idBabMeta,
        idBab.isAcceptableOrUnknown(data['id_bab']!, _idBabMeta),
      );
    } else if (isInserting) {
      context.missing(_idBabMeta);
    }
    if (data.containsKey('id_pendamping')) {
      context.handle(
        _idPendampingMeta,
        idPendamping.isAcceptableOrUnknown(
          data['id_pendamping']!,
          _idPendampingMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_idPendampingMeta);
    }
    if (data.containsKey('skor')) {
      context.handle(
        _skorMeta,
        skor.isAcceptableOrUnknown(data['skor']!, _skorMeta),
      );
    } else if (isInserting) {
      context.missing(_skorMeta);
    }
    if (data.containsKey('waktu_kerja_asli')) {
      context.handle(
        _waktuKerjaAsliMeta,
        waktuKerjaAsli.isAcceptableOrUnknown(
          data['waktu_kerja_asli']!,
          _waktuKerjaAsliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waktuKerjaAsliMeta);
    }
    if (data.containsKey('kode_tolak')) {
      context.handle(
        _kodeTolakMeta,
        kodeTolak.isAcceptableOrUnknown(data['kode_tolak']!, _kodeTolakMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idPercobaanLokal};
  @override
  BarisAntreanLatihan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisAntreanLatihan(
      idPercobaanLokal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_percobaan_lokal'],
      )!,
      idSiswa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_siswa'],
      )!,
      idBab: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_bab'],
      )!,
      idPendamping: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_pendamping'],
      )!,
      skor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}skor'],
      )!,
      waktuKerjaAsli: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu_kerja_asli'],
      )!,
      status: $AntreanLatihanTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      kodeTolak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode_tolak'],
      ),
    );
  }

  @override
  $AntreanLatihanTable createAlias(String alias) {
    return $AntreanLatihanTable(attachedDatabase, alias);
  }

  static TypeConverter<StatusAntrean, String> $converterstatus =
      _konverterStatusAntrean;
}

class BarisAntreanLatihan extends DataClass
    implements Insertable<BarisAntreanLatihan> {
  /// UUID v4 buatan HP; kunci idempoten sinkronisasi (ADR-0003).
  final String idPercobaanLokal;
  final String idSiswa;
  final String idBab;
  final String idPendamping;
  final double skor;
  final DateTime waktuKerjaAsli;
  final StatusAntrean status;

  /// `KodeGalat.kode` dari server; hanya untuk status `DITOLAK`.
  final String? kodeTolak;
  const BarisAntreanLatihan({
    required this.idPercobaanLokal,
    required this.idSiswa,
    required this.idBab,
    required this.idPendamping,
    required this.skor,
    required this.waktuKerjaAsli,
    required this.status,
    this.kodeTolak,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_percobaan_lokal'] = Variable<String>(idPercobaanLokal);
    map['id_siswa'] = Variable<String>(idSiswa);
    map['id_bab'] = Variable<String>(idBab);
    map['id_pendamping'] = Variable<String>(idPendamping);
    map['skor'] = Variable<double>(skor);
    map['waktu_kerja_asli'] = Variable<DateTime>(waktuKerjaAsli);
    {
      map['status'] = Variable<String>(
        $AntreanLatihanTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || kodeTolak != null) {
      map['kode_tolak'] = Variable<String>(kodeTolak);
    }
    return map;
  }

  AntreanLatihanCompanion toCompanion(bool nullToAbsent) {
    return AntreanLatihanCompanion(
      idPercobaanLokal: Value(idPercobaanLokal),
      idSiswa: Value(idSiswa),
      idBab: Value(idBab),
      idPendamping: Value(idPendamping),
      skor: Value(skor),
      waktuKerjaAsli: Value(waktuKerjaAsli),
      status: Value(status),
      kodeTolak: kodeTolak == null && nullToAbsent
          ? const Value.absent()
          : Value(kodeTolak),
    );
  }

  factory BarisAntreanLatihan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisAntreanLatihan(
      idPercobaanLokal: serializer.fromJson<String>(json['idPercobaanLokal']),
      idSiswa: serializer.fromJson<String>(json['idSiswa']),
      idBab: serializer.fromJson<String>(json['idBab']),
      idPendamping: serializer.fromJson<String>(json['idPendamping']),
      skor: serializer.fromJson<double>(json['skor']),
      waktuKerjaAsli: serializer.fromJson<DateTime>(json['waktuKerjaAsli']),
      status: serializer.fromJson<StatusAntrean>(json['status']),
      kodeTolak: serializer.fromJson<String?>(json['kodeTolak']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idPercobaanLokal': serializer.toJson<String>(idPercobaanLokal),
      'idSiswa': serializer.toJson<String>(idSiswa),
      'idBab': serializer.toJson<String>(idBab),
      'idPendamping': serializer.toJson<String>(idPendamping),
      'skor': serializer.toJson<double>(skor),
      'waktuKerjaAsli': serializer.toJson<DateTime>(waktuKerjaAsli),
      'status': serializer.toJson<StatusAntrean>(status),
      'kodeTolak': serializer.toJson<String?>(kodeTolak),
    };
  }

  BarisAntreanLatihan copyWith({
    String? idPercobaanLokal,
    String? idSiswa,
    String? idBab,
    String? idPendamping,
    double? skor,
    DateTime? waktuKerjaAsli,
    StatusAntrean? status,
    Value<String?> kodeTolak = const Value.absent(),
  }) => BarisAntreanLatihan(
    idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
    idSiswa: idSiswa ?? this.idSiswa,
    idBab: idBab ?? this.idBab,
    idPendamping: idPendamping ?? this.idPendamping,
    skor: skor ?? this.skor,
    waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
    status: status ?? this.status,
    kodeTolak: kodeTolak.present ? kodeTolak.value : this.kodeTolak,
  );
  BarisAntreanLatihan copyWithCompanion(AntreanLatihanCompanion data) {
    return BarisAntreanLatihan(
      idPercobaanLokal: data.idPercobaanLokal.present
          ? data.idPercobaanLokal.value
          : this.idPercobaanLokal,
      idSiswa: data.idSiswa.present ? data.idSiswa.value : this.idSiswa,
      idBab: data.idBab.present ? data.idBab.value : this.idBab,
      idPendamping: data.idPendamping.present
          ? data.idPendamping.value
          : this.idPendamping,
      skor: data.skor.present ? data.skor.value : this.skor,
      waktuKerjaAsli: data.waktuKerjaAsli.present
          ? data.waktuKerjaAsli.value
          : this.waktuKerjaAsli,
      status: data.status.present ? data.status.value : this.status,
      kodeTolak: data.kodeTolak.present ? data.kodeTolak.value : this.kodeTolak,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisAntreanLatihan(')
          ..write('idPercobaanLokal: $idPercobaanLokal, ')
          ..write('idSiswa: $idSiswa, ')
          ..write('idBab: $idBab, ')
          ..write('idPendamping: $idPendamping, ')
          ..write('skor: $skor, ')
          ..write('waktuKerjaAsli: $waktuKerjaAsli, ')
          ..write('status: $status, ')
          ..write('kodeTolak: $kodeTolak')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idPercobaanLokal,
    idSiswa,
    idBab,
    idPendamping,
    skor,
    waktuKerjaAsli,
    status,
    kodeTolak,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisAntreanLatihan &&
          other.idPercobaanLokal == this.idPercobaanLokal &&
          other.idSiswa == this.idSiswa &&
          other.idBab == this.idBab &&
          other.idPendamping == this.idPendamping &&
          other.skor == this.skor &&
          other.waktuKerjaAsli == this.waktuKerjaAsli &&
          other.status == this.status &&
          other.kodeTolak == this.kodeTolak);
}

class AntreanLatihanCompanion extends UpdateCompanion<BarisAntreanLatihan> {
  final Value<String> idPercobaanLokal;
  final Value<String> idSiswa;
  final Value<String> idBab;
  final Value<String> idPendamping;
  final Value<double> skor;
  final Value<DateTime> waktuKerjaAsli;
  final Value<StatusAntrean> status;
  final Value<String?> kodeTolak;
  final Value<int> rowid;
  const AntreanLatihanCompanion({
    this.idPercobaanLokal = const Value.absent(),
    this.idSiswa = const Value.absent(),
    this.idBab = const Value.absent(),
    this.idPendamping = const Value.absent(),
    this.skor = const Value.absent(),
    this.waktuKerjaAsli = const Value.absent(),
    this.status = const Value.absent(),
    this.kodeTolak = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AntreanLatihanCompanion.insert({
    required String idPercobaanLokal,
    required String idSiswa,
    required String idBab,
    required String idPendamping,
    required double skor,
    required DateTime waktuKerjaAsli,
    this.status = const Value.absent(),
    this.kodeTolak = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : idPercobaanLokal = Value(idPercobaanLokal),
       idSiswa = Value(idSiswa),
       idBab = Value(idBab),
       idPendamping = Value(idPendamping),
       skor = Value(skor),
       waktuKerjaAsli = Value(waktuKerjaAsli);
  static Insertable<BarisAntreanLatihan> custom({
    Expression<String>? idPercobaanLokal,
    Expression<String>? idSiswa,
    Expression<String>? idBab,
    Expression<String>? idPendamping,
    Expression<double>? skor,
    Expression<DateTime>? waktuKerjaAsli,
    Expression<String>? status,
    Expression<String>? kodeTolak,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idPercobaanLokal != null) 'id_percobaan_lokal': idPercobaanLokal,
      if (idSiswa != null) 'id_siswa': idSiswa,
      if (idBab != null) 'id_bab': idBab,
      if (idPendamping != null) 'id_pendamping': idPendamping,
      if (skor != null) 'skor': skor,
      if (waktuKerjaAsli != null) 'waktu_kerja_asli': waktuKerjaAsli,
      if (status != null) 'status': status,
      if (kodeTolak != null) 'kode_tolak': kodeTolak,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AntreanLatihanCompanion copyWith({
    Value<String>? idPercobaanLokal,
    Value<String>? idSiswa,
    Value<String>? idBab,
    Value<String>? idPendamping,
    Value<double>? skor,
    Value<DateTime>? waktuKerjaAsli,
    Value<StatusAntrean>? status,
    Value<String?>? kodeTolak,
    Value<int>? rowid,
  }) {
    return AntreanLatihanCompanion(
      idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
      idSiswa: idSiswa ?? this.idSiswa,
      idBab: idBab ?? this.idBab,
      idPendamping: idPendamping ?? this.idPendamping,
      skor: skor ?? this.skor,
      waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
      status: status ?? this.status,
      kodeTolak: kodeTolak ?? this.kodeTolak,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idPercobaanLokal.present) {
      map['id_percobaan_lokal'] = Variable<String>(idPercobaanLokal.value);
    }
    if (idSiswa.present) {
      map['id_siswa'] = Variable<String>(idSiswa.value);
    }
    if (idBab.present) {
      map['id_bab'] = Variable<String>(idBab.value);
    }
    if (idPendamping.present) {
      map['id_pendamping'] = Variable<String>(idPendamping.value);
    }
    if (skor.present) {
      map['skor'] = Variable<double>(skor.value);
    }
    if (waktuKerjaAsli.present) {
      map['waktu_kerja_asli'] = Variable<DateTime>(waktuKerjaAsli.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $AntreanLatihanTable.$converterstatus.toSql(status.value),
      );
    }
    if (kodeTolak.present) {
      map['kode_tolak'] = Variable<String>(kodeTolak.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AntreanLatihanCompanion(')
          ..write('idPercobaanLokal: $idPercobaanLokal, ')
          ..write('idSiswa: $idSiswa, ')
          ..write('idBab: $idBab, ')
          ..write('idPendamping: $idPendamping, ')
          ..write('skor: $skor, ')
          ..write('waktuKerjaAsli: $waktuKerjaAsli, ')
          ..write('status: $status, ')
          ..write('kodeTolak: $kodeTolak, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PinGagalTable extends PinGagal
    with TableInfo<$PinGagalTable, BarisPinGagal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PinGagalTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idSiswaMeta = const VerificationMeta(
    'idSiswa',
  );
  @override
  late final GeneratedColumn<String> idSiswa = GeneratedColumn<String>(
    'id_siswa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuMeta = const VerificationMeta('waktu');
  @override
  late final GeneratedColumn<DateTime> waktu = GeneratedColumn<DateTime>(
    'waktu',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [idSiswa, waktu];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pin_gagal';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPinGagal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_siswa')) {
      context.handle(
        _idSiswaMeta,
        idSiswa.isAcceptableOrUnknown(data['id_siswa']!, _idSiswaMeta),
      );
    } else if (isInserting) {
      context.missing(_idSiswaMeta);
    }
    if (data.containsKey('waktu')) {
      context.handle(
        _waktuMeta,
        waktu.isAcceptableOrUnknown(data['waktu']!, _waktuMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  BarisPinGagal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPinGagal(
      idSiswa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_siswa'],
      )!,
      waktu: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu'],
      )!,
    );
  }

  @override
  $PinGagalTable createAlias(String alias) {
    return $PinGagalTable(attachedDatabase, alias);
  }
}

class BarisPinGagal extends DataClass implements Insertable<BarisPinGagal> {
  final String idSiswa;
  final DateTime waktu;
  const BarisPinGagal({required this.idSiswa, required this.waktu});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_siswa'] = Variable<String>(idSiswa);
    map['waktu'] = Variable<DateTime>(waktu);
    return map;
  }

  PinGagalCompanion toCompanion(bool nullToAbsent) {
    return PinGagalCompanion(idSiswa: Value(idSiswa), waktu: Value(waktu));
  }

  factory BarisPinGagal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPinGagal(
      idSiswa: serializer.fromJson<String>(json['idSiswa']),
      waktu: serializer.fromJson<DateTime>(json['waktu']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idSiswa': serializer.toJson<String>(idSiswa),
      'waktu': serializer.toJson<DateTime>(waktu),
    };
  }

  BarisPinGagal copyWith({String? idSiswa, DateTime? waktu}) => BarisPinGagal(
    idSiswa: idSiswa ?? this.idSiswa,
    waktu: waktu ?? this.waktu,
  );
  BarisPinGagal copyWithCompanion(PinGagalCompanion data) {
    return BarisPinGagal(
      idSiswa: data.idSiswa.present ? data.idSiswa.value : this.idSiswa,
      waktu: data.waktu.present ? data.waktu.value : this.waktu,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPinGagal(')
          ..write('idSiswa: $idSiswa, ')
          ..write('waktu: $waktu')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(idSiswa, waktu);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPinGagal &&
          other.idSiswa == this.idSiswa &&
          other.waktu == this.waktu);
}

class PinGagalCompanion extends UpdateCompanion<BarisPinGagal> {
  final Value<String> idSiswa;
  final Value<DateTime> waktu;
  final Value<int> rowid;
  const PinGagalCompanion({
    this.idSiswa = const Value.absent(),
    this.waktu = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PinGagalCompanion.insert({
    required String idSiswa,
    required DateTime waktu,
    this.rowid = const Value.absent(),
  }) : idSiswa = Value(idSiswa),
       waktu = Value(waktu);
  static Insertable<BarisPinGagal> custom({
    Expression<String>? idSiswa,
    Expression<DateTime>? waktu,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idSiswa != null) 'id_siswa': idSiswa,
      if (waktu != null) 'waktu': waktu,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PinGagalCompanion copyWith({
    Value<String>? idSiswa,
    Value<DateTime>? waktu,
    Value<int>? rowid,
  }) {
    return PinGagalCompanion(
      idSiswa: idSiswa ?? this.idSiswa,
      waktu: waktu ?? this.waktu,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idSiswa.present) {
      map['id_siswa'] = Variable<String>(idSiswa.value);
    }
    if (waktu.present) {
      map['waktu'] = Variable<DateTime>(waktu.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PinGagalCompanion(')
          ..write('idSiswa: $idSiswa, ')
          ..write('waktu: $waktu, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$JeniuzKidsOfflineDb extends GeneratedDatabase {
  _$JeniuzKidsOfflineDb(QueryExecutor e) : super(e);
  $JeniuzKidsOfflineDbManager get managers => $JeniuzKidsOfflineDbManager(this);
  late final $ProfilAnakTable profilAnak = $ProfilAnakTable(this);
  late final $PaketLevelTable paketLevel = $PaketLevelTable(this);
  late final $AntreanLatihanTable antreanLatihan = $AntreanLatihanTable(this);
  late final $PinGagalTable pinGagal = $PinGagalTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profilAnak,
    paketLevel,
    antreanLatihan,
    pinGagal,
  ];
}

typedef $$ProfilAnakTableCreateCompanionBuilder =
    ProfilAnakCompanion Function({
      required String idPendamping,
      required String idSiswa,
      required String namaPanggilan,
      required String namaRombel,
      Value<Level?> levelAktif,
      required StatusBelajar statusBelajar,
      required double persentaseProgres,
      required String pinHash,
      required String pinSalt,
      required StatusPersetujuan statusPersetujuan,
      required bool izinBerbagiTbm,
      required List<StatusBabProfil> statusBab,
      Value<int?> ukuranPaketKb,
      Value<DateTime?> lastSyncedAt,
      Value<DateTime?> dicabutPada,
      Value<int> rowid,
    });
typedef $$ProfilAnakTableUpdateCompanionBuilder =
    ProfilAnakCompanion Function({
      Value<String> idPendamping,
      Value<String> idSiswa,
      Value<String> namaPanggilan,
      Value<String> namaRombel,
      Value<Level?> levelAktif,
      Value<StatusBelajar> statusBelajar,
      Value<double> persentaseProgres,
      Value<String> pinHash,
      Value<String> pinSalt,
      Value<StatusPersetujuan> statusPersetujuan,
      Value<bool> izinBerbagiTbm,
      Value<List<StatusBabProfil>> statusBab,
      Value<int?> ukuranPaketKb,
      Value<DateTime?> lastSyncedAt,
      Value<DateTime?> dicabutPada,
      Value<int> rowid,
    });

class $$ProfilAnakTableFilterComposer
    extends Composer<_$JeniuzKidsOfflineDb, $ProfilAnakTable> {
  $$ProfilAnakTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPanggilan => $composableBuilder(
    column: $table.namaPanggilan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaRombel => $composableBuilder(
    column: $table.namaRombel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Level?, Level, String> get levelAktif =>
      $composableBuilder(
        column: $table.levelAktif,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<StatusBelajar, StatusBelajar, String>
  get statusBelajar => $composableBuilder(
    column: $table.statusBelajar,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<double> get persentaseProgres => $composableBuilder(
    column: $table.persentaseProgres,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StatusPersetujuan, StatusPersetujuan, String>
  get statusPersetujuan => $composableBuilder(
    column: $table.statusPersetujuan,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get izinBerbagiTbm => $composableBuilder(
    column: $table.izinBerbagiTbm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<
    List<StatusBabProfil>,
    List<StatusBabProfil>,
    String
  >
  get statusBab => $composableBuilder(
    column: $table.statusBab,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get ukuranPaketKb => $composableBuilder(
    column: $table.ukuranPaketKb,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dicabutPada => $composableBuilder(
    column: $table.dicabutPada,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilAnakTableOrderingComposer
    extends Composer<_$JeniuzKidsOfflineDb, $ProfilAnakTable> {
  $$ProfilAnakTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPanggilan => $composableBuilder(
    column: $table.namaPanggilan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaRombel => $composableBuilder(
    column: $table.namaRombel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get levelAktif => $composableBuilder(
    column: $table.levelAktif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusBelajar => $composableBuilder(
    column: $table.statusBelajar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get persentaseProgres => $composableBuilder(
    column: $table.persentaseProgres,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusPersetujuan => $composableBuilder(
    column: $table.statusPersetujuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get izinBerbagiTbm => $composableBuilder(
    column: $table.izinBerbagiTbm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusBab => $composableBuilder(
    column: $table.statusBab,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ukuranPaketKb => $composableBuilder(
    column: $table.ukuranPaketKb,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dicabutPada => $composableBuilder(
    column: $table.dicabutPada,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilAnakTableAnnotationComposer
    extends Composer<_$JeniuzKidsOfflineDb, $ProfilAnakTable> {
  $$ProfilAnakTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idSiswa =>
      $composableBuilder(column: $table.idSiswa, builder: (column) => column);

  GeneratedColumn<String> get namaPanggilan => $composableBuilder(
    column: $table.namaPanggilan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaRombel => $composableBuilder(
    column: $table.namaRombel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Level?, String> get levelAktif =>
      $composableBuilder(
        column: $table.levelAktif,
        builder: (column) => column,
      );

  GeneratedColumnWithTypeConverter<StatusBelajar, String> get statusBelajar =>
      $composableBuilder(
        column: $table.statusBelajar,
        builder: (column) => column,
      );

  GeneratedColumn<double> get persentaseProgres => $composableBuilder(
    column: $table.persentaseProgres,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<StatusPersetujuan, String>
  get statusPersetujuan => $composableBuilder(
    column: $table.statusPersetujuan,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get izinBerbagiTbm => $composableBuilder(
    column: $table.izinBerbagiTbm,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<StatusBabProfil>, String>
  get statusBab =>
      $composableBuilder(column: $table.statusBab, builder: (column) => column);

  GeneratedColumn<int> get ukuranPaketKb => $composableBuilder(
    column: $table.ukuranPaketKb,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dicabutPada => $composableBuilder(
    column: $table.dicabutPada,
    builder: (column) => column,
  );
}

class $$ProfilAnakTableTableManager
    extends
        RootTableManager<
          _$JeniuzKidsOfflineDb,
          $ProfilAnakTable,
          BarisProfilAnak,
          $$ProfilAnakTableFilterComposer,
          $$ProfilAnakTableOrderingComposer,
          $$ProfilAnakTableAnnotationComposer,
          $$ProfilAnakTableCreateCompanionBuilder,
          $$ProfilAnakTableUpdateCompanionBuilder,
          (
            BarisProfilAnak,
            BaseReferences<
              _$JeniuzKidsOfflineDb,
              $ProfilAnakTable,
              BarisProfilAnak
            >,
          ),
          BarisProfilAnak,
          PrefetchHooks Function()
        > {
  $$ProfilAnakTableTableManager(
    _$JeniuzKidsOfflineDb db,
    $ProfilAnakTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilAnakTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilAnakTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilAnakTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> idPendamping = const Value.absent(),
                Value<String> idSiswa = const Value.absent(),
                Value<String> namaPanggilan = const Value.absent(),
                Value<String> namaRombel = const Value.absent(),
                Value<Level?> levelAktif = const Value.absent(),
                Value<StatusBelajar> statusBelajar = const Value.absent(),
                Value<double> persentaseProgres = const Value.absent(),
                Value<String> pinHash = const Value.absent(),
                Value<String> pinSalt = const Value.absent(),
                Value<StatusPersetujuan> statusPersetujuan =
                    const Value.absent(),
                Value<bool> izinBerbagiTbm = const Value.absent(),
                Value<List<StatusBabProfil>> statusBab = const Value.absent(),
                Value<int?> ukuranPaketKb = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<DateTime?> dicabutPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilAnakCompanion(
                idPendamping: idPendamping,
                idSiswa: idSiswa,
                namaPanggilan: namaPanggilan,
                namaRombel: namaRombel,
                levelAktif: levelAktif,
                statusBelajar: statusBelajar,
                persentaseProgres: persentaseProgres,
                pinHash: pinHash,
                pinSalt: pinSalt,
                statusPersetujuan: statusPersetujuan,
                izinBerbagiTbm: izinBerbagiTbm,
                statusBab: statusBab,
                ukuranPaketKb: ukuranPaketKb,
                lastSyncedAt: lastSyncedAt,
                dicabutPada: dicabutPada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idPendamping,
                required String idSiswa,
                required String namaPanggilan,
                required String namaRombel,
                Value<Level?> levelAktif = const Value.absent(),
                required StatusBelajar statusBelajar,
                required double persentaseProgres,
                required String pinHash,
                required String pinSalt,
                required StatusPersetujuan statusPersetujuan,
                required bool izinBerbagiTbm,
                required List<StatusBabProfil> statusBab,
                Value<int?> ukuranPaketKb = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<DateTime?> dicabutPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilAnakCompanion.insert(
                idPendamping: idPendamping,
                idSiswa: idSiswa,
                namaPanggilan: namaPanggilan,
                namaRombel: namaRombel,
                levelAktif: levelAktif,
                statusBelajar: statusBelajar,
                persentaseProgres: persentaseProgres,
                pinHash: pinHash,
                pinSalt: pinSalt,
                statusPersetujuan: statusPersetujuan,
                izinBerbagiTbm: izinBerbagiTbm,
                statusBab: statusBab,
                ukuranPaketKb: ukuranPaketKb,
                lastSyncedAt: lastSyncedAt,
                dicabutPada: dicabutPada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilAnakTable, BarisProfilAnak>(table),
                  BaseReferences<
                    _$JeniuzKidsOfflineDb,
                    $ProfilAnakTable,
                    BarisProfilAnak
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilAnakTableProcessedTableManager =
    ProcessedTableManager<
      _$JeniuzKidsOfflineDb,
      $ProfilAnakTable,
      BarisProfilAnak,
      $$ProfilAnakTableFilterComposer,
      $$ProfilAnakTableOrderingComposer,
      $$ProfilAnakTableAnnotationComposer,
      $$ProfilAnakTableCreateCompanionBuilder,
      $$ProfilAnakTableUpdateCompanionBuilder,
      (
        BarisProfilAnak,
        BaseReferences<
          _$JeniuzKidsOfflineDb,
          $ProfilAnakTable,
          BarisProfilAnak
        >,
      ),
      BarisProfilAnak,
      PrefetchHooks Function()
    >;
typedef $$PaketLevelTableCreateCompanionBuilder =
    PaketLevelCompanion Function({
      required Level idLevel,
      required String isi,
      required String folderBerkas,
      required int ukuranByte,
      required DateTime diunduhPada,
      Value<int> rowid,
    });
typedef $$PaketLevelTableUpdateCompanionBuilder =
    PaketLevelCompanion Function({
      Value<Level> idLevel,
      Value<String> isi,
      Value<String> folderBerkas,
      Value<int> ukuranByte,
      Value<DateTime> diunduhPada,
      Value<int> rowid,
    });

class $$PaketLevelTableFilterComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PaketLevelTable> {
  $$PaketLevelTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<Level, Level, String> get idLevel =>
      $composableBuilder(
        column: $table.idLevel,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get folderBerkas => $composableBuilder(
    column: $table.folderBerkas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ukuranByte => $composableBuilder(
    column: $table.ukuranByte,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diunduhPada => $composableBuilder(
    column: $table.diunduhPada,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PaketLevelTableOrderingComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PaketLevelTable> {
  $$PaketLevelTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idLevel => $composableBuilder(
    column: $table.idLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get folderBerkas => $composableBuilder(
    column: $table.folderBerkas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ukuranByte => $composableBuilder(
    column: $table.ukuranByte,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diunduhPada => $composableBuilder(
    column: $table.diunduhPada,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PaketLevelTableAnnotationComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PaketLevelTable> {
  $$PaketLevelTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<Level, String> get idLevel =>
      $composableBuilder(column: $table.idLevel, builder: (column) => column);

  GeneratedColumn<String> get isi =>
      $composableBuilder(column: $table.isi, builder: (column) => column);

  GeneratedColumn<String> get folderBerkas => $composableBuilder(
    column: $table.folderBerkas,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ukuranByte => $composableBuilder(
    column: $table.ukuranByte,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get diunduhPada => $composableBuilder(
    column: $table.diunduhPada,
    builder: (column) => column,
  );
}

class $$PaketLevelTableTableManager
    extends
        RootTableManager<
          _$JeniuzKidsOfflineDb,
          $PaketLevelTable,
          BarisPaketLevel,
          $$PaketLevelTableFilterComposer,
          $$PaketLevelTableOrderingComposer,
          $$PaketLevelTableAnnotationComposer,
          $$PaketLevelTableCreateCompanionBuilder,
          $$PaketLevelTableUpdateCompanionBuilder,
          (
            BarisPaketLevel,
            BaseReferences<
              _$JeniuzKidsOfflineDb,
              $PaketLevelTable,
              BarisPaketLevel
            >,
          ),
          BarisPaketLevel,
          PrefetchHooks Function()
        > {
  $$PaketLevelTableTableManager(
    _$JeniuzKidsOfflineDb db,
    $PaketLevelTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaketLevelTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaketLevelTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaketLevelTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<Level> idLevel = const Value.absent(),
                Value<String> isi = const Value.absent(),
                Value<String> folderBerkas = const Value.absent(),
                Value<int> ukuranByte = const Value.absent(),
                Value<DateTime> diunduhPada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaketLevelCompanion(
                idLevel: idLevel,
                isi: isi,
                folderBerkas: folderBerkas,
                ukuranByte: ukuranByte,
                diunduhPada: diunduhPada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required Level idLevel,
                required String isi,
                required String folderBerkas,
                required int ukuranByte,
                required DateTime diunduhPada,
                Value<int> rowid = const Value.absent(),
              }) => PaketLevelCompanion.insert(
                idLevel: idLevel,
                isi: isi,
                folderBerkas: folderBerkas,
                ukuranByte: ukuranByte,
                diunduhPada: diunduhPada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaketLevelTable, BarisPaketLevel>(table),
                  BaseReferences<
                    _$JeniuzKidsOfflineDb,
                    $PaketLevelTable,
                    BarisPaketLevel
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PaketLevelTableProcessedTableManager =
    ProcessedTableManager<
      _$JeniuzKidsOfflineDb,
      $PaketLevelTable,
      BarisPaketLevel,
      $$PaketLevelTableFilterComposer,
      $$PaketLevelTableOrderingComposer,
      $$PaketLevelTableAnnotationComposer,
      $$PaketLevelTableCreateCompanionBuilder,
      $$PaketLevelTableUpdateCompanionBuilder,
      (
        BarisPaketLevel,
        BaseReferences<
          _$JeniuzKidsOfflineDb,
          $PaketLevelTable,
          BarisPaketLevel
        >,
      ),
      BarisPaketLevel,
      PrefetchHooks Function()
    >;
typedef $$AntreanLatihanTableCreateCompanionBuilder =
    AntreanLatihanCompanion Function({
      required String idPercobaanLokal,
      required String idSiswa,
      required String idBab,
      required String idPendamping,
      required double skor,
      required DateTime waktuKerjaAsli,
      Value<StatusAntrean> status,
      Value<String?> kodeTolak,
      Value<int> rowid,
    });
typedef $$AntreanLatihanTableUpdateCompanionBuilder =
    AntreanLatihanCompanion Function({
      Value<String> idPercobaanLokal,
      Value<String> idSiswa,
      Value<String> idBab,
      Value<String> idPendamping,
      Value<double> skor,
      Value<DateTime> waktuKerjaAsli,
      Value<StatusAntrean> status,
      Value<String?> kodeTolak,
      Value<int> rowid,
    });

class $$AntreanLatihanTableFilterComposer
    extends Composer<_$JeniuzKidsOfflineDb, $AntreanLatihanTable> {
  $$AntreanLatihanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idPercobaanLokal => $composableBuilder(
    column: $table.idPercobaanLokal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idBab => $composableBuilder(
    column: $table.idBab,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get skor => $composableBuilder(
    column: $table.skor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktuKerjaAsli => $composableBuilder(
    column: $table.waktuKerjaAsli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<StatusAntrean, StatusAntrean, String>
  get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get kodeTolak => $composableBuilder(
    column: $table.kodeTolak,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AntreanLatihanTableOrderingComposer
    extends Composer<_$JeniuzKidsOfflineDb, $AntreanLatihanTable> {
  $$AntreanLatihanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idPercobaanLokal => $composableBuilder(
    column: $table.idPercobaanLokal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idBab => $composableBuilder(
    column: $table.idBab,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get skor => $composableBuilder(
    column: $table.skor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktuKerjaAsli => $composableBuilder(
    column: $table.waktuKerjaAsli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kodeTolak => $composableBuilder(
    column: $table.kodeTolak,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AntreanLatihanTableAnnotationComposer
    extends Composer<_$JeniuzKidsOfflineDb, $AntreanLatihanTable> {
  $$AntreanLatihanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idPercobaanLokal => $composableBuilder(
    column: $table.idPercobaanLokal,
    builder: (column) => column,
  );

  GeneratedColumn<String> get idSiswa =>
      $composableBuilder(column: $table.idSiswa, builder: (column) => column);

  GeneratedColumn<String> get idBab =>
      $composableBuilder(column: $table.idBab, builder: (column) => column);

  GeneratedColumn<String> get idPendamping => $composableBuilder(
    column: $table.idPendamping,
    builder: (column) => column,
  );

  GeneratedColumn<double> get skor =>
      $composableBuilder(column: $table.skor, builder: (column) => column);

  GeneratedColumn<DateTime> get waktuKerjaAsli => $composableBuilder(
    column: $table.waktuKerjaAsli,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<StatusAntrean, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get kodeTolak =>
      $composableBuilder(column: $table.kodeTolak, builder: (column) => column);
}

class $$AntreanLatihanTableTableManager
    extends
        RootTableManager<
          _$JeniuzKidsOfflineDb,
          $AntreanLatihanTable,
          BarisAntreanLatihan,
          $$AntreanLatihanTableFilterComposer,
          $$AntreanLatihanTableOrderingComposer,
          $$AntreanLatihanTableAnnotationComposer,
          $$AntreanLatihanTableCreateCompanionBuilder,
          $$AntreanLatihanTableUpdateCompanionBuilder,
          (
            BarisAntreanLatihan,
            BaseReferences<
              _$JeniuzKidsOfflineDb,
              $AntreanLatihanTable,
              BarisAntreanLatihan
            >,
          ),
          BarisAntreanLatihan,
          PrefetchHooks Function()
        > {
  $$AntreanLatihanTableTableManager(
    _$JeniuzKidsOfflineDb db,
    $AntreanLatihanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AntreanLatihanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AntreanLatihanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AntreanLatihanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> idPercobaanLokal = const Value.absent(),
                Value<String> idSiswa = const Value.absent(),
                Value<String> idBab = const Value.absent(),
                Value<String> idPendamping = const Value.absent(),
                Value<double> skor = const Value.absent(),
                Value<DateTime> waktuKerjaAsli = const Value.absent(),
                Value<StatusAntrean> status = const Value.absent(),
                Value<String?> kodeTolak = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AntreanLatihanCompanion(
                idPercobaanLokal: idPercobaanLokal,
                idSiswa: idSiswa,
                idBab: idBab,
                idPendamping: idPendamping,
                skor: skor,
                waktuKerjaAsli: waktuKerjaAsli,
                status: status,
                kodeTolak: kodeTolak,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idPercobaanLokal,
                required String idSiswa,
                required String idBab,
                required String idPendamping,
                required double skor,
                required DateTime waktuKerjaAsli,
                Value<StatusAntrean> status = const Value.absent(),
                Value<String?> kodeTolak = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AntreanLatihanCompanion.insert(
                idPercobaanLokal: idPercobaanLokal,
                idSiswa: idSiswa,
                idBab: idBab,
                idPendamping: idPendamping,
                skor: skor,
                waktuKerjaAsli: waktuKerjaAsli,
                status: status,
                kodeTolak: kodeTolak,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AntreanLatihanTable, BarisAntreanLatihan>(table),
                  BaseReferences<
                    _$JeniuzKidsOfflineDb,
                    $AntreanLatihanTable,
                    BarisAntreanLatihan
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AntreanLatihanTableProcessedTableManager =
    ProcessedTableManager<
      _$JeniuzKidsOfflineDb,
      $AntreanLatihanTable,
      BarisAntreanLatihan,
      $$AntreanLatihanTableFilterComposer,
      $$AntreanLatihanTableOrderingComposer,
      $$AntreanLatihanTableAnnotationComposer,
      $$AntreanLatihanTableCreateCompanionBuilder,
      $$AntreanLatihanTableUpdateCompanionBuilder,
      (
        BarisAntreanLatihan,
        BaseReferences<
          _$JeniuzKidsOfflineDb,
          $AntreanLatihanTable,
          BarisAntreanLatihan
        >,
      ),
      BarisAntreanLatihan,
      PrefetchHooks Function()
    >;
typedef $$PinGagalTableCreateCompanionBuilder =
    PinGagalCompanion Function({
      required String idSiswa,
      required DateTime waktu,
      Value<int> rowid,
    });
typedef $$PinGagalTableUpdateCompanionBuilder =
    PinGagalCompanion Function({
      Value<String> idSiswa,
      Value<DateTime> waktu,
      Value<int> rowid,
    });

class $$PinGagalTableFilterComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PinGagalTable> {
  $$PinGagalTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PinGagalTableOrderingComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PinGagalTable> {
  $$PinGagalTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idSiswa => $composableBuilder(
    column: $table.idSiswa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PinGagalTableAnnotationComposer
    extends Composer<_$JeniuzKidsOfflineDb, $PinGagalTable> {
  $$PinGagalTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idSiswa =>
      $composableBuilder(column: $table.idSiswa, builder: (column) => column);

  GeneratedColumn<DateTime> get waktu =>
      $composableBuilder(column: $table.waktu, builder: (column) => column);
}

class $$PinGagalTableTableManager
    extends
        RootTableManager<
          _$JeniuzKidsOfflineDb,
          $PinGagalTable,
          BarisPinGagal,
          $$PinGagalTableFilterComposer,
          $$PinGagalTableOrderingComposer,
          $$PinGagalTableAnnotationComposer,
          $$PinGagalTableCreateCompanionBuilder,
          $$PinGagalTableUpdateCompanionBuilder,
          (
            BarisPinGagal,
            BaseReferences<
              _$JeniuzKidsOfflineDb,
              $PinGagalTable,
              BarisPinGagal
            >,
          ),
          BarisPinGagal,
          PrefetchHooks Function()
        > {
  $$PinGagalTableTableManager(_$JeniuzKidsOfflineDb db, $PinGagalTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PinGagalTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PinGagalTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PinGagalTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> idSiswa = const Value.absent(),
                Value<DateTime> waktu = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PinGagalCompanion(
                idSiswa: idSiswa,
                waktu: waktu,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idSiswa,
                required DateTime waktu,
                Value<int> rowid = const Value.absent(),
              }) => PinGagalCompanion.insert(
                idSiswa: idSiswa,
                waktu: waktu,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PinGagalTable, BarisPinGagal>(table),
                  BaseReferences<
                    _$JeniuzKidsOfflineDb,
                    $PinGagalTable,
                    BarisPinGagal
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PinGagalTableProcessedTableManager =
    ProcessedTableManager<
      _$JeniuzKidsOfflineDb,
      $PinGagalTable,
      BarisPinGagal,
      $$PinGagalTableFilterComposer,
      $$PinGagalTableOrderingComposer,
      $$PinGagalTableAnnotationComposer,
      $$PinGagalTableCreateCompanionBuilder,
      $$PinGagalTableUpdateCompanionBuilder,
      (
        BarisPinGagal,
        BaseReferences<_$JeniuzKidsOfflineDb, $PinGagalTable, BarisPinGagal>,
      ),
      BarisPinGagal,
      PrefetchHooks Function()
    >;

class $JeniuzKidsOfflineDbManager {
  final _$JeniuzKidsOfflineDb _db;
  $JeniuzKidsOfflineDbManager(this._db);
  $$ProfilAnakTableTableManager get profilAnak =>
      $$ProfilAnakTableTableManager(_db, _db.profilAnak);
  $$PaketLevelTableTableManager get paketLevel =>
      $$PaketLevelTableTableManager(_db, _db.paketLevel);
  $$AntreanLatihanTableTableManager get antreanLatihan =>
      $$AntreanLatihanTableTableManager(_db, _db.antreanLatihan);
  $$PinGagalTableTableManager get pinGagal =>
      $$PinGagalTableTableManager(_db, _db.pinGagal);
}
