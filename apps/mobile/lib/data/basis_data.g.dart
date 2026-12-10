// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basis_data.dart';

// ignore_for_file: type=lint
class $ProfilAnakTable extends ProfilAnak
    with TableInfo<$ProfilAnakTable, BarisProfilAnak> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilAnakTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _statusBabMeta = const VerificationMeta(
    'statusBab',
  );
  @override
  late final GeneratedColumn<String> statusBab = GeneratedColumn<String>(
    'status_bab',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    idSiswa,
    namaPanggilan,
    namaRombel,
    levelAktif,
    statusBelajar,
    pinHash,
    pinSalt,
    izinBerbagiTbm,
    statusBab,
    lastSyncedAt,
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
    if (data.containsKey('status_bab')) {
      context.handle(
        _statusBabMeta,
        statusBab.isAcceptableOrUnknown(data['status_bab']!, _statusBabMeta),
      );
    } else if (isInserting) {
      context.missing(_statusBabMeta);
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
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {idSiswa};
  @override
  BarisProfilAnak map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisProfilAnak(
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
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      )!,
      pinSalt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_salt'],
      )!,
      izinBerbagiTbm: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}izin_berbagi_tbm'],
      )!,
      statusBab: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status_bab'],
      )!,
      lastSyncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_synced_at'],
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
}

class BarisProfilAnak extends DataClass implements Insertable<BarisProfilAnak> {
  final String idSiswa;
  final String namaPanggilan;
  final String namaRombel;

  /// Kosong sampai asesmen awal disahkan.
  final Level? levelAktif;
  final StatusBelajar statusBelajar;
  final String pinHash;
  final String pinSalt;
  final bool izinBerbagiTbm;

  /// Salinan status bab dari server, JSON array.
  final String statusBab;
  final DateTime? lastSyncedAt;
  const BarisProfilAnak({
    required this.idSiswa,
    required this.namaPanggilan,
    required this.namaRombel,
    this.levelAktif,
    required this.statusBelajar,
    required this.pinHash,
    required this.pinSalt,
    required this.izinBerbagiTbm,
    required this.statusBab,
    this.lastSyncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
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
    map['pin_hash'] = Variable<String>(pinHash);
    map['pin_salt'] = Variable<String>(pinSalt);
    map['izin_berbagi_tbm'] = Variable<bool>(izinBerbagiTbm);
    map['status_bab'] = Variable<String>(statusBab);
    if (!nullToAbsent || lastSyncedAt != null) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt);
    }
    return map;
  }

  ProfilAnakCompanion toCompanion(bool nullToAbsent) {
    return ProfilAnakCompanion(
      idSiswa: Value(idSiswa),
      namaPanggilan: Value(namaPanggilan),
      namaRombel: Value(namaRombel),
      levelAktif: levelAktif == null && nullToAbsent
          ? const Value.absent()
          : Value(levelAktif),
      statusBelajar: Value(statusBelajar),
      pinHash: Value(pinHash),
      pinSalt: Value(pinSalt),
      izinBerbagiTbm: Value(izinBerbagiTbm),
      statusBab: Value(statusBab),
      lastSyncedAt: lastSyncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSyncedAt),
    );
  }

  factory BarisProfilAnak.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisProfilAnak(
      idSiswa: serializer.fromJson<String>(json['idSiswa']),
      namaPanggilan: serializer.fromJson<String>(json['namaPanggilan']),
      namaRombel: serializer.fromJson<String>(json['namaRombel']),
      levelAktif: serializer.fromJson<Level?>(json['levelAktif']),
      statusBelajar: serializer.fromJson<StatusBelajar>(json['statusBelajar']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      pinSalt: serializer.fromJson<String>(json['pinSalt']),
      izinBerbagiTbm: serializer.fromJson<bool>(json['izinBerbagiTbm']),
      statusBab: serializer.fromJson<String>(json['statusBab']),
      lastSyncedAt: serializer.fromJson<DateTime?>(json['lastSyncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'idSiswa': serializer.toJson<String>(idSiswa),
      'namaPanggilan': serializer.toJson<String>(namaPanggilan),
      'namaRombel': serializer.toJson<String>(namaRombel),
      'levelAktif': serializer.toJson<Level?>(levelAktif),
      'statusBelajar': serializer.toJson<StatusBelajar>(statusBelajar),
      'pinHash': serializer.toJson<String>(pinHash),
      'pinSalt': serializer.toJson<String>(pinSalt),
      'izinBerbagiTbm': serializer.toJson<bool>(izinBerbagiTbm),
      'statusBab': serializer.toJson<String>(statusBab),
      'lastSyncedAt': serializer.toJson<DateTime?>(lastSyncedAt),
    };
  }

  BarisProfilAnak copyWith({
    String? idSiswa,
    String? namaPanggilan,
    String? namaRombel,
    Value<Level?> levelAktif = const Value.absent(),
    StatusBelajar? statusBelajar,
    String? pinHash,
    String? pinSalt,
    bool? izinBerbagiTbm,
    String? statusBab,
    Value<DateTime?> lastSyncedAt = const Value.absent(),
  }) => BarisProfilAnak(
    idSiswa: idSiswa ?? this.idSiswa,
    namaPanggilan: namaPanggilan ?? this.namaPanggilan,
    namaRombel: namaRombel ?? this.namaRombel,
    levelAktif: levelAktif.present ? levelAktif.value : this.levelAktif,
    statusBelajar: statusBelajar ?? this.statusBelajar,
    pinHash: pinHash ?? this.pinHash,
    pinSalt: pinSalt ?? this.pinSalt,
    izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
    statusBab: statusBab ?? this.statusBab,
    lastSyncedAt: lastSyncedAt.present ? lastSyncedAt.value : this.lastSyncedAt,
  );
  BarisProfilAnak copyWithCompanion(ProfilAnakCompanion data) {
    return BarisProfilAnak(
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
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      pinSalt: data.pinSalt.present ? data.pinSalt.value : this.pinSalt,
      izinBerbagiTbm: data.izinBerbagiTbm.present
          ? data.izinBerbagiTbm.value
          : this.izinBerbagiTbm,
      statusBab: data.statusBab.present ? data.statusBab.value : this.statusBab,
      lastSyncedAt: data.lastSyncedAt.present
          ? data.lastSyncedAt.value
          : this.lastSyncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisProfilAnak(')
          ..write('idSiswa: $idSiswa, ')
          ..write('namaPanggilan: $namaPanggilan, ')
          ..write('namaRombel: $namaRombel, ')
          ..write('levelAktif: $levelAktif, ')
          ..write('statusBelajar: $statusBelajar, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('izinBerbagiTbm: $izinBerbagiTbm, ')
          ..write('statusBab: $statusBab, ')
          ..write('lastSyncedAt: $lastSyncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idSiswa,
    namaPanggilan,
    namaRombel,
    levelAktif,
    statusBelajar,
    pinHash,
    pinSalt,
    izinBerbagiTbm,
    statusBab,
    lastSyncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisProfilAnak &&
          other.idSiswa == this.idSiswa &&
          other.namaPanggilan == this.namaPanggilan &&
          other.namaRombel == this.namaRombel &&
          other.levelAktif == this.levelAktif &&
          other.statusBelajar == this.statusBelajar &&
          other.pinHash == this.pinHash &&
          other.pinSalt == this.pinSalt &&
          other.izinBerbagiTbm == this.izinBerbagiTbm &&
          other.statusBab == this.statusBab &&
          other.lastSyncedAt == this.lastSyncedAt);
}

class ProfilAnakCompanion extends UpdateCompanion<BarisProfilAnak> {
  final Value<String> idSiswa;
  final Value<String> namaPanggilan;
  final Value<String> namaRombel;
  final Value<Level?> levelAktif;
  final Value<StatusBelajar> statusBelajar;
  final Value<String> pinHash;
  final Value<String> pinSalt;
  final Value<bool> izinBerbagiTbm;
  final Value<String> statusBab;
  final Value<DateTime?> lastSyncedAt;
  final Value<int> rowid;
  const ProfilAnakCompanion({
    this.idSiswa = const Value.absent(),
    this.namaPanggilan = const Value.absent(),
    this.namaRombel = const Value.absent(),
    this.levelAktif = const Value.absent(),
    this.statusBelajar = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.pinSalt = const Value.absent(),
    this.izinBerbagiTbm = const Value.absent(),
    this.statusBab = const Value.absent(),
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilAnakCompanion.insert({
    required String idSiswa,
    required String namaPanggilan,
    required String namaRombel,
    this.levelAktif = const Value.absent(),
    required StatusBelajar statusBelajar,
    required String pinHash,
    required String pinSalt,
    required bool izinBerbagiTbm,
    required String statusBab,
    this.lastSyncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : idSiswa = Value(idSiswa),
       namaPanggilan = Value(namaPanggilan),
       namaRombel = Value(namaRombel),
       statusBelajar = Value(statusBelajar),
       pinHash = Value(pinHash),
       pinSalt = Value(pinSalt),
       izinBerbagiTbm = Value(izinBerbagiTbm),
       statusBab = Value(statusBab);
  static Insertable<BarisProfilAnak> custom({
    Expression<String>? idSiswa,
    Expression<String>? namaPanggilan,
    Expression<String>? namaRombel,
    Expression<String>? levelAktif,
    Expression<String>? statusBelajar,
    Expression<String>? pinHash,
    Expression<String>? pinSalt,
    Expression<bool>? izinBerbagiTbm,
    Expression<String>? statusBab,
    Expression<DateTime>? lastSyncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idSiswa != null) 'id_siswa': idSiswa,
      if (namaPanggilan != null) 'nama_panggilan': namaPanggilan,
      if (namaRombel != null) 'nama_rombel': namaRombel,
      if (levelAktif != null) 'level_aktif': levelAktif,
      if (statusBelajar != null) 'status_belajar': statusBelajar,
      if (pinHash != null) 'pin_hash': pinHash,
      if (pinSalt != null) 'pin_salt': pinSalt,
      if (izinBerbagiTbm != null) 'izin_berbagi_tbm': izinBerbagiTbm,
      if (statusBab != null) 'status_bab': statusBab,
      if (lastSyncedAt != null) 'last_synced_at': lastSyncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilAnakCompanion copyWith({
    Value<String>? idSiswa,
    Value<String>? namaPanggilan,
    Value<String>? namaRombel,
    Value<Level?>? levelAktif,
    Value<StatusBelajar>? statusBelajar,
    Value<String>? pinHash,
    Value<String>? pinSalt,
    Value<bool>? izinBerbagiTbm,
    Value<String>? statusBab,
    Value<DateTime?>? lastSyncedAt,
    Value<int>? rowid,
  }) {
    return ProfilAnakCompanion(
      idSiswa: idSiswa ?? this.idSiswa,
      namaPanggilan: namaPanggilan ?? this.namaPanggilan,
      namaRombel: namaRombel ?? this.namaRombel,
      levelAktif: levelAktif ?? this.levelAktif,
      statusBelajar: statusBelajar ?? this.statusBelajar,
      pinHash: pinHash ?? this.pinHash,
      pinSalt: pinSalt ?? this.pinSalt,
      izinBerbagiTbm: izinBerbagiTbm ?? this.izinBerbagiTbm,
      statusBab: statusBab ?? this.statusBab,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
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
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (pinSalt.present) {
      map['pin_salt'] = Variable<String>(pinSalt.value);
    }
    if (izinBerbagiTbm.present) {
      map['izin_berbagi_tbm'] = Variable<bool>(izinBerbagiTbm.value);
    }
    if (statusBab.present) {
      map['status_bab'] = Variable<String>(statusBab.value);
    }
    if (lastSyncedAt.present) {
      map['last_synced_at'] = Variable<DateTime>(lastSyncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilAnakCompanion(')
          ..write('idSiswa: $idSiswa, ')
          ..write('namaPanggilan: $namaPanggilan, ')
          ..write('namaRombel: $namaRombel, ')
          ..write('levelAktif: $levelAktif, ')
          ..write('statusBelajar: $statusBelajar, ')
          ..write('pinHash: $pinHash, ')
          ..write('pinSalt: $pinSalt, ')
          ..write('izinBerbagiTbm: $izinBerbagiTbm, ')
          ..write('statusBab: $statusBab, ')
          ..write('lastSyncedAt: $lastSyncedAt, ')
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

  /// Bab, soal, dan ilustrasi level ini, JSON.
  final String isi;

  /// Folder lokal tempat file audio soal diunduh.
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
  @override
  List<GeneratedColumn> get $columns => [
    idPercobaanLokal,
    idSiswa,
    idBab,
    idPendamping,
    skor,
    waktuKerjaAsli,
    status,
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
  const BarisAntreanLatihan({
    required this.idPercobaanLokal,
    required this.idSiswa,
    required this.idBab,
    required this.idPendamping,
    required this.skor,
    required this.waktuKerjaAsli,
    required this.status,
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
  }) => BarisAntreanLatihan(
    idPercobaanLokal: idPercobaanLokal ?? this.idPercobaanLokal,
    idSiswa: idSiswa ?? this.idSiswa,
    idBab: idBab ?? this.idBab,
    idPendamping: idPendamping ?? this.idPendamping,
    skor: skor ?? this.skor,
    waktuKerjaAsli: waktuKerjaAsli ?? this.waktuKerjaAsli,
    status: status ?? this.status,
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
          ..write('status: $status')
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
          other.status == this.status);
}

class AntreanLatihanCompanion extends UpdateCompanion<BarisAntreanLatihan> {
  final Value<String> idPercobaanLokal;
  final Value<String> idSiswa;
  final Value<String> idBab;
  final Value<String> idPendamping;
  final Value<double> skor;
  final Value<DateTime> waktuKerjaAsli;
  final Value<StatusAntrean> status;
  final Value<int> rowid;
  const AntreanLatihanCompanion({
    this.idPercobaanLokal = const Value.absent(),
    this.idSiswa = const Value.absent(),
    this.idBab = const Value.absent(),
    this.idPendamping = const Value.absent(),
    this.skor = const Value.absent(),
    this.waktuKerjaAsli = const Value.absent(),
    this.status = const Value.absent(),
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
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profilAnak,
    paketLevel,
    antreanLatihan,
  ];
}

typedef $$ProfilAnakTableCreateCompanionBuilder =
    ProfilAnakCompanion Function({
      required String idSiswa,
      required String namaPanggilan,
      required String namaRombel,
      Value<Level?> levelAktif,
      required StatusBelajar statusBelajar,
      required String pinHash,
      required String pinSalt,
      required bool izinBerbagiTbm,
      required String statusBab,
      Value<DateTime?> lastSyncedAt,
      Value<int> rowid,
    });
typedef $$ProfilAnakTableUpdateCompanionBuilder =
    ProfilAnakCompanion Function({
      Value<String> idSiswa,
      Value<String> namaPanggilan,
      Value<String> namaRombel,
      Value<Level?> levelAktif,
      Value<StatusBelajar> statusBelajar,
      Value<String> pinHash,
      Value<String> pinSalt,
      Value<bool> izinBerbagiTbm,
      Value<String> statusBab,
      Value<DateTime?> lastSyncedAt,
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

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get izinBerbagiTbm => $composableBuilder(
    column: $table.izinBerbagiTbm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusBab => $composableBuilder(
    column: $table.statusBab,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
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

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinSalt => $composableBuilder(
    column: $table.pinSalt,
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

  ColumnOrderings<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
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

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<String> get pinSalt =>
      $composableBuilder(column: $table.pinSalt, builder: (column) => column);

  GeneratedColumn<bool> get izinBerbagiTbm => $composableBuilder(
    column: $table.izinBerbagiTbm,
    builder: (column) => column,
  );

  GeneratedColumn<String> get statusBab =>
      $composableBuilder(column: $table.statusBab, builder: (column) => column);

  GeneratedColumn<DateTime> get lastSyncedAt => $composableBuilder(
    column: $table.lastSyncedAt,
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
                Value<String> idSiswa = const Value.absent(),
                Value<String> namaPanggilan = const Value.absent(),
                Value<String> namaRombel = const Value.absent(),
                Value<Level?> levelAktif = const Value.absent(),
                Value<StatusBelajar> statusBelajar = const Value.absent(),
                Value<String> pinHash = const Value.absent(),
                Value<String> pinSalt = const Value.absent(),
                Value<bool> izinBerbagiTbm = const Value.absent(),
                Value<String> statusBab = const Value.absent(),
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilAnakCompanion(
                idSiswa: idSiswa,
                namaPanggilan: namaPanggilan,
                namaRombel: namaRombel,
                levelAktif: levelAktif,
                statusBelajar: statusBelajar,
                pinHash: pinHash,
                pinSalt: pinSalt,
                izinBerbagiTbm: izinBerbagiTbm,
                statusBab: statusBab,
                lastSyncedAt: lastSyncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idSiswa,
                required String namaPanggilan,
                required String namaRombel,
                Value<Level?> levelAktif = const Value.absent(),
                required StatusBelajar statusBelajar,
                required String pinHash,
                required String pinSalt,
                required bool izinBerbagiTbm,
                required String statusBab,
                Value<DateTime?> lastSyncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilAnakCompanion.insert(
                idSiswa: idSiswa,
                namaPanggilan: namaPanggilan,
                namaRombel: namaRombel,
                levelAktif: levelAktif,
                statusBelajar: statusBelajar,
                pinHash: pinHash,
                pinSalt: pinSalt,
                izinBerbagiTbm: izinBerbagiTbm,
                statusBab: statusBab,
                lastSyncedAt: lastSyncedAt,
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
                Value<int> rowid = const Value.absent(),
              }) => AntreanLatihanCompanion(
                idPercobaanLokal: idPercobaanLokal,
                idSiswa: idSiswa,
                idBab: idBab,
                idPendamping: idPendamping,
                skor: skor,
                waktuKerjaAsli: waktuKerjaAsli,
                status: status,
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
                Value<int> rowid = const Value.absent(),
              }) => AntreanLatihanCompanion.insert(
                idPercobaanLokal: idPercobaanLokal,
                idSiswa: idSiswa,
                idBab: idBab,
                idPendamping: idPendamping,
                skor: skor,
                waktuKerjaAsli: waktuKerjaAsli,
                status: status,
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

class $JeniuzKidsOfflineDbManager {
  final _$JeniuzKidsOfflineDb _db;
  $JeniuzKidsOfflineDbManager(this._db);
  $$ProfilAnakTableTableManager get profilAnak =>
      $$ProfilAnakTableTableManager(_db, _db.profilAnak);
  $$PaketLevelTableTableManager get paketLevel =>
      $$PaketLevelTableTableManager(_db, _db.paketLevel);
  $$AntreanLatihanTableTableManager get antreanLatihan =>
      $$AntreanLatihanTableTableManager(_db, _db.antreanLatihan);
}
