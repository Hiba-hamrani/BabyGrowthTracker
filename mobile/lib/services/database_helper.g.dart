// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_helper.dart';

// ignore_for_file: type=lint
class $BabiesTable extends Babies with TableInfo<$BabiesTable, Baby> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BabiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _photoUrlMeta = const VerificationMeta(
    'photoUrl',
  );
  @override
  late final GeneratedColumn<String> photoUrl = GeneratedColumn<String>(
    'photo_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    birthDate,
    gender,
    photoUrl,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'babies';
  @override
  VerificationContext validateIntegrity(
    Insertable<Baby> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('photo_url')) {
      context.handle(
        _photoUrlMeta,
        photoUrl.isAcceptableOrUnknown(data['photo_url']!, _photoUrlMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Baby map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Baby(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      photoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_url'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $BabiesTable createAlias(String alias) {
    return $BabiesTable(attachedDatabase, alias);
  }
}

class Baby extends DataClass implements Insertable<Baby> {
  final int id;
  final String name;
  final DateTime birthDate;
  final String? gender;
  final String? photoUrl;
  final bool isSynced;
  const Baby({
    required this.id,
    required this.name,
    required this.birthDate,
    this.gender,
    this.photoUrl,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['birth_date'] = Variable<DateTime>(birthDate);
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || photoUrl != null) {
      map['photo_url'] = Variable<String>(photoUrl);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  BabiesCompanion toCompanion(bool nullToAbsent) {
    return BabiesCompanion(
      id: Value(id),
      name: Value(name),
      birthDate: Value(birthDate),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      photoUrl: photoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(photoUrl),
      isSynced: Value(isSynced),
    );
  }

  factory Baby.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Baby(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
      gender: serializer.fromJson<String?>(json['gender']),
      photoUrl: serializer.fromJson<String?>(json['photoUrl']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'birthDate': serializer.toJson<DateTime>(birthDate),
      'gender': serializer.toJson<String?>(gender),
      'photoUrl': serializer.toJson<String?>(photoUrl),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  Baby copyWith({
    int? id,
    String? name,
    DateTime? birthDate,
    Value<String?> gender = const Value.absent(),
    Value<String?> photoUrl = const Value.absent(),
    bool? isSynced,
  }) => Baby(
    id: id ?? this.id,
    name: name ?? this.name,
    birthDate: birthDate ?? this.birthDate,
    gender: gender.present ? gender.value : this.gender,
    photoUrl: photoUrl.present ? photoUrl.value : this.photoUrl,
    isSynced: isSynced ?? this.isSynced,
  );
  Baby copyWithCompanion(BabiesCompanion data) {
    return Baby(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      gender: data.gender.present ? data.gender.value : this.gender,
      photoUrl: data.photoUrl.present ? data.photoUrl.value : this.photoUrl,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Baby(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, birthDate, gender, photoUrl, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Baby &&
          other.id == this.id &&
          other.name == this.name &&
          other.birthDate == this.birthDate &&
          other.gender == this.gender &&
          other.photoUrl == this.photoUrl &&
          other.isSynced == this.isSynced);
}

class BabiesCompanion extends UpdateCompanion<Baby> {
  final Value<int> id;
  final Value<String> name;
  final Value<DateTime> birthDate;
  final Value<String?> gender;
  final Value<String?> photoUrl;
  final Value<bool> isSynced;
  const BabiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.gender = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  BabiesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required DateTime birthDate,
    this.gender = const Value.absent(),
    this.photoUrl = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : name = Value(name),
       birthDate = Value(birthDate);
  static Insertable<Baby> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<DateTime>? birthDate,
    Expression<String>? gender,
    Expression<String>? photoUrl,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (birthDate != null) 'birth_date': birthDate,
      if (gender != null) 'gender': gender,
      if (photoUrl != null) 'photo_url': photoUrl,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  BabiesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<DateTime>? birthDate,
    Value<String?>? gender,
    Value<String?>? photoUrl,
    Value<bool>? isSynced,
  }) {
    return BabiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      photoUrl: photoUrl ?? this.photoUrl,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (photoUrl.present) {
      map['photo_url'] = Variable<String>(photoUrl.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BabiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('photoUrl: $photoUrl, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $GrowthRecordsTable extends GrowthRecords
    with TableInfo<$GrowthRecordsTable, GrowthRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GrowthRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _dateRecordedMeta = const VerificationMeta(
    'dateRecorded',
  );
  @override
  late final GeneratedColumn<DateTime> dateRecorded = GeneratedColumn<DateTime>(
    'date_recorded',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _heightCmMeta = const VerificationMeta(
    'heightCm',
  );
  @override
  late final GeneratedColumn<double> heightCm = GeneratedColumn<double>(
    'height_cm',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headCircumferenceCmMeta =
      const VerificationMeta('headCircumferenceCm');
  @override
  late final GeneratedColumn<double> headCircumferenceCm =
      GeneratedColumn<double>(
        'head_circumference_cm',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    dateRecorded,
    weightKg,
    heightCm,
    headCircumferenceCm,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'growth_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<GrowthRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('date_recorded')) {
      context.handle(
        _dateRecordedMeta,
        dateRecorded.isAcceptableOrUnknown(
          data['date_recorded']!,
          _dateRecordedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateRecordedMeta);
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('height_cm')) {
      context.handle(
        _heightCmMeta,
        heightCm.isAcceptableOrUnknown(data['height_cm']!, _heightCmMeta),
      );
    }
    if (data.containsKey('head_circumference_cm')) {
      context.handle(
        _headCircumferenceCmMeta,
        headCircumferenceCm.isAcceptableOrUnknown(
          data['head_circumference_cm']!,
          _headCircumferenceCmMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GrowthRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GrowthRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      dateRecorded: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_recorded'],
      )!,
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      heightCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}height_cm'],
      ),
      headCircumferenceCm: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}head_circumference_cm'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $GrowthRecordsTable createAlias(String alias) {
    return $GrowthRecordsTable(attachedDatabase, alias);
  }
}

class GrowthRecord extends DataClass implements Insertable<GrowthRecord> {
  final int id;
  final int babyId;
  final DateTime dateRecorded;
  final double? weightKg;
  final double? heightCm;
  final double? headCircumferenceCm;
  final bool isSynced;
  const GrowthRecord({
    required this.id,
    required this.babyId,
    required this.dateRecorded,
    this.weightKg,
    this.heightCm,
    this.headCircumferenceCm,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['date_recorded'] = Variable<DateTime>(dateRecorded);
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || heightCm != null) {
      map['height_cm'] = Variable<double>(heightCm);
    }
    if (!nullToAbsent || headCircumferenceCm != null) {
      map['head_circumference_cm'] = Variable<double>(headCircumferenceCm);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  GrowthRecordsCompanion toCompanion(bool nullToAbsent) {
    return GrowthRecordsCompanion(
      id: Value(id),
      babyId: Value(babyId),
      dateRecorded: Value(dateRecorded),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      heightCm: heightCm == null && nullToAbsent
          ? const Value.absent()
          : Value(heightCm),
      headCircumferenceCm: headCircumferenceCm == null && nullToAbsent
          ? const Value.absent()
          : Value(headCircumferenceCm),
      isSynced: Value(isSynced),
    );
  }

  factory GrowthRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GrowthRecord(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      dateRecorded: serializer.fromJson<DateTime>(json['dateRecorded']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      heightCm: serializer.fromJson<double?>(json['heightCm']),
      headCircumferenceCm: serializer.fromJson<double?>(
        json['headCircumferenceCm'],
      ),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'dateRecorded': serializer.toJson<DateTime>(dateRecorded),
      'weightKg': serializer.toJson<double?>(weightKg),
      'heightCm': serializer.toJson<double?>(heightCm),
      'headCircumferenceCm': serializer.toJson<double?>(headCircumferenceCm),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  GrowthRecord copyWith({
    int? id,
    int? babyId,
    DateTime? dateRecorded,
    Value<double?> weightKg = const Value.absent(),
    Value<double?> heightCm = const Value.absent(),
    Value<double?> headCircumferenceCm = const Value.absent(),
    bool? isSynced,
  }) => GrowthRecord(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    dateRecorded: dateRecorded ?? this.dateRecorded,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    heightCm: heightCm.present ? heightCm.value : this.heightCm,
    headCircumferenceCm: headCircumferenceCm.present
        ? headCircumferenceCm.value
        : this.headCircumferenceCm,
    isSynced: isSynced ?? this.isSynced,
  );
  GrowthRecord copyWithCompanion(GrowthRecordsCompanion data) {
    return GrowthRecord(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      dateRecorded: data.dateRecorded.present
          ? data.dateRecorded.value
          : this.dateRecorded,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      heightCm: data.heightCm.present ? data.heightCm.value : this.heightCm,
      headCircumferenceCm: data.headCircumferenceCm.present
          ? data.headCircumferenceCm.value
          : this.headCircumferenceCm,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GrowthRecord(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('dateRecorded: $dateRecorded, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('headCircumferenceCm: $headCircumferenceCm, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    babyId,
    dateRecorded,
    weightKg,
    heightCm,
    headCircumferenceCm,
    isSynced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GrowthRecord &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.dateRecorded == this.dateRecorded &&
          other.weightKg == this.weightKg &&
          other.heightCm == this.heightCm &&
          other.headCircumferenceCm == this.headCircumferenceCm &&
          other.isSynced == this.isSynced);
}

class GrowthRecordsCompanion extends UpdateCompanion<GrowthRecord> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<DateTime> dateRecorded;
  final Value<double?> weightKg;
  final Value<double?> heightCm;
  final Value<double?> headCircumferenceCm;
  final Value<bool> isSynced;
  const GrowthRecordsCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.dateRecorded = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.headCircumferenceCm = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  GrowthRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required DateTime dateRecorded,
    this.weightKg = const Value.absent(),
    this.heightCm = const Value.absent(),
    this.headCircumferenceCm = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       dateRecorded = Value(dateRecorded);
  static Insertable<GrowthRecord> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<DateTime>? dateRecorded,
    Expression<double>? weightKg,
    Expression<double>? heightCm,
    Expression<double>? headCircumferenceCm,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (dateRecorded != null) 'date_recorded': dateRecorded,
      if (weightKg != null) 'weight_kg': weightKg,
      if (heightCm != null) 'height_cm': heightCm,
      if (headCircumferenceCm != null)
        'head_circumference_cm': headCircumferenceCm,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  GrowthRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<DateTime>? dateRecorded,
    Value<double?>? weightKg,
    Value<double?>? heightCm,
    Value<double?>? headCircumferenceCm,
    Value<bool>? isSynced,
  }) {
    return GrowthRecordsCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      dateRecorded: dateRecorded ?? this.dateRecorded,
      weightKg: weightKg ?? this.weightKg,
      heightCm: heightCm ?? this.heightCm,
      headCircumferenceCm: headCircumferenceCm ?? this.headCircumferenceCm,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (dateRecorded.present) {
      map['date_recorded'] = Variable<DateTime>(dateRecorded.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (heightCm.present) {
      map['height_cm'] = Variable<double>(heightCm.value);
    }
    if (headCircumferenceCm.present) {
      map['head_circumference_cm'] = Variable<double>(
        headCircumferenceCm.value,
      );
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GrowthRecordsCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('dateRecorded: $dateRecorded, ')
          ..write('weightKg: $weightKg, ')
          ..write('heightCm: $heightCm, ')
          ..write('headCircumferenceCm: $headCircumferenceCm, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $VaccinesTable extends Vaccines with TableInfo<$VaccinesTable, Vaccine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaccinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _monthDueMeta = const VerificationMeta(
    'monthDue',
  );
  @override
  late final GeneratedColumn<int> monthDue = GeneratedColumn<int>(
    'month_due',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, monthDue, description];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vaccines';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vaccine> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('month_due')) {
      context.handle(
        _monthDueMeta,
        monthDue.isAcceptableOrUnknown(data['month_due']!, _monthDueMeta),
      );
    } else if (isInserting) {
      context.missing(_monthDueMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vaccine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vaccine(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      monthDue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_due'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
    );
  }

  @override
  $VaccinesTable createAlias(String alias) {
    return $VaccinesTable(attachedDatabase, alias);
  }
}

class Vaccine extends DataClass implements Insertable<Vaccine> {
  final int id;
  final String name;
  final int monthDue;
  final String? description;
  const Vaccine({
    required this.id,
    required this.name,
    required this.monthDue,
    this.description,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['month_due'] = Variable<int>(monthDue);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    return map;
  }

  VaccinesCompanion toCompanion(bool nullToAbsent) {
    return VaccinesCompanion(
      id: Value(id),
      name: Value(name),
      monthDue: Value(monthDue),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
    );
  }

  factory Vaccine.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vaccine(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      monthDue: serializer.fromJson<int>(json['monthDue']),
      description: serializer.fromJson<String?>(json['description']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'monthDue': serializer.toJson<int>(monthDue),
      'description': serializer.toJson<String?>(description),
    };
  }

  Vaccine copyWith({
    int? id,
    String? name,
    int? monthDue,
    Value<String?> description = const Value.absent(),
  }) => Vaccine(
    id: id ?? this.id,
    name: name ?? this.name,
    monthDue: monthDue ?? this.monthDue,
    description: description.present ? description.value : this.description,
  );
  Vaccine copyWithCompanion(VaccinesCompanion data) {
    return Vaccine(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      monthDue: data.monthDue.present ? data.monthDue.value : this.monthDue,
      description: data.description.present
          ? data.description.value
          : this.description,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vaccine(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthDue: $monthDue, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, monthDue, description);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vaccine &&
          other.id == this.id &&
          other.name == this.name &&
          other.monthDue == this.monthDue &&
          other.description == this.description);
}

class VaccinesCompanion extends UpdateCompanion<Vaccine> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> monthDue;
  final Value<String?> description;
  const VaccinesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.monthDue = const Value.absent(),
    this.description = const Value.absent(),
  });
  VaccinesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int monthDue,
    this.description = const Value.absent(),
  }) : name = Value(name),
       monthDue = Value(monthDue);
  static Insertable<Vaccine> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? monthDue,
    Expression<String>? description,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (monthDue != null) 'month_due': monthDue,
      if (description != null) 'description': description,
    });
  }

  VaccinesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? monthDue,
    Value<String?>? description,
  }) {
    return VaccinesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      monthDue: monthDue ?? this.monthDue,
      description: description ?? this.description,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (monthDue.present) {
      map['month_due'] = Variable<int>(monthDue.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaccinesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('monthDue: $monthDue, ')
          ..write('description: $description')
          ..write(')'))
        .toString();
  }
}

class $VaccinationsTable extends Vaccinations
    with TableInfo<$VaccinationsTable, Vaccination> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $VaccinationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _vaccineIdMeta = const VerificationMeta(
    'vaccineId',
  );
  @override
  late final GeneratedColumn<int> vaccineId = GeneratedColumn<int>(
    'vaccine_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES vaccines (id)',
    ),
  );
  static const VerificationMeta _dateAdministeredMeta = const VerificationMeta(
    'dateAdministered',
  );
  @override
  late final GeneratedColumn<DateTime> dateAdministered =
      GeneratedColumn<DateTime>(
        'date_administered',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    vaccineId,
    dateAdministered,
    notes,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'vaccinations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Vaccination> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('vaccine_id')) {
      context.handle(
        _vaccineIdMeta,
        vaccineId.isAcceptableOrUnknown(data['vaccine_id']!, _vaccineIdMeta),
      );
    } else if (isInserting) {
      context.missing(_vaccineIdMeta);
    }
    if (data.containsKey('date_administered')) {
      context.handle(
        _dateAdministeredMeta,
        dateAdministered.isAcceptableOrUnknown(
          data['date_administered']!,
          _dateAdministeredMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dateAdministeredMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Vaccination map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Vaccination(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      vaccineId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vaccine_id'],
      )!,
      dateAdministered: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_administered'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $VaccinationsTable createAlias(String alias) {
    return $VaccinationsTable(attachedDatabase, alias);
  }
}

class Vaccination extends DataClass implements Insertable<Vaccination> {
  final int id;
  final int babyId;
  final int vaccineId;
  final DateTime dateAdministered;
  final String? notes;
  final bool isSynced;
  const Vaccination({
    required this.id,
    required this.babyId,
    required this.vaccineId,
    required this.dateAdministered,
    this.notes,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['vaccine_id'] = Variable<int>(vaccineId);
    map['date_administered'] = Variable<DateTime>(dateAdministered);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  VaccinationsCompanion toCompanion(bool nullToAbsent) {
    return VaccinationsCompanion(
      id: Value(id),
      babyId: Value(babyId),
      vaccineId: Value(vaccineId),
      dateAdministered: Value(dateAdministered),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSynced: Value(isSynced),
    );
  }

  factory Vaccination.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Vaccination(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      vaccineId: serializer.fromJson<int>(json['vaccineId']),
      dateAdministered: serializer.fromJson<DateTime>(json['dateAdministered']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'vaccineId': serializer.toJson<int>(vaccineId),
      'dateAdministered': serializer.toJson<DateTime>(dateAdministered),
      'notes': serializer.toJson<String?>(notes),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  Vaccination copyWith({
    int? id,
    int? babyId,
    int? vaccineId,
    DateTime? dateAdministered,
    Value<String?> notes = const Value.absent(),
    bool? isSynced,
  }) => Vaccination(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    vaccineId: vaccineId ?? this.vaccineId,
    dateAdministered: dateAdministered ?? this.dateAdministered,
    notes: notes.present ? notes.value : this.notes,
    isSynced: isSynced ?? this.isSynced,
  );
  Vaccination copyWithCompanion(VaccinationsCompanion data) {
    return Vaccination(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      vaccineId: data.vaccineId.present ? data.vaccineId.value : this.vaccineId,
      dateAdministered: data.dateAdministered.present
          ? data.dateAdministered.value
          : this.dateAdministered,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Vaccination(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('vaccineId: $vaccineId, ')
          ..write('dateAdministered: $dateAdministered, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, babyId, vaccineId, dateAdministered, notes, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Vaccination &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.vaccineId == this.vaccineId &&
          other.dateAdministered == this.dateAdministered &&
          other.notes == this.notes &&
          other.isSynced == this.isSynced);
}

class VaccinationsCompanion extends UpdateCompanion<Vaccination> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<int> vaccineId;
  final Value<DateTime> dateAdministered;
  final Value<String?> notes;
  final Value<bool> isSynced;
  const VaccinationsCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.vaccineId = const Value.absent(),
    this.dateAdministered = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  VaccinationsCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required int vaccineId,
    required DateTime dateAdministered,
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       vaccineId = Value(vaccineId),
       dateAdministered = Value(dateAdministered);
  static Insertable<Vaccination> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<int>? vaccineId,
    Expression<DateTime>? dateAdministered,
    Expression<String>? notes,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (vaccineId != null) 'vaccine_id': vaccineId,
      if (dateAdministered != null) 'date_administered': dateAdministered,
      if (notes != null) 'notes': notes,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  VaccinationsCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<int>? vaccineId,
    Value<DateTime>? dateAdministered,
    Value<String?>? notes,
    Value<bool>? isSynced,
  }) {
    return VaccinationsCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      vaccineId: vaccineId ?? this.vaccineId,
      dateAdministered: dateAdministered ?? this.dateAdministered,
      notes: notes ?? this.notes,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (vaccineId.present) {
      map['vaccine_id'] = Variable<int>(vaccineId.value);
    }
    if (dateAdministered.present) {
      map['date_administered'] = Variable<DateTime>(dateAdministered.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('VaccinationsCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('vaccineId: $vaccineId, ')
          ..write('dateAdministered: $dateAdministered, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $AppointmentsTable extends Appointments
    with TableInfo<$AppointmentsTable, Appointment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppointmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _appointmentDateMeta = const VerificationMeta(
    'appointmentDate',
  );
  @override
  late final GeneratedColumn<DateTime> appointmentDate =
      GeneratedColumn<DateTime>(
        'appointment_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _doctorNameMeta = const VerificationMeta(
    'doctorName',
  );
  @override
  late final GeneratedColumn<String> doctorName = GeneratedColumn<String>(
    'doctor_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    appointmentDate,
    doctorName,
    reason,
    notes,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'appointments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Appointment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('appointment_date')) {
      context.handle(
        _appointmentDateMeta,
        appointmentDate.isAcceptableOrUnknown(
          data['appointment_date']!,
          _appointmentDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_appointmentDateMeta);
    }
    if (data.containsKey('doctor_name')) {
      context.handle(
        _doctorNameMeta,
        doctorName.isAcceptableOrUnknown(data['doctor_name']!, _doctorNameMeta),
      );
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Appointment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Appointment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      appointmentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}appointment_date'],
      )!,
      doctorName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}doctor_name'],
      ),
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $AppointmentsTable createAlias(String alias) {
    return $AppointmentsTable(attachedDatabase, alias);
  }
}

class Appointment extends DataClass implements Insertable<Appointment> {
  final int id;
  final int babyId;
  final DateTime appointmentDate;
  final String? doctorName;
  final String? reason;
  final String? notes;
  final bool isSynced;
  const Appointment({
    required this.id,
    required this.babyId,
    required this.appointmentDate,
    this.doctorName,
    this.reason,
    this.notes,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['appointment_date'] = Variable<DateTime>(appointmentDate);
    if (!nullToAbsent || doctorName != null) {
      map['doctor_name'] = Variable<String>(doctorName);
    }
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  AppointmentsCompanion toCompanion(bool nullToAbsent) {
    return AppointmentsCompanion(
      id: Value(id),
      babyId: Value(babyId),
      appointmentDate: Value(appointmentDate),
      doctorName: doctorName == null && nullToAbsent
          ? const Value.absent()
          : Value(doctorName),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSynced: Value(isSynced),
    );
  }

  factory Appointment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Appointment(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      appointmentDate: serializer.fromJson<DateTime>(json['appointmentDate']),
      doctorName: serializer.fromJson<String?>(json['doctorName']),
      reason: serializer.fromJson<String?>(json['reason']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'appointmentDate': serializer.toJson<DateTime>(appointmentDate),
      'doctorName': serializer.toJson<String?>(doctorName),
      'reason': serializer.toJson<String?>(reason),
      'notes': serializer.toJson<String?>(notes),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  Appointment copyWith({
    int? id,
    int? babyId,
    DateTime? appointmentDate,
    Value<String?> doctorName = const Value.absent(),
    Value<String?> reason = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isSynced,
  }) => Appointment(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    appointmentDate: appointmentDate ?? this.appointmentDate,
    doctorName: doctorName.present ? doctorName.value : this.doctorName,
    reason: reason.present ? reason.value : this.reason,
    notes: notes.present ? notes.value : this.notes,
    isSynced: isSynced ?? this.isSynced,
  );
  Appointment copyWithCompanion(AppointmentsCompanion data) {
    return Appointment(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      appointmentDate: data.appointmentDate.present
          ? data.appointmentDate.value
          : this.appointmentDate,
      doctorName: data.doctorName.present
          ? data.doctorName.value
          : this.doctorName,
      reason: data.reason.present ? data.reason.value : this.reason,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Appointment(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('appointmentDate: $appointmentDate, ')
          ..write('doctorName: $doctorName, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    babyId,
    appointmentDate,
    doctorName,
    reason,
    notes,
    isSynced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Appointment &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.appointmentDate == this.appointmentDate &&
          other.doctorName == this.doctorName &&
          other.reason == this.reason &&
          other.notes == this.notes &&
          other.isSynced == this.isSynced);
}

class AppointmentsCompanion extends UpdateCompanion<Appointment> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<DateTime> appointmentDate;
  final Value<String?> doctorName;
  final Value<String?> reason;
  final Value<String?> notes;
  final Value<bool> isSynced;
  const AppointmentsCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.appointmentDate = const Value.absent(),
    this.doctorName = const Value.absent(),
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  AppointmentsCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required DateTime appointmentDate,
    this.doctorName = const Value.absent(),
    this.reason = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       appointmentDate = Value(appointmentDate);
  static Insertable<Appointment> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<DateTime>? appointmentDate,
    Expression<String>? doctorName,
    Expression<String>? reason,
    Expression<String>? notes,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (appointmentDate != null) 'appointment_date': appointmentDate,
      if (doctorName != null) 'doctor_name': doctorName,
      if (reason != null) 'reason': reason,
      if (notes != null) 'notes': notes,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  AppointmentsCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<DateTime>? appointmentDate,
    Value<String?>? doctorName,
    Value<String?>? reason,
    Value<String?>? notes,
    Value<bool>? isSynced,
  }) {
    return AppointmentsCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      appointmentDate: appointmentDate ?? this.appointmentDate,
      doctorName: doctorName ?? this.doctorName,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (appointmentDate.present) {
      map['appointment_date'] = Variable<DateTime>(appointmentDate.value);
    }
    if (doctorName.present) {
      map['doctor_name'] = Variable<String>(doctorName.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppointmentsCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('appointmentDate: $appointmentDate, ')
          ..write('doctorName: $doctorName, ')
          ..write('reason: $reason, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $MilestonesTable extends Milestones
    with TableInfo<$MilestonesTable, Milestone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MilestonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _monthExpectedMeta = const VerificationMeta(
    'monthExpected',
  );
  @override
  late final GeneratedColumn<int> monthExpected = GeneratedColumn<int>(
    'month_expected',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, monthExpected, title, category];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'milestones';
  @override
  VerificationContext validateIntegrity(
    Insertable<Milestone> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('month_expected')) {
      context.handle(
        _monthExpectedMeta,
        monthExpected.isAcceptableOrUnknown(
          data['month_expected']!,
          _monthExpectedMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_monthExpectedMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Milestone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Milestone(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthExpected: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_expected'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      ),
    );
  }

  @override
  $MilestonesTable createAlias(String alias) {
    return $MilestonesTable(attachedDatabase, alias);
  }
}

class Milestone extends DataClass implements Insertable<Milestone> {
  final int id;
  final int monthExpected;
  final String title;
  final String? category;
  const Milestone({
    required this.id,
    required this.monthExpected,
    required this.title,
    this.category,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['month_expected'] = Variable<int>(monthExpected);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || category != null) {
      map['category'] = Variable<String>(category);
    }
    return map;
  }

  MilestonesCompanion toCompanion(bool nullToAbsent) {
    return MilestonesCompanion(
      id: Value(id),
      monthExpected: Value(monthExpected),
      title: Value(title),
      category: category == null && nullToAbsent
          ? const Value.absent()
          : Value(category),
    );
  }

  factory Milestone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Milestone(
      id: serializer.fromJson<int>(json['id']),
      monthExpected: serializer.fromJson<int>(json['monthExpected']),
      title: serializer.fromJson<String>(json['title']),
      category: serializer.fromJson<String?>(json['category']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthExpected': serializer.toJson<int>(monthExpected),
      'title': serializer.toJson<String>(title),
      'category': serializer.toJson<String?>(category),
    };
  }

  Milestone copyWith({
    int? id,
    int? monthExpected,
    String? title,
    Value<String?> category = const Value.absent(),
  }) => Milestone(
    id: id ?? this.id,
    monthExpected: monthExpected ?? this.monthExpected,
    title: title ?? this.title,
    category: category.present ? category.value : this.category,
  );
  Milestone copyWithCompanion(MilestonesCompanion data) {
    return Milestone(
      id: data.id.present ? data.id.value : this.id,
      monthExpected: data.monthExpected.present
          ? data.monthExpected.value
          : this.monthExpected,
      title: data.title.present ? data.title.value : this.title,
      category: data.category.present ? data.category.value : this.category,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Milestone(')
          ..write('id: $id, ')
          ..write('monthExpected: $monthExpected, ')
          ..write('title: $title, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, monthExpected, title, category);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Milestone &&
          other.id == this.id &&
          other.monthExpected == this.monthExpected &&
          other.title == this.title &&
          other.category == this.category);
}

class MilestonesCompanion extends UpdateCompanion<Milestone> {
  final Value<int> id;
  final Value<int> monthExpected;
  final Value<String> title;
  final Value<String?> category;
  const MilestonesCompanion({
    this.id = const Value.absent(),
    this.monthExpected = const Value.absent(),
    this.title = const Value.absent(),
    this.category = const Value.absent(),
  });
  MilestonesCompanion.insert({
    this.id = const Value.absent(),
    required int monthExpected,
    required String title,
    this.category = const Value.absent(),
  }) : monthExpected = Value(monthExpected),
       title = Value(title);
  static Insertable<Milestone> custom({
    Expression<int>? id,
    Expression<int>? monthExpected,
    Expression<String>? title,
    Expression<String>? category,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthExpected != null) 'month_expected': monthExpected,
      if (title != null) 'title': title,
      if (category != null) 'category': category,
    });
  }

  MilestonesCompanion copyWith({
    Value<int>? id,
    Value<int>? monthExpected,
    Value<String>? title,
    Value<String?>? category,
  }) {
    return MilestonesCompanion(
      id: id ?? this.id,
      monthExpected: monthExpected ?? this.monthExpected,
      title: title ?? this.title,
      category: category ?? this.category,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthExpected.present) {
      map['month_expected'] = Variable<int>(monthExpected.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MilestonesCompanion(')
          ..write('id: $id, ')
          ..write('monthExpected: $monthExpected, ')
          ..write('title: $title, ')
          ..write('category: $category')
          ..write(')'))
        .toString();
  }
}

class $BabyMilestonesTable extends BabyMilestones
    with TableInfo<$BabyMilestonesTable, BabyMilestone> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BabyMilestonesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _milestoneIdMeta = const VerificationMeta(
    'milestoneId',
  );
  @override
  late final GeneratedColumn<int> milestoneId = GeneratedColumn<int>(
    'milestone_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES milestones (id)',
    ),
  );
  static const VerificationMeta _isAchievedMeta = const VerificationMeta(
    'isAchieved',
  );
  @override
  late final GeneratedColumn<bool> isAchieved = GeneratedColumn<bool>(
    'is_achieved',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_achieved" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _dateAchievedMeta = const VerificationMeta(
    'dateAchieved',
  );
  @override
  late final GeneratedColumn<DateTime> dateAchieved = GeneratedColumn<DateTime>(
    'date_achieved',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    milestoneId,
    isAchieved,
    dateAchieved,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'baby_milestones';
  @override
  VerificationContext validateIntegrity(
    Insertable<BabyMilestone> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('milestone_id')) {
      context.handle(
        _milestoneIdMeta,
        milestoneId.isAcceptableOrUnknown(
          data['milestone_id']!,
          _milestoneIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_milestoneIdMeta);
    }
    if (data.containsKey('is_achieved')) {
      context.handle(
        _isAchievedMeta,
        isAchieved.isAcceptableOrUnknown(data['is_achieved']!, _isAchievedMeta),
      );
    }
    if (data.containsKey('date_achieved')) {
      context.handle(
        _dateAchievedMeta,
        dateAchieved.isAcceptableOrUnknown(
          data['date_achieved']!,
          _dateAchievedMeta,
        ),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BabyMilestone map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BabyMilestone(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      milestoneId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}milestone_id'],
      )!,
      isAchieved: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_achieved'],
      )!,
      dateAchieved: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_achieved'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $BabyMilestonesTable createAlias(String alias) {
    return $BabyMilestonesTable(attachedDatabase, alias);
  }
}

class BabyMilestone extends DataClass implements Insertable<BabyMilestone> {
  final int id;
  final int babyId;
  final int milestoneId;
  final bool isAchieved;
  final DateTime? dateAchieved;
  final bool isSynced;
  const BabyMilestone({
    required this.id,
    required this.babyId,
    required this.milestoneId,
    required this.isAchieved,
    this.dateAchieved,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['milestone_id'] = Variable<int>(milestoneId);
    map['is_achieved'] = Variable<bool>(isAchieved);
    if (!nullToAbsent || dateAchieved != null) {
      map['date_achieved'] = Variable<DateTime>(dateAchieved);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  BabyMilestonesCompanion toCompanion(bool nullToAbsent) {
    return BabyMilestonesCompanion(
      id: Value(id),
      babyId: Value(babyId),
      milestoneId: Value(milestoneId),
      isAchieved: Value(isAchieved),
      dateAchieved: dateAchieved == null && nullToAbsent
          ? const Value.absent()
          : Value(dateAchieved),
      isSynced: Value(isSynced),
    );
  }

  factory BabyMilestone.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BabyMilestone(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      milestoneId: serializer.fromJson<int>(json['milestoneId']),
      isAchieved: serializer.fromJson<bool>(json['isAchieved']),
      dateAchieved: serializer.fromJson<DateTime?>(json['dateAchieved']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'milestoneId': serializer.toJson<int>(milestoneId),
      'isAchieved': serializer.toJson<bool>(isAchieved),
      'dateAchieved': serializer.toJson<DateTime?>(dateAchieved),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  BabyMilestone copyWith({
    int? id,
    int? babyId,
    int? milestoneId,
    bool? isAchieved,
    Value<DateTime?> dateAchieved = const Value.absent(),
    bool? isSynced,
  }) => BabyMilestone(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    milestoneId: milestoneId ?? this.milestoneId,
    isAchieved: isAchieved ?? this.isAchieved,
    dateAchieved: dateAchieved.present ? dateAchieved.value : this.dateAchieved,
    isSynced: isSynced ?? this.isSynced,
  );
  BabyMilestone copyWithCompanion(BabyMilestonesCompanion data) {
    return BabyMilestone(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      milestoneId: data.milestoneId.present
          ? data.milestoneId.value
          : this.milestoneId,
      isAchieved: data.isAchieved.present
          ? data.isAchieved.value
          : this.isAchieved,
      dateAchieved: data.dateAchieved.present
          ? data.dateAchieved.value
          : this.dateAchieved,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BabyMilestone(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('milestoneId: $milestoneId, ')
          ..write('isAchieved: $isAchieved, ')
          ..write('dateAchieved: $dateAchieved, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, babyId, milestoneId, isAchieved, dateAchieved, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BabyMilestone &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.milestoneId == this.milestoneId &&
          other.isAchieved == this.isAchieved &&
          other.dateAchieved == this.dateAchieved &&
          other.isSynced == this.isSynced);
}

class BabyMilestonesCompanion extends UpdateCompanion<BabyMilestone> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<int> milestoneId;
  final Value<bool> isAchieved;
  final Value<DateTime?> dateAchieved;
  final Value<bool> isSynced;
  const BabyMilestonesCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.milestoneId = const Value.absent(),
    this.isAchieved = const Value.absent(),
    this.dateAchieved = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  BabyMilestonesCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required int milestoneId,
    this.isAchieved = const Value.absent(),
    this.dateAchieved = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       milestoneId = Value(milestoneId);
  static Insertable<BabyMilestone> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<int>? milestoneId,
    Expression<bool>? isAchieved,
    Expression<DateTime>? dateAchieved,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (milestoneId != null) 'milestone_id': milestoneId,
      if (isAchieved != null) 'is_achieved': isAchieved,
      if (dateAchieved != null) 'date_achieved': dateAchieved,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  BabyMilestonesCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<int>? milestoneId,
    Value<bool>? isAchieved,
    Value<DateTime?>? dateAchieved,
    Value<bool>? isSynced,
  }) {
    return BabyMilestonesCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      milestoneId: milestoneId ?? this.milestoneId,
      isAchieved: isAchieved ?? this.isAchieved,
      dateAchieved: dateAchieved ?? this.dateAchieved,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (milestoneId.present) {
      map['milestone_id'] = Variable<int>(milestoneId.value);
    }
    if (isAchieved.present) {
      map['is_achieved'] = Variable<bool>(isAchieved.value);
    }
    if (dateAchieved.present) {
      map['date_achieved'] = Variable<DateTime>(dateAchieved.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BabyMilestonesCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('milestoneId: $milestoneId, ')
          ..write('isAchieved: $isAchieved, ')
          ..write('dateAchieved: $dateAchieved, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $MonthlyInfosTable extends MonthlyInfos
    with TableInfo<$MonthlyInfosTable, MonthlyInfo> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MonthlyInfosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _monthAgeMeta = const VerificationMeta(
    'monthAge',
  );
  @override
  late final GeneratedColumn<int> monthAge = GeneratedColumn<int>(
    'month_age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _foodAdviceMeta = const VerificationMeta(
    'foodAdvice',
  );
  @override
  late final GeneratedColumn<String> foodAdvice = GeneratedColumn<String>(
    'food_advice',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, monthAge, description, foodAdvice];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'monthly_infos';
  @override
  VerificationContext validateIntegrity(
    Insertable<MonthlyInfo> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('month_age')) {
      context.handle(
        _monthAgeMeta,
        monthAge.isAcceptableOrUnknown(data['month_age']!, _monthAgeMeta),
      );
    } else if (isInserting) {
      context.missing(_monthAgeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('food_advice')) {
      context.handle(
        _foodAdviceMeta,
        foodAdvice.isAcceptableOrUnknown(data['food_advice']!, _foodAdviceMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MonthlyInfo map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MonthlyInfo(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      monthAge: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}month_age'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      foodAdvice: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_advice'],
      ),
    );
  }

  @override
  $MonthlyInfosTable createAlias(String alias) {
    return $MonthlyInfosTable(attachedDatabase, alias);
  }
}

class MonthlyInfo extends DataClass implements Insertable<MonthlyInfo> {
  final int id;
  final int monthAge;
  final String description;
  final String? foodAdvice;
  const MonthlyInfo({
    required this.id,
    required this.monthAge,
    required this.description,
    this.foodAdvice,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['month_age'] = Variable<int>(monthAge);
    map['description'] = Variable<String>(description);
    if (!nullToAbsent || foodAdvice != null) {
      map['food_advice'] = Variable<String>(foodAdvice);
    }
    return map;
  }

  MonthlyInfosCompanion toCompanion(bool nullToAbsent) {
    return MonthlyInfosCompanion(
      id: Value(id),
      monthAge: Value(monthAge),
      description: Value(description),
      foodAdvice: foodAdvice == null && nullToAbsent
          ? const Value.absent()
          : Value(foodAdvice),
    );
  }

  factory MonthlyInfo.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MonthlyInfo(
      id: serializer.fromJson<int>(json['id']),
      monthAge: serializer.fromJson<int>(json['monthAge']),
      description: serializer.fromJson<String>(json['description']),
      foodAdvice: serializer.fromJson<String?>(json['foodAdvice']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'monthAge': serializer.toJson<int>(monthAge),
      'description': serializer.toJson<String>(description),
      'foodAdvice': serializer.toJson<String?>(foodAdvice),
    };
  }

  MonthlyInfo copyWith({
    int? id,
    int? monthAge,
    String? description,
    Value<String?> foodAdvice = const Value.absent(),
  }) => MonthlyInfo(
    id: id ?? this.id,
    monthAge: monthAge ?? this.monthAge,
    description: description ?? this.description,
    foodAdvice: foodAdvice.present ? foodAdvice.value : this.foodAdvice,
  );
  MonthlyInfo copyWithCompanion(MonthlyInfosCompanion data) {
    return MonthlyInfo(
      id: data.id.present ? data.id.value : this.id,
      monthAge: data.monthAge.present ? data.monthAge.value : this.monthAge,
      description: data.description.present
          ? data.description.value
          : this.description,
      foodAdvice: data.foodAdvice.present
          ? data.foodAdvice.value
          : this.foodAdvice,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyInfo(')
          ..write('id: $id, ')
          ..write('monthAge: $monthAge, ')
          ..write('description: $description, ')
          ..write('foodAdvice: $foodAdvice')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, monthAge, description, foodAdvice);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MonthlyInfo &&
          other.id == this.id &&
          other.monthAge == this.monthAge &&
          other.description == this.description &&
          other.foodAdvice == this.foodAdvice);
}

class MonthlyInfosCompanion extends UpdateCompanion<MonthlyInfo> {
  final Value<int> id;
  final Value<int> monthAge;
  final Value<String> description;
  final Value<String?> foodAdvice;
  const MonthlyInfosCompanion({
    this.id = const Value.absent(),
    this.monthAge = const Value.absent(),
    this.description = const Value.absent(),
    this.foodAdvice = const Value.absent(),
  });
  MonthlyInfosCompanion.insert({
    this.id = const Value.absent(),
    required int monthAge,
    required String description,
    this.foodAdvice = const Value.absent(),
  }) : monthAge = Value(monthAge),
       description = Value(description);
  static Insertable<MonthlyInfo> custom({
    Expression<int>? id,
    Expression<int>? monthAge,
    Expression<String>? description,
    Expression<String>? foodAdvice,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (monthAge != null) 'month_age': monthAge,
      if (description != null) 'description': description,
      if (foodAdvice != null) 'food_advice': foodAdvice,
    });
  }

  MonthlyInfosCompanion copyWith({
    Value<int>? id,
    Value<int>? monthAge,
    Value<String>? description,
    Value<String?>? foodAdvice,
  }) {
    return MonthlyInfosCompanion(
      id: id ?? this.id,
      monthAge: monthAge ?? this.monthAge,
      description: description ?? this.description,
      foodAdvice: foodAdvice ?? this.foodAdvice,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (monthAge.present) {
      map['month_age'] = Variable<int>(monthAge.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (foodAdvice.present) {
      map['food_advice'] = Variable<String>(foodAdvice.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MonthlyInfosCompanion(')
          ..write('id: $id, ')
          ..write('monthAge: $monthAge, ')
          ..write('description: $description, ')
          ..write('foodAdvice: $foodAdvice')
          ..write(')'))
        .toString();
  }
}

class $BabyPhotosTable extends BabyPhotos
    with TableInfo<$BabyPhotosTable, BabyPhoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BabyPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _photoPathMeta = const VerificationMeta(
    'photoPath',
  );
  @override
  late final GeneratedColumn<String> photoPath = GeneratedColumn<String>(
    'photo_path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dateTakenMeta = const VerificationMeta(
    'dateTaken',
  );
  @override
  late final GeneratedColumn<DateTime> dateTaken = GeneratedColumn<DateTime>(
    'date_taken',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    photoPath,
    caption,
    dateTaken,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'baby_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<BabyPhoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('photo_path')) {
      context.handle(
        _photoPathMeta,
        photoPath.isAcceptableOrUnknown(data['photo_path']!, _photoPathMeta),
      );
    } else if (isInserting) {
      context.missing(_photoPathMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('date_taken')) {
      context.handle(
        _dateTakenMeta,
        dateTaken.isAcceptableOrUnknown(data['date_taken']!, _dateTakenMeta),
      );
    } else if (isInserting) {
      context.missing(_dateTakenMeta);
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BabyPhoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BabyPhoto(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      photoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}photo_path'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      ),
      dateTaken: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}date_taken'],
      )!,
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $BabyPhotosTable createAlias(String alias) {
    return $BabyPhotosTable(attachedDatabase, alias);
  }
}

class BabyPhoto extends DataClass implements Insertable<BabyPhoto> {
  final int id;
  final int babyId;
  final String photoPath;
  final String? caption;
  final DateTime dateTaken;
  final bool isSynced;
  const BabyPhoto({
    required this.id,
    required this.babyId,
    required this.photoPath,
    this.caption,
    required this.dateTaken,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['photo_path'] = Variable<String>(photoPath);
    if (!nullToAbsent || caption != null) {
      map['caption'] = Variable<String>(caption);
    }
    map['date_taken'] = Variable<DateTime>(dateTaken);
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  BabyPhotosCompanion toCompanion(bool nullToAbsent) {
    return BabyPhotosCompanion(
      id: Value(id),
      babyId: Value(babyId),
      photoPath: Value(photoPath),
      caption: caption == null && nullToAbsent
          ? const Value.absent()
          : Value(caption),
      dateTaken: Value(dateTaken),
      isSynced: Value(isSynced),
    );
  }

  factory BabyPhoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BabyPhoto(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      photoPath: serializer.fromJson<String>(json['photoPath']),
      caption: serializer.fromJson<String?>(json['caption']),
      dateTaken: serializer.fromJson<DateTime>(json['dateTaken']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'photoPath': serializer.toJson<String>(photoPath),
      'caption': serializer.toJson<String?>(caption),
      'dateTaken': serializer.toJson<DateTime>(dateTaken),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  BabyPhoto copyWith({
    int? id,
    int? babyId,
    String? photoPath,
    Value<String?> caption = const Value.absent(),
    DateTime? dateTaken,
    bool? isSynced,
  }) => BabyPhoto(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    photoPath: photoPath ?? this.photoPath,
    caption: caption.present ? caption.value : this.caption,
    dateTaken: dateTaken ?? this.dateTaken,
    isSynced: isSynced ?? this.isSynced,
  );
  BabyPhoto copyWithCompanion(BabyPhotosCompanion data) {
    return BabyPhoto(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      photoPath: data.photoPath.present ? data.photoPath.value : this.photoPath,
      caption: data.caption.present ? data.caption.value : this.caption,
      dateTaken: data.dateTaken.present ? data.dateTaken.value : this.dateTaken,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BabyPhoto(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('dateTaken: $dateTaken, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, babyId, photoPath, caption, dateTaken, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BabyPhoto &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.photoPath == this.photoPath &&
          other.caption == this.caption &&
          other.dateTaken == this.dateTaken &&
          other.isSynced == this.isSynced);
}

class BabyPhotosCompanion extends UpdateCompanion<BabyPhoto> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<String> photoPath;
  final Value<String?> caption;
  final Value<DateTime> dateTaken;
  final Value<bool> isSynced;
  const BabyPhotosCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.photoPath = const Value.absent(),
    this.caption = const Value.absent(),
    this.dateTaken = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  BabyPhotosCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required String photoPath,
    this.caption = const Value.absent(),
    required DateTime dateTaken,
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       photoPath = Value(photoPath),
       dateTaken = Value(dateTaken);
  static Insertable<BabyPhoto> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<String>? photoPath,
    Expression<String>? caption,
    Expression<DateTime>? dateTaken,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (photoPath != null) 'photo_path': photoPath,
      if (caption != null) 'caption': caption,
      if (dateTaken != null) 'date_taken': dateTaken,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  BabyPhotosCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<String>? photoPath,
    Value<String?>? caption,
    Value<DateTime>? dateTaken,
    Value<bool>? isSynced,
  }) {
    return BabyPhotosCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      photoPath: photoPath ?? this.photoPath,
      caption: caption ?? this.caption,
      dateTaken: dateTaken ?? this.dateTaken,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (photoPath.present) {
      map['photo_path'] = Variable<String>(photoPath.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (dateTaken.present) {
      map['date_taken'] = Variable<DateTime>(dateTaken.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BabyPhotosCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('photoPath: $photoPath, ')
          ..write('caption: $caption, ')
          ..write('dateTaken: $dateTaken, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $FeedingsTable extends Feedings with TableInfo<$FeedingsTable, Feeding> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FeedingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sideMeta = const VerificationMeta('side');
  @override
  late final GeneratedColumn<String> side = GeneratedColumn<String>(
    'side',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    type,
    side,
    quantity,
    startTime,
    endTime,
    notes,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'feedings';
  @override
  VerificationContext validateIntegrity(
    Insertable<Feeding> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('side')) {
      context.handle(
        _sideMeta,
        side.isAcceptableOrUnknown(data['side']!, _sideMeta),
      );
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Feeding map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Feeding(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      side: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}side'],
      ),
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      ),
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $FeedingsTable createAlias(String alias) {
    return $FeedingsTable(attachedDatabase, alias);
  }
}

class Feeding extends DataClass implements Insertable<Feeding> {
  final int id;
  final int babyId;
  final String type;
  final String? side;
  final double? quantity;
  final DateTime startTime;
  final DateTime? endTime;
  final String? notes;
  final bool isSynced;
  const Feeding({
    required this.id,
    required this.babyId,
    required this.type,
    this.side,
    this.quantity,
    required this.startTime,
    this.endTime,
    this.notes,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || side != null) {
      map['side'] = Variable<String>(side);
    }
    if (!nullToAbsent || quantity != null) {
      map['quantity'] = Variable<double>(quantity);
    }
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  FeedingsCompanion toCompanion(bool nullToAbsent) {
    return FeedingsCompanion(
      id: Value(id),
      babyId: Value(babyId),
      type: Value(type),
      side: side == null && nullToAbsent ? const Value.absent() : Value(side),
      quantity: quantity == null && nullToAbsent
          ? const Value.absent()
          : Value(quantity),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSynced: Value(isSynced),
    );
  }

  factory Feeding.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Feeding(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      type: serializer.fromJson<String>(json['type']),
      side: serializer.fromJson<String?>(json['side']),
      quantity: serializer.fromJson<double?>(json['quantity']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'type': serializer.toJson<String>(type),
      'side': serializer.toJson<String?>(side),
      'quantity': serializer.toJson<double?>(quantity),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'notes': serializer.toJson<String?>(notes),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  Feeding copyWith({
    int? id,
    int? babyId,
    String? type,
    Value<String?> side = const Value.absent(),
    Value<double?> quantity = const Value.absent(),
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isSynced,
  }) => Feeding(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    type: type ?? this.type,
    side: side.present ? side.value : this.side,
    quantity: quantity.present ? quantity.value : this.quantity,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    notes: notes.present ? notes.value : this.notes,
    isSynced: isSynced ?? this.isSynced,
  );
  Feeding copyWithCompanion(FeedingsCompanion data) {
    return Feeding(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      type: data.type.present ? data.type.value : this.type,
      side: data.side.present ? data.side.value : this.side,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Feeding(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('type: $type, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    babyId,
    type,
    side,
    quantity,
    startTime,
    endTime,
    notes,
    isSynced,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Feeding &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.type == this.type &&
          other.side == this.side &&
          other.quantity == this.quantity &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.notes == this.notes &&
          other.isSynced == this.isSynced);
}

class FeedingsCompanion extends UpdateCompanion<Feeding> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<String> type;
  final Value<String?> side;
  final Value<double?> quantity;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<String?> notes;
  final Value<bool> isSynced;
  const FeedingsCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.type = const Value.absent(),
    this.side = const Value.absent(),
    this.quantity = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  FeedingsCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required String type,
    this.side = const Value.absent(),
    this.quantity = const Value.absent(),
    required DateTime startTime,
    this.endTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       type = Value(type),
       startTime = Value(startTime);
  static Insertable<Feeding> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<String>? type,
    Expression<String>? side,
    Expression<double>? quantity,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<String>? notes,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (type != null) 'type': type,
      if (side != null) 'side': side,
      if (quantity != null) 'quantity': quantity,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (notes != null) 'notes': notes,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  FeedingsCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<String>? type,
    Value<String?>? side,
    Value<double?>? quantity,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<String?>? notes,
    Value<bool>? isSynced,
  }) {
    return FeedingsCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      type: type ?? this.type,
      side: side ?? this.side,
      quantity: quantity ?? this.quantity,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      notes: notes ?? this.notes,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (side.present) {
      map['side'] = Variable<String>(side.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FeedingsCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('type: $type, ')
          ..write('side: $side, ')
          ..write('quantity: $quantity, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $SleepRecordsTable extends SleepRecords
    with TableInfo<$SleepRecordsTable, SleepRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _startTimeMeta = const VerificationMeta(
    'startTime',
  );
  @override
  late final GeneratedColumn<DateTime> startTime = GeneratedColumn<DateTime>(
    'start_time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endTimeMeta = const VerificationMeta(
    'endTime',
  );
  @override
  late final GeneratedColumn<DateTime> endTime = GeneratedColumn<DateTime>(
    'end_time',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    startTime,
    endTime,
    notes,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('start_time')) {
      context.handle(
        _startTimeMeta,
        startTime.isAcceptableOrUnknown(data['start_time']!, _startTimeMeta),
      );
    } else if (isInserting) {
      context.missing(_startTimeMeta);
    }
    if (data.containsKey('end_time')) {
      context.handle(
        _endTimeMeta,
        endTime.isAcceptableOrUnknown(data['end_time']!, _endTimeMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      startTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_time'],
      )!,
      endTime: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_time'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $SleepRecordsTable createAlias(String alias) {
    return $SleepRecordsTable(attachedDatabase, alias);
  }
}

class SleepRecord extends DataClass implements Insertable<SleepRecord> {
  final int id;
  final int babyId;
  final DateTime startTime;
  final DateTime? endTime;
  final String? notes;
  final bool isSynced;
  const SleepRecord({
    required this.id,
    required this.babyId,
    required this.startTime,
    this.endTime,
    this.notes,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['start_time'] = Variable<DateTime>(startTime);
    if (!nullToAbsent || endTime != null) {
      map['end_time'] = Variable<DateTime>(endTime);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  SleepRecordsCompanion toCompanion(bool nullToAbsent) {
    return SleepRecordsCompanion(
      id: Value(id),
      babyId: Value(babyId),
      startTime: Value(startTime),
      endTime: endTime == null && nullToAbsent
          ? const Value.absent()
          : Value(endTime),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSynced: Value(isSynced),
    );
  }

  factory SleepRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepRecord(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      startTime: serializer.fromJson<DateTime>(json['startTime']),
      endTime: serializer.fromJson<DateTime?>(json['endTime']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'startTime': serializer.toJson<DateTime>(startTime),
      'endTime': serializer.toJson<DateTime?>(endTime),
      'notes': serializer.toJson<String?>(notes),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  SleepRecord copyWith({
    int? id,
    int? babyId,
    DateTime? startTime,
    Value<DateTime?> endTime = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isSynced,
  }) => SleepRecord(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    startTime: startTime ?? this.startTime,
    endTime: endTime.present ? endTime.value : this.endTime,
    notes: notes.present ? notes.value : this.notes,
    isSynced: isSynced ?? this.isSynced,
  );
  SleepRecord copyWithCompanion(SleepRecordsCompanion data) {
    return SleepRecord(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      startTime: data.startTime.present ? data.startTime.value : this.startTime,
      endTime: data.endTime.present ? data.endTime.value : this.endTime,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepRecord(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, babyId, startTime, endTime, notes, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepRecord &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.startTime == this.startTime &&
          other.endTime == this.endTime &&
          other.notes == this.notes &&
          other.isSynced == this.isSynced);
}

class SleepRecordsCompanion extends UpdateCompanion<SleepRecord> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<DateTime> startTime;
  final Value<DateTime?> endTime;
  final Value<String?> notes;
  final Value<bool> isSynced;
  const SleepRecordsCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.startTime = const Value.absent(),
    this.endTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  SleepRecordsCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required DateTime startTime,
    this.endTime = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       startTime = Value(startTime);
  static Insertable<SleepRecord> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<DateTime>? startTime,
    Expression<DateTime>? endTime,
    Expression<String>? notes,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (startTime != null) 'start_time': startTime,
      if (endTime != null) 'end_time': endTime,
      if (notes != null) 'notes': notes,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  SleepRecordsCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<DateTime>? startTime,
    Value<DateTime?>? endTime,
    Value<String?>? notes,
    Value<bool>? isSynced,
  }) {
    return SleepRecordsCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      notes: notes ?? this.notes,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (startTime.present) {
      map['start_time'] = Variable<DateTime>(startTime.value);
    }
    if (endTime.present) {
      map['end_time'] = Variable<DateTime>(endTime.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepRecordsCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('startTime: $startTime, ')
          ..write('endTime: $endTime, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $DiaperChangesTable extends DiaperChanges
    with TableInfo<$DiaperChangesTable, DiaperChange> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiaperChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _babyIdMeta = const VerificationMeta('babyId');
  @override
  late final GeneratedColumn<int> babyId = GeneratedColumn<int>(
    'baby_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES babies (id)',
    ),
  );
  static const VerificationMeta _timeMeta = const VerificationMeta('time');
  @override
  late final GeneratedColumn<DateTime> time = GeneratedColumn<DateTime>(
    'time',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _textureMeta = const VerificationMeta(
    'texture',
  );
  @override
  late final GeneratedColumn<String> texture = GeneratedColumn<String>(
    'texture',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    babyId,
    time,
    type,
    texture,
    color,
    notes,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diaper_changes';
  @override
  VerificationContext validateIntegrity(
    Insertable<DiaperChange> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('baby_id')) {
      context.handle(
        _babyIdMeta,
        babyId.isAcceptableOrUnknown(data['baby_id']!, _babyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_babyIdMeta);
    }
    if (data.containsKey('time')) {
      context.handle(
        _timeMeta,
        time.isAcceptableOrUnknown(data['time']!, _timeMeta),
      );
    } else if (isInserting) {
      context.missing(_timeMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('texture')) {
      context.handle(
        _textureMeta,
        texture.isAcceptableOrUnknown(data['texture']!, _textureMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DiaperChange map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DiaperChange(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      babyId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}baby_id'],
      )!,
      time: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}time'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      texture: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}texture'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isSynced: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_synced'],
      )!,
    );
  }

  @override
  $DiaperChangesTable createAlias(String alias) {
    return $DiaperChangesTable(attachedDatabase, alias);
  }
}

class DiaperChange extends DataClass implements Insertable<DiaperChange> {
  final int id;
  final int babyId;
  final DateTime time;
  final String type;
  final String? texture;
  final String? color;
  final String? notes;
  final bool isSynced;
  const DiaperChange({
    required this.id,
    required this.babyId,
    required this.time,
    required this.type,
    this.texture,
    this.color,
    this.notes,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['baby_id'] = Variable<int>(babyId);
    map['time'] = Variable<DateTime>(time);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || texture != null) {
      map['texture'] = Variable<String>(texture);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  DiaperChangesCompanion toCompanion(bool nullToAbsent) {
    return DiaperChangesCompanion(
      id: Value(id),
      babyId: Value(babyId),
      time: Value(time),
      type: Value(type),
      texture: texture == null && nullToAbsent
          ? const Value.absent()
          : Value(texture),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isSynced: Value(isSynced),
    );
  }

  factory DiaperChange.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DiaperChange(
      id: serializer.fromJson<int>(json['id']),
      babyId: serializer.fromJson<int>(json['babyId']),
      time: serializer.fromJson<DateTime>(json['time']),
      type: serializer.fromJson<String>(json['type']),
      texture: serializer.fromJson<String?>(json['texture']),
      color: serializer.fromJson<String?>(json['color']),
      notes: serializer.fromJson<String?>(json['notes']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'babyId': serializer.toJson<int>(babyId),
      'time': serializer.toJson<DateTime>(time),
      'type': serializer.toJson<String>(type),
      'texture': serializer.toJson<String?>(texture),
      'color': serializer.toJson<String?>(color),
      'notes': serializer.toJson<String?>(notes),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  DiaperChange copyWith({
    int? id,
    int? babyId,
    DateTime? time,
    String? type,
    Value<String?> texture = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isSynced,
  }) => DiaperChange(
    id: id ?? this.id,
    babyId: babyId ?? this.babyId,
    time: time ?? this.time,
    type: type ?? this.type,
    texture: texture.present ? texture.value : this.texture,
    color: color.present ? color.value : this.color,
    notes: notes.present ? notes.value : this.notes,
    isSynced: isSynced ?? this.isSynced,
  );
  DiaperChange copyWithCompanion(DiaperChangesCompanion data) {
    return DiaperChange(
      id: data.id.present ? data.id.value : this.id,
      babyId: data.babyId.present ? data.babyId.value : this.babyId,
      time: data.time.present ? data.time.value : this.time,
      type: data.type.present ? data.type.value : this.type,
      texture: data.texture.present ? data.texture.value : this.texture,
      color: data.color.present ? data.color.value : this.color,
      notes: data.notes.present ? data.notes.value : this.notes,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DiaperChange(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('time: $time, ')
          ..write('type: $type, ')
          ..write('texture: $texture, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, babyId, time, type, texture, color, notes, isSynced);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DiaperChange &&
          other.id == this.id &&
          other.babyId == this.babyId &&
          other.time == this.time &&
          other.type == this.type &&
          other.texture == this.texture &&
          other.color == this.color &&
          other.notes == this.notes &&
          other.isSynced == this.isSynced);
}

class DiaperChangesCompanion extends UpdateCompanion<DiaperChange> {
  final Value<int> id;
  final Value<int> babyId;
  final Value<DateTime> time;
  final Value<String> type;
  final Value<String?> texture;
  final Value<String?> color;
  final Value<String?> notes;
  final Value<bool> isSynced;
  const DiaperChangesCompanion({
    this.id = const Value.absent(),
    this.babyId = const Value.absent(),
    this.time = const Value.absent(),
    this.type = const Value.absent(),
    this.texture = const Value.absent(),
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  DiaperChangesCompanion.insert({
    this.id = const Value.absent(),
    required int babyId,
    required DateTime time,
    required String type,
    this.texture = const Value.absent(),
    this.color = const Value.absent(),
    this.notes = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : babyId = Value(babyId),
       time = Value(time),
       type = Value(type);
  static Insertable<DiaperChange> custom({
    Expression<int>? id,
    Expression<int>? babyId,
    Expression<DateTime>? time,
    Expression<String>? type,
    Expression<String>? texture,
    Expression<String>? color,
    Expression<String>? notes,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (babyId != null) 'baby_id': babyId,
      if (time != null) 'time': time,
      if (type != null) 'type': type,
      if (texture != null) 'texture': texture,
      if (color != null) 'color': color,
      if (notes != null) 'notes': notes,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  DiaperChangesCompanion copyWith({
    Value<int>? id,
    Value<int>? babyId,
    Value<DateTime>? time,
    Value<String>? type,
    Value<String?>? texture,
    Value<String?>? color,
    Value<String?>? notes,
    Value<bool>? isSynced,
  }) {
    return DiaperChangesCompanion(
      id: id ?? this.id,
      babyId: babyId ?? this.babyId,
      time: time ?? this.time,
      type: type ?? this.type,
      texture: texture ?? this.texture,
      color: color ?? this.color,
      notes: notes ?? this.notes,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (babyId.present) {
      map['baby_id'] = Variable<int>(babyId.value);
    }
    if (time.present) {
      map['time'] = Variable<DateTime>(time.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (texture.present) {
      map['texture'] = Variable<String>(texture.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiaperChangesCompanion(')
          ..write('id: $id, ')
          ..write('babyId: $babyId, ')
          ..write('time: $time, ')
          ..write('type: $type, ')
          ..write('texture: $texture, ')
          ..write('color: $color, ')
          ..write('notes: $notes, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BabiesTable babies = $BabiesTable(this);
  late final $GrowthRecordsTable growthRecords = $GrowthRecordsTable(this);
  late final $VaccinesTable vaccines = $VaccinesTable(this);
  late final $VaccinationsTable vaccinations = $VaccinationsTable(this);
  late final $AppointmentsTable appointments = $AppointmentsTable(this);
  late final $MilestonesTable milestones = $MilestonesTable(this);
  late final $BabyMilestonesTable babyMilestones = $BabyMilestonesTable(this);
  late final $MonthlyInfosTable monthlyInfos = $MonthlyInfosTable(this);
  late final $BabyPhotosTable babyPhotos = $BabyPhotosTable(this);
  late final $FeedingsTable feedings = $FeedingsTable(this);
  late final $SleepRecordsTable sleepRecords = $SleepRecordsTable(this);
  late final $DiaperChangesTable diaperChanges = $DiaperChangesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    babies,
    growthRecords,
    vaccines,
    vaccinations,
    appointments,
    milestones,
    babyMilestones,
    monthlyInfos,
    babyPhotos,
    feedings,
    sleepRecords,
    diaperChanges,
  ];
}

typedef $$BabiesTableCreateCompanionBuilder =
    BabiesCompanion Function({
      Value<int> id,
      required String name,
      required DateTime birthDate,
      Value<String?> gender,
      Value<String?> photoUrl,
      Value<bool> isSynced,
    });
typedef $$BabiesTableUpdateCompanionBuilder =
    BabiesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<DateTime> birthDate,
      Value<String?> gender,
      Value<String?> photoUrl,
      Value<bool> isSynced,
    });

final class $$BabiesTableReferences
    extends BaseReferences<_$AppDatabase, $BabiesTable, Baby> {
  $$BabiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$GrowthRecordsTable, List<GrowthRecord>>
  _growthRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.growthRecords,
    aliasName: $_aliasNameGenerator(db.babies.id, db.growthRecords.babyId),
  );

  $$GrowthRecordsTableProcessedTableManager get growthRecordsRefs {
    final manager = $$GrowthRecordsTableTableManager(
      $_db,
      $_db.growthRecords,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_growthRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$VaccinationsTable, List<Vaccination>>
  _vaccinationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vaccinations,
    aliasName: $_aliasNameGenerator(db.babies.id, db.vaccinations.babyId),
  );

  $$VaccinationsTableProcessedTableManager get vaccinationsRefs {
    final manager = $$VaccinationsTableTableManager(
      $_db,
      $_db.vaccinations,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vaccinationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AppointmentsTable, List<Appointment>>
  _appointmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.appointments,
    aliasName: $_aliasNameGenerator(db.babies.id, db.appointments.babyId),
  );

  $$AppointmentsTableProcessedTableManager get appointmentsRefs {
    final manager = $$AppointmentsTableTableManager(
      $_db,
      $_db.appointments,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_appointmentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BabyMilestonesTable, List<BabyMilestone>>
  _babyMilestonesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.babyMilestones,
    aliasName: $_aliasNameGenerator(db.babies.id, db.babyMilestones.babyId),
  );

  $$BabyMilestonesTableProcessedTableManager get babyMilestonesRefs {
    final manager = $$BabyMilestonesTableTableManager(
      $_db,
      $_db.babyMilestones,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_babyMilestonesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BabyPhotosTable, List<BabyPhoto>>
  _babyPhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.babyPhotos,
    aliasName: $_aliasNameGenerator(db.babies.id, db.babyPhotos.babyId),
  );

  $$BabyPhotosTableProcessedTableManager get babyPhotosRefs {
    final manager = $$BabyPhotosTableTableManager(
      $_db,
      $_db.babyPhotos,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_babyPhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FeedingsTable, List<Feeding>> _feedingsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.feedings,
    aliasName: $_aliasNameGenerator(db.babies.id, db.feedings.babyId),
  );

  $$FeedingsTableProcessedTableManager get feedingsRefs {
    final manager = $$FeedingsTableTableManager(
      $_db,
      $_db.feedings,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_feedingsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SleepRecordsTable, List<SleepRecord>>
  _sleepRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sleepRecords,
    aliasName: $_aliasNameGenerator(db.babies.id, db.sleepRecords.babyId),
  );

  $$SleepRecordsTableProcessedTableManager get sleepRecordsRefs {
    final manager = $$SleepRecordsTableTableManager(
      $_db,
      $_db.sleepRecords,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_sleepRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DiaperChangesTable, List<DiaperChange>>
  _diaperChangesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.diaperChanges,
    aliasName: $_aliasNameGenerator(db.babies.id, db.diaperChanges.babyId),
  );

  $$DiaperChangesTableProcessedTableManager get diaperChangesRefs {
    final manager = $$DiaperChangesTableTableManager(
      $_db,
      $_db.diaperChanges,
    ).filter((f) => f.babyId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_diaperChangesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BabiesTableFilterComposer
    extends Composer<_$AppDatabase, $BabiesTable> {
  $$BabiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> growthRecordsRefs(
    Expression<bool> Function($$GrowthRecordsTableFilterComposer f) f,
  ) {
    final $$GrowthRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.growthRecords,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrowthRecordsTableFilterComposer(
            $db: $db,
            $table: $db.growthRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> vaccinationsRefs(
    Expression<bool> Function($$VaccinationsTableFilterComposer f) f,
  ) {
    final $$VaccinationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vaccinations,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinationsTableFilterComposer(
            $db: $db,
            $table: $db.vaccinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> appointmentsRefs(
    Expression<bool> Function($$AppointmentsTableFilterComposer f) f,
  ) {
    final $$AppointmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appointments,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentsTableFilterComposer(
            $db: $db,
            $table: $db.appointments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> babyMilestonesRefs(
    Expression<bool> Function($$BabyMilestonesTableFilterComposer f) f,
  ) {
    final $$BabyMilestonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyMilestones,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyMilestonesTableFilterComposer(
            $db: $db,
            $table: $db.babyMilestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> babyPhotosRefs(
    Expression<bool> Function($$BabyPhotosTableFilterComposer f) f,
  ) {
    final $$BabyPhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyPhotos,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyPhotosTableFilterComposer(
            $db: $db,
            $table: $db.babyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> feedingsRefs(
    Expression<bool> Function($$FeedingsTableFilterComposer f) f,
  ) {
    final $$FeedingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedings,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingsTableFilterComposer(
            $db: $db,
            $table: $db.feedings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sleepRecordsRefs(
    Expression<bool> Function($$SleepRecordsTableFilterComposer f) f,
  ) {
    final $$SleepRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepRecords,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepRecordsTableFilterComposer(
            $db: $db,
            $table: $db.sleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> diaperChangesRefs(
    Expression<bool> Function($$DiaperChangesTableFilterComposer f) f,
  ) {
    final $$DiaperChangesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diaperChanges,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiaperChangesTableFilterComposer(
            $db: $db,
            $table: $db.diaperChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BabiesTableOrderingComposer
    extends Composer<_$AppDatabase, $BabiesTable> {
  $$BabiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoUrl => $composableBuilder(
    column: $table.photoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BabiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BabiesTable> {
  $$BabiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get photoUrl =>
      $composableBuilder(column: $table.photoUrl, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  Expression<T> growthRecordsRefs<T extends Object>(
    Expression<T> Function($$GrowthRecordsTableAnnotationComposer a) f,
  ) {
    final $$GrowthRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.growthRecords,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$GrowthRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.growthRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> vaccinationsRefs<T extends Object>(
    Expression<T> Function($$VaccinationsTableAnnotationComposer a) f,
  ) {
    final $$VaccinationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vaccinations,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinationsTableAnnotationComposer(
            $db: $db,
            $table: $db.vaccinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> appointmentsRefs<T extends Object>(
    Expression<T> Function($$AppointmentsTableAnnotationComposer a) f,
  ) {
    final $$AppointmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.appointments,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AppointmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.appointments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> babyMilestonesRefs<T extends Object>(
    Expression<T> Function($$BabyMilestonesTableAnnotationComposer a) f,
  ) {
    final $$BabyMilestonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyMilestones,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyMilestonesTableAnnotationComposer(
            $db: $db,
            $table: $db.babyMilestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> babyPhotosRefs<T extends Object>(
    Expression<T> Function($$BabyPhotosTableAnnotationComposer a) f,
  ) {
    final $$BabyPhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyPhotos,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyPhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.babyPhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> feedingsRefs<T extends Object>(
    Expression<T> Function($$FeedingsTableAnnotationComposer a) f,
  ) {
    final $$FeedingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.feedings,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FeedingsTableAnnotationComposer(
            $db: $db,
            $table: $db.feedings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> sleepRecordsRefs<T extends Object>(
    Expression<T> Function($$SleepRecordsTableAnnotationComposer a) f,
  ) {
    final $$SleepRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepRecords,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.sleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> diaperChangesRefs<T extends Object>(
    Expression<T> Function($$DiaperChangesTableAnnotationComposer a) f,
  ) {
    final $$DiaperChangesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.diaperChanges,
      getReferencedColumn: (t) => t.babyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiaperChangesTableAnnotationComposer(
            $db: $db,
            $table: $db.diaperChanges,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BabiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BabiesTable,
          Baby,
          $$BabiesTableFilterComposer,
          $$BabiesTableOrderingComposer,
          $$BabiesTableAnnotationComposer,
          $$BabiesTableCreateCompanionBuilder,
          $$BabiesTableUpdateCompanionBuilder,
          (Baby, $$BabiesTableReferences),
          Baby,
          PrefetchHooks Function({
            bool growthRecordsRefs,
            bool vaccinationsRefs,
            bool appointmentsRefs,
            bool babyMilestonesRefs,
            bool babyPhotosRefs,
            bool feedingsRefs,
            bool sleepRecordsRefs,
            bool diaperChangesRefs,
          })
        > {
  $$BabiesTableTableManager(_$AppDatabase db, $BabiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BabiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BabiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BabiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => BabiesCompanion(
                id: id,
                name: name,
                birthDate: birthDate,
                gender: gender,
                photoUrl: photoUrl,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required DateTime birthDate,
                Value<String?> gender = const Value.absent(),
                Value<String?> photoUrl = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => BabiesCompanion.insert(
                id: id,
                name: name,
                birthDate: birthDate,
                gender: gender,
                photoUrl: photoUrl,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$BabiesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                growthRecordsRefs = false,
                vaccinationsRefs = false,
                appointmentsRefs = false,
                babyMilestonesRefs = false,
                babyPhotosRefs = false,
                feedingsRefs = false,
                sleepRecordsRefs = false,
                diaperChangesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (growthRecordsRefs) db.growthRecords,
                    if (vaccinationsRefs) db.vaccinations,
                    if (appointmentsRefs) db.appointments,
                    if (babyMilestonesRefs) db.babyMilestones,
                    if (babyPhotosRefs) db.babyPhotos,
                    if (feedingsRefs) db.feedings,
                    if (sleepRecordsRefs) db.sleepRecords,
                    if (diaperChangesRefs) db.diaperChanges,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (growthRecordsRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          GrowthRecord
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._growthRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).growthRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (vaccinationsRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          Vaccination
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._vaccinationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).vaccinationsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (appointmentsRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          Appointment
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._appointmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).appointmentsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (babyMilestonesRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          BabyMilestone
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._babyMilestonesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).babyMilestonesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (babyPhotosRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          BabyPhoto
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._babyPhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).babyPhotosRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (feedingsRefs)
                        await $_getPrefetchedData<Baby, $BabiesTable, Feeding>(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._feedingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).feedingsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (sleepRecordsRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          SleepRecord
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._sleepRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).sleepRecordsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (diaperChangesRefs)
                        await $_getPrefetchedData<
                          Baby,
                          $BabiesTable,
                          DiaperChange
                        >(
                          currentTable: table,
                          referencedTable: $$BabiesTableReferences
                              ._diaperChangesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BabiesTableReferences(
                                db,
                                table,
                                p0,
                              ).diaperChangesRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.babyId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BabiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BabiesTable,
      Baby,
      $$BabiesTableFilterComposer,
      $$BabiesTableOrderingComposer,
      $$BabiesTableAnnotationComposer,
      $$BabiesTableCreateCompanionBuilder,
      $$BabiesTableUpdateCompanionBuilder,
      (Baby, $$BabiesTableReferences),
      Baby,
      PrefetchHooks Function({
        bool growthRecordsRefs,
        bool vaccinationsRefs,
        bool appointmentsRefs,
        bool babyMilestonesRefs,
        bool babyPhotosRefs,
        bool feedingsRefs,
        bool sleepRecordsRefs,
        bool diaperChangesRefs,
      })
    >;
typedef $$GrowthRecordsTableCreateCompanionBuilder =
    GrowthRecordsCompanion Function({
      Value<int> id,
      required int babyId,
      required DateTime dateRecorded,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<double?> headCircumferenceCm,
      Value<bool> isSynced,
    });
typedef $$GrowthRecordsTableUpdateCompanionBuilder =
    GrowthRecordsCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<DateTime> dateRecorded,
      Value<double?> weightKg,
      Value<double?> heightCm,
      Value<double?> headCircumferenceCm,
      Value<bool> isSynced,
    });

final class $$GrowthRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $GrowthRecordsTable, GrowthRecord> {
  $$GrowthRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.growthRecords.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$GrowthRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $GrowthRecordsTable> {
  $$GrowthRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateRecorded => $composableBuilder(
    column: $table.dateRecorded,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $GrowthRecordsTable> {
  $$GrowthRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateRecorded => $composableBuilder(
    column: $table.dateRecorded,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get heightCm => $composableBuilder(
    column: $table.heightCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GrowthRecordsTable> {
  $$GrowthRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dateRecorded => $composableBuilder(
    column: $table.dateRecorded,
    builder: (column) => column,
  );

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<double> get heightCm =>
      $composableBuilder(column: $table.heightCm, builder: (column) => column);

  GeneratedColumn<double> get headCircumferenceCm => $composableBuilder(
    column: $table.headCircumferenceCm,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$GrowthRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $GrowthRecordsTable,
          GrowthRecord,
          $$GrowthRecordsTableFilterComposer,
          $$GrowthRecordsTableOrderingComposer,
          $$GrowthRecordsTableAnnotationComposer,
          $$GrowthRecordsTableCreateCompanionBuilder,
          $$GrowthRecordsTableUpdateCompanionBuilder,
          (GrowthRecord, $$GrowthRecordsTableReferences),
          GrowthRecord,
          PrefetchHooks Function({bool babyId})
        > {
  $$GrowthRecordsTableTableManager(_$AppDatabase db, $GrowthRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GrowthRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GrowthRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GrowthRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<DateTime> dateRecorded = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> headCircumferenceCm = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => GrowthRecordsCompanion(
                id: id,
                babyId: babyId,
                dateRecorded: dateRecorded,
                weightKg: weightKg,
                heightCm: heightCm,
                headCircumferenceCm: headCircumferenceCm,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required DateTime dateRecorded,
                Value<double?> weightKg = const Value.absent(),
                Value<double?> heightCm = const Value.absent(),
                Value<double?> headCircumferenceCm = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => GrowthRecordsCompanion.insert(
                id: id,
                babyId: babyId,
                dateRecorded: dateRecorded,
                weightKg: weightKg,
                heightCm: heightCm,
                headCircumferenceCm: headCircumferenceCm,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$GrowthRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$GrowthRecordsTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$GrowthRecordsTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$GrowthRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $GrowthRecordsTable,
      GrowthRecord,
      $$GrowthRecordsTableFilterComposer,
      $$GrowthRecordsTableOrderingComposer,
      $$GrowthRecordsTableAnnotationComposer,
      $$GrowthRecordsTableCreateCompanionBuilder,
      $$GrowthRecordsTableUpdateCompanionBuilder,
      (GrowthRecord, $$GrowthRecordsTableReferences),
      GrowthRecord,
      PrefetchHooks Function({bool babyId})
    >;
typedef $$VaccinesTableCreateCompanionBuilder =
    VaccinesCompanion Function({
      Value<int> id,
      required String name,
      required int monthDue,
      Value<String?> description,
    });
typedef $$VaccinesTableUpdateCompanionBuilder =
    VaccinesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> monthDue,
      Value<String?> description,
    });

final class $$VaccinesTableReferences
    extends BaseReferences<_$AppDatabase, $VaccinesTable, Vaccine> {
  $$VaccinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$VaccinationsTable, List<Vaccination>>
  _vaccinationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.vaccinations,
    aliasName: $_aliasNameGenerator(db.vaccines.id, db.vaccinations.vaccineId),
  );

  $$VaccinationsTableProcessedTableManager get vaccinationsRefs {
    final manager = $$VaccinationsTableTableManager(
      $_db,
      $_db.vaccinations,
    ).filter((f) => f.vaccineId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_vaccinationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$VaccinesTableFilterComposer
    extends Composer<_$AppDatabase, $VaccinesTable> {
  $$VaccinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthDue => $composableBuilder(
    column: $table.monthDue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> vaccinationsRefs(
    Expression<bool> Function($$VaccinationsTableFilterComposer f) f,
  ) {
    final $$VaccinationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vaccinations,
      getReferencedColumn: (t) => t.vaccineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinationsTableFilterComposer(
            $db: $db,
            $table: $db.vaccinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VaccinesTableOrderingComposer
    extends Composer<_$AppDatabase, $VaccinesTable> {
  $$VaccinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthDue => $composableBuilder(
    column: $table.monthDue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$VaccinesTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaccinesTable> {
  $$VaccinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get monthDue =>
      $composableBuilder(column: $table.monthDue, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  Expression<T> vaccinationsRefs<T extends Object>(
    Expression<T> Function($$VaccinationsTableAnnotationComposer a) f,
  ) {
    final $$VaccinationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.vaccinations,
      getReferencedColumn: (t) => t.vaccineId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinationsTableAnnotationComposer(
            $db: $db,
            $table: $db.vaccinations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$VaccinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VaccinesTable,
          Vaccine,
          $$VaccinesTableFilterComposer,
          $$VaccinesTableOrderingComposer,
          $$VaccinesTableAnnotationComposer,
          $$VaccinesTableCreateCompanionBuilder,
          $$VaccinesTableUpdateCompanionBuilder,
          (Vaccine, $$VaccinesTableReferences),
          Vaccine,
          PrefetchHooks Function({bool vaccinationsRefs})
        > {
  $$VaccinesTableTableManager(_$AppDatabase db, $VaccinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaccinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaccinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaccinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> monthDue = const Value.absent(),
                Value<String?> description = const Value.absent(),
              }) => VaccinesCompanion(
                id: id,
                name: name,
                monthDue: monthDue,
                description: description,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int monthDue,
                Value<String?> description = const Value.absent(),
              }) => VaccinesCompanion.insert(
                id: id,
                name: name,
                monthDue: monthDue,
                description: description,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VaccinesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({vaccinationsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (vaccinationsRefs) db.vaccinations],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (vaccinationsRefs)
                    await $_getPrefetchedData<
                      Vaccine,
                      $VaccinesTable,
                      Vaccination
                    >(
                      currentTable: table,
                      referencedTable: $$VaccinesTableReferences
                          ._vaccinationsRefsTable(db),
                      managerFromTypedResult: (p0) => $$VaccinesTableReferences(
                        db,
                        table,
                        p0,
                      ).vaccinationsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.vaccineId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$VaccinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VaccinesTable,
      Vaccine,
      $$VaccinesTableFilterComposer,
      $$VaccinesTableOrderingComposer,
      $$VaccinesTableAnnotationComposer,
      $$VaccinesTableCreateCompanionBuilder,
      $$VaccinesTableUpdateCompanionBuilder,
      (Vaccine, $$VaccinesTableReferences),
      Vaccine,
      PrefetchHooks Function({bool vaccinationsRefs})
    >;
typedef $$VaccinationsTableCreateCompanionBuilder =
    VaccinationsCompanion Function({
      Value<int> id,
      required int babyId,
      required int vaccineId,
      required DateTime dateAdministered,
      Value<String?> notes,
      Value<bool> isSynced,
    });
typedef $$VaccinationsTableUpdateCompanionBuilder =
    VaccinationsCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<int> vaccineId,
      Value<DateTime> dateAdministered,
      Value<String?> notes,
      Value<bool> isSynced,
    });

final class $$VaccinationsTableReferences
    extends BaseReferences<_$AppDatabase, $VaccinationsTable, Vaccination> {
  $$VaccinationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.vaccinations.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $VaccinesTable _vaccineIdTable(_$AppDatabase db) =>
      db.vaccines.createAlias(
        $_aliasNameGenerator(db.vaccinations.vaccineId, db.vaccines.id),
      );

  $$VaccinesTableProcessedTableManager get vaccineId {
    final $_column = $_itemColumn<int>('vaccine_id')!;

    final manager = $$VaccinesTableTableManager(
      $_db,
      $_db.vaccines,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_vaccineIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$VaccinationsTableFilterComposer
    extends Composer<_$AppDatabase, $VaccinationsTable> {
  $$VaccinationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateAdministered => $composableBuilder(
    column: $table.dateAdministered,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VaccinesTableFilterComposer get vaccineId {
    final $$VaccinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaccineId,
      referencedTable: $db.vaccines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinesTableFilterComposer(
            $db: $db,
            $table: $db.vaccines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VaccinationsTableOrderingComposer
    extends Composer<_$AppDatabase, $VaccinationsTable> {
  $$VaccinationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateAdministered => $composableBuilder(
    column: $table.dateAdministered,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VaccinesTableOrderingComposer get vaccineId {
    final $$VaccinesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaccineId,
      referencedTable: $db.vaccines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinesTableOrderingComposer(
            $db: $db,
            $table: $db.vaccines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VaccinationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $VaccinationsTable> {
  $$VaccinationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get dateAdministered => $composableBuilder(
    column: $table.dateAdministered,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$VaccinesTableAnnotationComposer get vaccineId {
    final $$VaccinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.vaccineId,
      referencedTable: $db.vaccines,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$VaccinesTableAnnotationComposer(
            $db: $db,
            $table: $db.vaccines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$VaccinationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $VaccinationsTable,
          Vaccination,
          $$VaccinationsTableFilterComposer,
          $$VaccinationsTableOrderingComposer,
          $$VaccinationsTableAnnotationComposer,
          $$VaccinationsTableCreateCompanionBuilder,
          $$VaccinationsTableUpdateCompanionBuilder,
          (Vaccination, $$VaccinationsTableReferences),
          Vaccination,
          PrefetchHooks Function({bool babyId, bool vaccineId})
        > {
  $$VaccinationsTableTableManager(_$AppDatabase db, $VaccinationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$VaccinationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$VaccinationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$VaccinationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<int> vaccineId = const Value.absent(),
                Value<DateTime> dateAdministered = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => VaccinationsCompanion(
                id: id,
                babyId: babyId,
                vaccineId: vaccineId,
                dateAdministered: dateAdministered,
                notes: notes,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required int vaccineId,
                required DateTime dateAdministered,
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => VaccinationsCompanion.insert(
                id: id,
                babyId: babyId,
                vaccineId: vaccineId,
                dateAdministered: dateAdministered,
                notes: notes,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$VaccinationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false, vaccineId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$VaccinationsTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$VaccinationsTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (vaccineId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.vaccineId,
                                referencedTable: $$VaccinationsTableReferences
                                    ._vaccineIdTable(db),
                                referencedColumn: $$VaccinationsTableReferences
                                    ._vaccineIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$VaccinationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $VaccinationsTable,
      Vaccination,
      $$VaccinationsTableFilterComposer,
      $$VaccinationsTableOrderingComposer,
      $$VaccinationsTableAnnotationComposer,
      $$VaccinationsTableCreateCompanionBuilder,
      $$VaccinationsTableUpdateCompanionBuilder,
      (Vaccination, $$VaccinationsTableReferences),
      Vaccination,
      PrefetchHooks Function({bool babyId, bool vaccineId})
    >;
typedef $$AppointmentsTableCreateCompanionBuilder =
    AppointmentsCompanion Function({
      Value<int> id,
      required int babyId,
      required DateTime appointmentDate,
      Value<String?> doctorName,
      Value<String?> reason,
      Value<String?> notes,
      Value<bool> isSynced,
    });
typedef $$AppointmentsTableUpdateCompanionBuilder =
    AppointmentsCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<DateTime> appointmentDate,
      Value<String?> doctorName,
      Value<String?> reason,
      Value<String?> notes,
      Value<bool> isSynced,
    });

final class $$AppointmentsTableReferences
    extends BaseReferences<_$AppDatabase, $AppointmentsTable, Appointment> {
  $$AppointmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.appointments.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AppointmentsTableFilterComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get appointmentDate => $composableBuilder(
    column: $table.appointmentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doctorName => $composableBuilder(
    column: $table.doctorName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get appointmentDate => $composableBuilder(
    column: $table.appointmentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doctorName => $composableBuilder(
    column: $table.doctorName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppointmentsTable> {
  $$AppointmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get appointmentDate => $composableBuilder(
    column: $table.appointmentDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get doctorName => $composableBuilder(
    column: $table.doctorName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AppointmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppointmentsTable,
          Appointment,
          $$AppointmentsTableFilterComposer,
          $$AppointmentsTableOrderingComposer,
          $$AppointmentsTableAnnotationComposer,
          $$AppointmentsTableCreateCompanionBuilder,
          $$AppointmentsTableUpdateCompanionBuilder,
          (Appointment, $$AppointmentsTableReferences),
          Appointment,
          PrefetchHooks Function({bool babyId})
        > {
  $$AppointmentsTableTableManager(_$AppDatabase db, $AppointmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppointmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppointmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppointmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<DateTime> appointmentDate = const Value.absent(),
                Value<String?> doctorName = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => AppointmentsCompanion(
                id: id,
                babyId: babyId,
                appointmentDate: appointmentDate,
                doctorName: doctorName,
                reason: reason,
                notes: notes,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required DateTime appointmentDate,
                Value<String?> doctorName = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => AppointmentsCompanion.insert(
                id: id,
                babyId: babyId,
                appointmentDate: appointmentDate,
                doctorName: doctorName,
                reason: reason,
                notes: notes,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$AppointmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$AppointmentsTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$AppointmentsTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AppointmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppointmentsTable,
      Appointment,
      $$AppointmentsTableFilterComposer,
      $$AppointmentsTableOrderingComposer,
      $$AppointmentsTableAnnotationComposer,
      $$AppointmentsTableCreateCompanionBuilder,
      $$AppointmentsTableUpdateCompanionBuilder,
      (Appointment, $$AppointmentsTableReferences),
      Appointment,
      PrefetchHooks Function({bool babyId})
    >;
typedef $$MilestonesTableCreateCompanionBuilder =
    MilestonesCompanion Function({
      Value<int> id,
      required int monthExpected,
      required String title,
      Value<String?> category,
    });
typedef $$MilestonesTableUpdateCompanionBuilder =
    MilestonesCompanion Function({
      Value<int> id,
      Value<int> monthExpected,
      Value<String> title,
      Value<String?> category,
    });

final class $$MilestonesTableReferences
    extends BaseReferences<_$AppDatabase, $MilestonesTable, Milestone> {
  $$MilestonesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BabyMilestonesTable, List<BabyMilestone>>
  _babyMilestonesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.babyMilestones,
    aliasName: $_aliasNameGenerator(
      db.milestones.id,
      db.babyMilestones.milestoneId,
    ),
  );

  $$BabyMilestonesTableProcessedTableManager get babyMilestonesRefs {
    final manager = $$BabyMilestonesTableTableManager(
      $_db,
      $_db.babyMilestones,
    ).filter((f) => f.milestoneId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_babyMilestonesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MilestonesTableFilterComposer
    extends Composer<_$AppDatabase, $MilestonesTable> {
  $$MilestonesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthExpected => $composableBuilder(
    column: $table.monthExpected,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> babyMilestonesRefs(
    Expression<bool> Function($$BabyMilestonesTableFilterComposer f) f,
  ) {
    final $$BabyMilestonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyMilestones,
      getReferencedColumn: (t) => t.milestoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyMilestonesTableFilterComposer(
            $db: $db,
            $table: $db.babyMilestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MilestonesTableOrderingComposer
    extends Composer<_$AppDatabase, $MilestonesTable> {
  $$MilestonesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthExpected => $composableBuilder(
    column: $table.monthExpected,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MilestonesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MilestonesTable> {
  $$MilestonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monthExpected => $composableBuilder(
    column: $table.monthExpected,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  Expression<T> babyMilestonesRefs<T extends Object>(
    Expression<T> Function($$BabyMilestonesTableAnnotationComposer a) f,
  ) {
    final $$BabyMilestonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.babyMilestones,
      getReferencedColumn: (t) => t.milestoneId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabyMilestonesTableAnnotationComposer(
            $db: $db,
            $table: $db.babyMilestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MilestonesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MilestonesTable,
          Milestone,
          $$MilestonesTableFilterComposer,
          $$MilestonesTableOrderingComposer,
          $$MilestonesTableAnnotationComposer,
          $$MilestonesTableCreateCompanionBuilder,
          $$MilestonesTableUpdateCompanionBuilder,
          (Milestone, $$MilestonesTableReferences),
          Milestone,
          PrefetchHooks Function({bool babyMilestonesRefs})
        > {
  $$MilestonesTableTableManager(_$AppDatabase db, $MilestonesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MilestonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MilestonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MilestonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monthExpected = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String?> category = const Value.absent(),
              }) => MilestonesCompanion(
                id: id,
                monthExpected: monthExpected,
                title: title,
                category: category,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monthExpected,
                required String title,
                Value<String?> category = const Value.absent(),
              }) => MilestonesCompanion.insert(
                id: id,
                monthExpected: monthExpected,
                title: title,
                category: category,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MilestonesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyMilestonesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (babyMilestonesRefs) db.babyMilestones,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (babyMilestonesRefs)
                    await $_getPrefetchedData<
                      Milestone,
                      $MilestonesTable,
                      BabyMilestone
                    >(
                      currentTable: table,
                      referencedTable: $$MilestonesTableReferences
                          ._babyMilestonesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$MilestonesTableReferences(
                            db,
                            table,
                            p0,
                          ).babyMilestonesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.milestoneId == item.id,
                          ),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$MilestonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MilestonesTable,
      Milestone,
      $$MilestonesTableFilterComposer,
      $$MilestonesTableOrderingComposer,
      $$MilestonesTableAnnotationComposer,
      $$MilestonesTableCreateCompanionBuilder,
      $$MilestonesTableUpdateCompanionBuilder,
      (Milestone, $$MilestonesTableReferences),
      Milestone,
      PrefetchHooks Function({bool babyMilestonesRefs})
    >;
typedef $$BabyMilestonesTableCreateCompanionBuilder =
    BabyMilestonesCompanion Function({
      Value<int> id,
      required int babyId,
      required int milestoneId,
      Value<bool> isAchieved,
      Value<DateTime?> dateAchieved,
      Value<bool> isSynced,
    });
typedef $$BabyMilestonesTableUpdateCompanionBuilder =
    BabyMilestonesCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<int> milestoneId,
      Value<bool> isAchieved,
      Value<DateTime?> dateAchieved,
      Value<bool> isSynced,
    });

final class $$BabyMilestonesTableReferences
    extends BaseReferences<_$AppDatabase, $BabyMilestonesTable, BabyMilestone> {
  $$BabyMilestonesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.babyMilestones.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MilestonesTable _milestoneIdTable(_$AppDatabase db) =>
      db.milestones.createAlias(
        $_aliasNameGenerator(db.babyMilestones.milestoneId, db.milestones.id),
      );

  $$MilestonesTableProcessedTableManager get milestoneId {
    final $_column = $_itemColumn<int>('milestone_id')!;

    final manager = $$MilestonesTableTableManager(
      $_db,
      $_db.milestones,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_milestoneIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BabyMilestonesTableFilterComposer
    extends Composer<_$AppDatabase, $BabyMilestonesTable> {
  $$BabyMilestonesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isAchieved => $composableBuilder(
    column: $table.isAchieved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateAchieved => $composableBuilder(
    column: $table.dateAchieved,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MilestonesTableFilterComposer get milestoneId {
    final $$MilestonesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milestoneId,
      referencedTable: $db.milestones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MilestonesTableFilterComposer(
            $db: $db,
            $table: $db.milestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyMilestonesTableOrderingComposer
    extends Composer<_$AppDatabase, $BabyMilestonesTable> {
  $$BabyMilestonesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isAchieved => $composableBuilder(
    column: $table.isAchieved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateAchieved => $composableBuilder(
    column: $table.dateAchieved,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MilestonesTableOrderingComposer get milestoneId {
    final $$MilestonesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milestoneId,
      referencedTable: $db.milestones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MilestonesTableOrderingComposer(
            $db: $db,
            $table: $db.milestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyMilestonesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BabyMilestonesTable> {
  $$BabyMilestonesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isAchieved => $composableBuilder(
    column: $table.isAchieved,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get dateAchieved => $composableBuilder(
    column: $table.dateAchieved,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MilestonesTableAnnotationComposer get milestoneId {
    final $$MilestonesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milestoneId,
      referencedTable: $db.milestones,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MilestonesTableAnnotationComposer(
            $db: $db,
            $table: $db.milestones,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyMilestonesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BabyMilestonesTable,
          BabyMilestone,
          $$BabyMilestonesTableFilterComposer,
          $$BabyMilestonesTableOrderingComposer,
          $$BabyMilestonesTableAnnotationComposer,
          $$BabyMilestonesTableCreateCompanionBuilder,
          $$BabyMilestonesTableUpdateCompanionBuilder,
          (BabyMilestone, $$BabyMilestonesTableReferences),
          BabyMilestone,
          PrefetchHooks Function({bool babyId, bool milestoneId})
        > {
  $$BabyMilestonesTableTableManager(
    _$AppDatabase db,
    $BabyMilestonesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BabyMilestonesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BabyMilestonesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BabyMilestonesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<int> milestoneId = const Value.absent(),
                Value<bool> isAchieved = const Value.absent(),
                Value<DateTime?> dateAchieved = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => BabyMilestonesCompanion(
                id: id,
                babyId: babyId,
                milestoneId: milestoneId,
                isAchieved: isAchieved,
                dateAchieved: dateAchieved,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required int milestoneId,
                Value<bool> isAchieved = const Value.absent(),
                Value<DateTime?> dateAchieved = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => BabyMilestonesCompanion.insert(
                id: id,
                babyId: babyId,
                milestoneId: milestoneId,
                isAchieved: isAchieved,
                dateAchieved: dateAchieved,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BabyMilestonesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false, milestoneId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$BabyMilestonesTableReferences
                                    ._babyIdTable(db),
                                referencedColumn:
                                    $$BabyMilestonesTableReferences
                                        ._babyIdTable(db)
                                        .id,
                              )
                              as T;
                    }
                    if (milestoneId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.milestoneId,
                                referencedTable: $$BabyMilestonesTableReferences
                                    ._milestoneIdTable(db),
                                referencedColumn:
                                    $$BabyMilestonesTableReferences
                                        ._milestoneIdTable(db)
                                        .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BabyMilestonesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BabyMilestonesTable,
      BabyMilestone,
      $$BabyMilestonesTableFilterComposer,
      $$BabyMilestonesTableOrderingComposer,
      $$BabyMilestonesTableAnnotationComposer,
      $$BabyMilestonesTableCreateCompanionBuilder,
      $$BabyMilestonesTableUpdateCompanionBuilder,
      (BabyMilestone, $$BabyMilestonesTableReferences),
      BabyMilestone,
      PrefetchHooks Function({bool babyId, bool milestoneId})
    >;
typedef $$MonthlyInfosTableCreateCompanionBuilder =
    MonthlyInfosCompanion Function({
      Value<int> id,
      required int monthAge,
      required String description,
      Value<String?> foodAdvice,
    });
typedef $$MonthlyInfosTableUpdateCompanionBuilder =
    MonthlyInfosCompanion Function({
      Value<int> id,
      Value<int> monthAge,
      Value<String> description,
      Value<String?> foodAdvice,
    });

class $$MonthlyInfosTableFilterComposer
    extends Composer<_$AppDatabase, $MonthlyInfosTable> {
  $$MonthlyInfosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get monthAge => $composableBuilder(
    column: $table.monthAge,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodAdvice => $composableBuilder(
    column: $table.foodAdvice,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MonthlyInfosTableOrderingComposer
    extends Composer<_$AppDatabase, $MonthlyInfosTable> {
  $$MonthlyInfosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get monthAge => $composableBuilder(
    column: $table.monthAge,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodAdvice => $composableBuilder(
    column: $table.foodAdvice,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MonthlyInfosTableAnnotationComposer
    extends Composer<_$AppDatabase, $MonthlyInfosTable> {
  $$MonthlyInfosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get monthAge =>
      $composableBuilder(column: $table.monthAge, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get foodAdvice => $composableBuilder(
    column: $table.foodAdvice,
    builder: (column) => column,
  );
}

class $$MonthlyInfosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MonthlyInfosTable,
          MonthlyInfo,
          $$MonthlyInfosTableFilterComposer,
          $$MonthlyInfosTableOrderingComposer,
          $$MonthlyInfosTableAnnotationComposer,
          $$MonthlyInfosTableCreateCompanionBuilder,
          $$MonthlyInfosTableUpdateCompanionBuilder,
          (
            MonthlyInfo,
            BaseReferences<_$AppDatabase, $MonthlyInfosTable, MonthlyInfo>,
          ),
          MonthlyInfo,
          PrefetchHooks Function()
        > {
  $$MonthlyInfosTableTableManager(_$AppDatabase db, $MonthlyInfosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MonthlyInfosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MonthlyInfosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MonthlyInfosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> monthAge = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String?> foodAdvice = const Value.absent(),
              }) => MonthlyInfosCompanion(
                id: id,
                monthAge: monthAge,
                description: description,
                foodAdvice: foodAdvice,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int monthAge,
                required String description,
                Value<String?> foodAdvice = const Value.absent(),
              }) => MonthlyInfosCompanion.insert(
                id: id,
                monthAge: monthAge,
                description: description,
                foodAdvice: foodAdvice,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MonthlyInfosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MonthlyInfosTable,
      MonthlyInfo,
      $$MonthlyInfosTableFilterComposer,
      $$MonthlyInfosTableOrderingComposer,
      $$MonthlyInfosTableAnnotationComposer,
      $$MonthlyInfosTableCreateCompanionBuilder,
      $$MonthlyInfosTableUpdateCompanionBuilder,
      (
        MonthlyInfo,
        BaseReferences<_$AppDatabase, $MonthlyInfosTable, MonthlyInfo>,
      ),
      MonthlyInfo,
      PrefetchHooks Function()
    >;
typedef $$BabyPhotosTableCreateCompanionBuilder =
    BabyPhotosCompanion Function({
      Value<int> id,
      required int babyId,
      required String photoPath,
      Value<String?> caption,
      required DateTime dateTaken,
      Value<bool> isSynced,
    });
typedef $$BabyPhotosTableUpdateCompanionBuilder =
    BabyPhotosCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<String> photoPath,
      Value<String?> caption,
      Value<DateTime> dateTaken,
      Value<bool> isSynced,
    });

final class $$BabyPhotosTableReferences
    extends BaseReferences<_$AppDatabase, $BabyPhotosTable, BabyPhoto> {
  $$BabyPhotosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.babyPhotos.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BabyPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $BabyPhotosTable> {
  $$BabyPhotosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dateTaken => $composableBuilder(
    column: $table.dateTaken,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $BabyPhotosTable> {
  $$BabyPhotosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get photoPath => $composableBuilder(
    column: $table.photoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dateTaken => $composableBuilder(
    column: $table.dateTaken,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $BabyPhotosTable> {
  $$BabyPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get photoPath =>
      $composableBuilder(column: $table.photoPath, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<DateTime> get dateTaken =>
      $composableBuilder(column: $table.dateTaken, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BabyPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BabyPhotosTable,
          BabyPhoto,
          $$BabyPhotosTableFilterComposer,
          $$BabyPhotosTableOrderingComposer,
          $$BabyPhotosTableAnnotationComposer,
          $$BabyPhotosTableCreateCompanionBuilder,
          $$BabyPhotosTableUpdateCompanionBuilder,
          (BabyPhoto, $$BabyPhotosTableReferences),
          BabyPhoto,
          PrefetchHooks Function({bool babyId})
        > {
  $$BabyPhotosTableTableManager(_$AppDatabase db, $BabyPhotosTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BabyPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BabyPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BabyPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<String> photoPath = const Value.absent(),
                Value<String?> caption = const Value.absent(),
                Value<DateTime> dateTaken = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => BabyPhotosCompanion(
                id: id,
                babyId: babyId,
                photoPath: photoPath,
                caption: caption,
                dateTaken: dateTaken,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required String photoPath,
                Value<String?> caption = const Value.absent(),
                required DateTime dateTaken,
                Value<bool> isSynced = const Value.absent(),
              }) => BabyPhotosCompanion.insert(
                id: id,
                babyId: babyId,
                photoPath: photoPath,
                caption: caption,
                dateTaken: dateTaken,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$BabyPhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$BabyPhotosTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$BabyPhotosTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BabyPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BabyPhotosTable,
      BabyPhoto,
      $$BabyPhotosTableFilterComposer,
      $$BabyPhotosTableOrderingComposer,
      $$BabyPhotosTableAnnotationComposer,
      $$BabyPhotosTableCreateCompanionBuilder,
      $$BabyPhotosTableUpdateCompanionBuilder,
      (BabyPhoto, $$BabyPhotosTableReferences),
      BabyPhoto,
      PrefetchHooks Function({bool babyId})
    >;
typedef $$FeedingsTableCreateCompanionBuilder =
    FeedingsCompanion Function({
      Value<int> id,
      required int babyId,
      required String type,
      Value<String?> side,
      Value<double?> quantity,
      required DateTime startTime,
      Value<DateTime?> endTime,
      Value<String?> notes,
      Value<bool> isSynced,
    });
typedef $$FeedingsTableUpdateCompanionBuilder =
    FeedingsCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<String> type,
      Value<String?> side,
      Value<double?> quantity,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<String?> notes,
      Value<bool> isSynced,
    });

final class $$FeedingsTableReferences
    extends BaseReferences<_$AppDatabase, $FeedingsTable, Feeding> {
  $$FeedingsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.feedings.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FeedingsTableFilterComposer
    extends Composer<_$AppDatabase, $FeedingsTable> {
  $$FeedingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingsTableOrderingComposer
    extends Composer<_$AppDatabase, $FeedingsTable> {
  $$FeedingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get side => $composableBuilder(
    column: $table.side,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FeedingsTable> {
  $$FeedingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get side =>
      $composableBuilder(column: $table.side, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FeedingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FeedingsTable,
          Feeding,
          $$FeedingsTableFilterComposer,
          $$FeedingsTableOrderingComposer,
          $$FeedingsTableAnnotationComposer,
          $$FeedingsTableCreateCompanionBuilder,
          $$FeedingsTableUpdateCompanionBuilder,
          (Feeding, $$FeedingsTableReferences),
          Feeding,
          PrefetchHooks Function({bool babyId})
        > {
  $$FeedingsTableTableManager(_$AppDatabase db, $FeedingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FeedingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FeedingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FeedingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> side = const Value.absent(),
                Value<double?> quantity = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => FeedingsCompanion(
                id: id,
                babyId: babyId,
                type: type,
                side: side,
                quantity: quantity,
                startTime: startTime,
                endTime: endTime,
                notes: notes,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required String type,
                Value<String?> side = const Value.absent(),
                Value<double?> quantity = const Value.absent(),
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => FeedingsCompanion.insert(
                id: id,
                babyId: babyId,
                type: type,
                side: side,
                quantity: quantity,
                startTime: startTime,
                endTime: endTime,
                notes: notes,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FeedingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$FeedingsTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$FeedingsTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FeedingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FeedingsTable,
      Feeding,
      $$FeedingsTableFilterComposer,
      $$FeedingsTableOrderingComposer,
      $$FeedingsTableAnnotationComposer,
      $$FeedingsTableCreateCompanionBuilder,
      $$FeedingsTableUpdateCompanionBuilder,
      (Feeding, $$FeedingsTableReferences),
      Feeding,
      PrefetchHooks Function({bool babyId})
    >;
typedef $$SleepRecordsTableCreateCompanionBuilder =
    SleepRecordsCompanion Function({
      Value<int> id,
      required int babyId,
      required DateTime startTime,
      Value<DateTime?> endTime,
      Value<String?> notes,
      Value<bool> isSynced,
    });
typedef $$SleepRecordsTableUpdateCompanionBuilder =
    SleepRecordsCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<DateTime> startTime,
      Value<DateTime?> endTime,
      Value<String?> notes,
      Value<bool> isSynced,
    });

final class $$SleepRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $SleepRecordsTable, SleepRecord> {
  $$SleepRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.sleepRecords.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SleepRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startTime => $composableBuilder(
    column: $table.startTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endTime => $composableBuilder(
    column: $table.endTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get startTime =>
      $composableBuilder(column: $table.startTime, builder: (column) => column);

  GeneratedColumn<DateTime> get endTime =>
      $composableBuilder(column: $table.endTime, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepRecordsTable,
          SleepRecord,
          $$SleepRecordsTableFilterComposer,
          $$SleepRecordsTableOrderingComposer,
          $$SleepRecordsTableAnnotationComposer,
          $$SleepRecordsTableCreateCompanionBuilder,
          $$SleepRecordsTableUpdateCompanionBuilder,
          (SleepRecord, $$SleepRecordsTableReferences),
          SleepRecord,
          PrefetchHooks Function({bool babyId})
        > {
  $$SleepRecordsTableTableManager(_$AppDatabase db, $SleepRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<DateTime> startTime = const Value.absent(),
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => SleepRecordsCompanion(
                id: id,
                babyId: babyId,
                startTime: startTime,
                endTime: endTime,
                notes: notes,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required DateTime startTime,
                Value<DateTime?> endTime = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => SleepRecordsCompanion.insert(
                id: id,
                babyId: babyId,
                startTime: startTime,
                endTime: endTime,
                notes: notes,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SleepRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$SleepRecordsTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$SleepRecordsTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SleepRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepRecordsTable,
      SleepRecord,
      $$SleepRecordsTableFilterComposer,
      $$SleepRecordsTableOrderingComposer,
      $$SleepRecordsTableAnnotationComposer,
      $$SleepRecordsTableCreateCompanionBuilder,
      $$SleepRecordsTableUpdateCompanionBuilder,
      (SleepRecord, $$SleepRecordsTableReferences),
      SleepRecord,
      PrefetchHooks Function({bool babyId})
    >;
typedef $$DiaperChangesTableCreateCompanionBuilder =
    DiaperChangesCompanion Function({
      Value<int> id,
      required int babyId,
      required DateTime time,
      required String type,
      Value<String?> texture,
      Value<String?> color,
      Value<String?> notes,
      Value<bool> isSynced,
    });
typedef $$DiaperChangesTableUpdateCompanionBuilder =
    DiaperChangesCompanion Function({
      Value<int> id,
      Value<int> babyId,
      Value<DateTime> time,
      Value<String> type,
      Value<String?> texture,
      Value<String?> color,
      Value<String?> notes,
      Value<bool> isSynced,
    });

final class $$DiaperChangesTableReferences
    extends BaseReferences<_$AppDatabase, $DiaperChangesTable, DiaperChange> {
  $$DiaperChangesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $BabiesTable _babyIdTable(_$AppDatabase db) => db.babies.createAlias(
    $_aliasNameGenerator(db.diaperChanges.babyId, db.babies.id),
  );

  $$BabiesTableProcessedTableManager get babyId {
    final $_column = $_itemColumn<int>('baby_id')!;

    final manager = $$BabiesTableTableManager(
      $_db,
      $_db.babies,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_babyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DiaperChangesTableFilterComposer
    extends Composer<_$AppDatabase, $DiaperChangesTable> {
  $$DiaperChangesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get texture => $composableBuilder(
    column: $table.texture,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );

  $$BabiesTableFilterComposer get babyId {
    final $$BabiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableFilterComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaperChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $DiaperChangesTable> {
  $$DiaperChangesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get time => $composableBuilder(
    column: $table.time,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get texture => $composableBuilder(
    column: $table.texture,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );

  $$BabiesTableOrderingComposer get babyId {
    final $$BabiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableOrderingComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaperChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiaperChangesTable> {
  $$DiaperChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get time =>
      $composableBuilder(column: $table.time, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get texture =>
      $composableBuilder(column: $table.texture, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);

  $$BabiesTableAnnotationComposer get babyId {
    final $$BabiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.babyId,
      referencedTable: $db.babies,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BabiesTableAnnotationComposer(
            $db: $db,
            $table: $db.babies,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiaperChangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiaperChangesTable,
          DiaperChange,
          $$DiaperChangesTableFilterComposer,
          $$DiaperChangesTableOrderingComposer,
          $$DiaperChangesTableAnnotationComposer,
          $$DiaperChangesTableCreateCompanionBuilder,
          $$DiaperChangesTableUpdateCompanionBuilder,
          (DiaperChange, $$DiaperChangesTableReferences),
          DiaperChange,
          PrefetchHooks Function({bool babyId})
        > {
  $$DiaperChangesTableTableManager(_$AppDatabase db, $DiaperChangesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiaperChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiaperChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiaperChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> babyId = const Value.absent(),
                Value<DateTime> time = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> texture = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => DiaperChangesCompanion(
                id: id,
                babyId: babyId,
                time: time,
                type: type,
                texture: texture,
                color: color,
                notes: notes,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int babyId,
                required DateTime time,
                required String type,
                Value<String?> texture = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => DiaperChangesCompanion.insert(
                id: id,
                babyId: babyId,
                time: time,
                type: type,
                texture: texture,
                color: color,
                notes: notes,
                isSynced: isSynced,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$DiaperChangesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({babyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (babyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.babyId,
                                referencedTable: $$DiaperChangesTableReferences
                                    ._babyIdTable(db),
                                referencedColumn: $$DiaperChangesTableReferences
                                    ._babyIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DiaperChangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiaperChangesTable,
      DiaperChange,
      $$DiaperChangesTableFilterComposer,
      $$DiaperChangesTableOrderingComposer,
      $$DiaperChangesTableAnnotationComposer,
      $$DiaperChangesTableCreateCompanionBuilder,
      $$DiaperChangesTableUpdateCompanionBuilder,
      (DiaperChange, $$DiaperChangesTableReferences),
      DiaperChange,
      PrefetchHooks Function({bool babyId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BabiesTableTableManager get babies =>
      $$BabiesTableTableManager(_db, _db.babies);
  $$GrowthRecordsTableTableManager get growthRecords =>
      $$GrowthRecordsTableTableManager(_db, _db.growthRecords);
  $$VaccinesTableTableManager get vaccines =>
      $$VaccinesTableTableManager(_db, _db.vaccines);
  $$VaccinationsTableTableManager get vaccinations =>
      $$VaccinationsTableTableManager(_db, _db.vaccinations);
  $$AppointmentsTableTableManager get appointments =>
      $$AppointmentsTableTableManager(_db, _db.appointments);
  $$MilestonesTableTableManager get milestones =>
      $$MilestonesTableTableManager(_db, _db.milestones);
  $$BabyMilestonesTableTableManager get babyMilestones =>
      $$BabyMilestonesTableTableManager(_db, _db.babyMilestones);
  $$MonthlyInfosTableTableManager get monthlyInfos =>
      $$MonthlyInfosTableTableManager(_db, _db.monthlyInfos);
  $$BabyPhotosTableTableManager get babyPhotos =>
      $$BabyPhotosTableTableManager(_db, _db.babyPhotos);
  $$FeedingsTableTableManager get feedings =>
      $$FeedingsTableTableManager(_db, _db.feedings);
  $$SleepRecordsTableTableManager get sleepRecords =>
      $$SleepRecordsTableTableManager(_db, _db.sleepRecords);
  $$DiaperChangesTableTableManager get diaperChanges =>
      $$DiaperChangesTableTableManager(_db, _db.diaperChanges);
}
