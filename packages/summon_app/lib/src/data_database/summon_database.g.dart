// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summon_database.dart';

// ignore_for_file: type=lint
class $ApplicationTableTable extends ApplicationTable
    with TableInfo<$ApplicationTableTable, ApplicationEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ApplicationTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _pathMeta = const VerificationMeta('path');
  @override
  late final GeneratedColumn<String> path = GeneratedColumn<String>(
    'path',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bundleIdMeta = const VerificationMeta(
    'bundleId',
  );
  @override
  late final GeneratedColumn<String> bundleId = GeneratedColumn<String>(
    'bundle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, path, bundleId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'application_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ApplicationEntity> instance, {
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
    if (data.containsKey('path')) {
      context.handle(
        _pathMeta,
        path.isAcceptableOrUnknown(data['path']!, _pathMeta),
      );
    } else if (isInserting) {
      context.missing(_pathMeta);
    }
    if (data.containsKey('bundle_id')) {
      context.handle(
        _bundleIdMeta,
        bundleId.isAcceptableOrUnknown(data['bundle_id']!, _bundleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bundleIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ApplicationEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ApplicationEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      path: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}path'],
      )!,
      bundleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bundle_id'],
      )!,
    );
  }

  @override
  $ApplicationTableTable createAlias(String alias) {
    return $ApplicationTableTable(attachedDatabase, alias);
  }
}

class ApplicationEntity extends DataClass
    implements Insertable<ApplicationEntity> {
  final int id;
  final String name;
  final String path;
  final String bundleId;
  const ApplicationEntity({
    required this.id,
    required this.name,
    required this.path,
    required this.bundleId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['path'] = Variable<String>(path);
    map['bundle_id'] = Variable<String>(bundleId);
    return map;
  }

  ApplicationTableCompanion toCompanion(bool nullToAbsent) {
    return ApplicationTableCompanion(
      id: Value(id),
      name: Value(name),
      path: Value(path),
      bundleId: Value(bundleId),
    );
  }

  factory ApplicationEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ApplicationEntity(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      path: serializer.fromJson<String>(json['path']),
      bundleId: serializer.fromJson<String>(json['bundleId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'path': serializer.toJson<String>(path),
      'bundleId': serializer.toJson<String>(bundleId),
    };
  }

  ApplicationEntity copyWith({
    int? id,
    String? name,
    String? path,
    String? bundleId,
  }) => ApplicationEntity(
    id: id ?? this.id,
    name: name ?? this.name,
    path: path ?? this.path,
    bundleId: bundleId ?? this.bundleId,
  );
  ApplicationEntity copyWithCompanion(ApplicationTableCompanion data) {
    return ApplicationEntity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      path: data.path.present ? data.path.value : this.path,
      bundleId: data.bundleId.present ? data.bundleId.value : this.bundleId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ApplicationEntity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('path: $path, ')
          ..write('bundleId: $bundleId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, path, bundleId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ApplicationEntity &&
          other.id == this.id &&
          other.name == this.name &&
          other.path == this.path &&
          other.bundleId == this.bundleId);
}

class ApplicationTableCompanion extends UpdateCompanion<ApplicationEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> path;
  final Value<String> bundleId;
  const ApplicationTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.path = const Value.absent(),
    this.bundleId = const Value.absent(),
  });
  ApplicationTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String path,
    required String bundleId,
  }) : name = Value(name),
       path = Value(path),
       bundleId = Value(bundleId);
  static Insertable<ApplicationEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? path,
    Expression<String>? bundleId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (path != null) 'path': path,
      if (bundleId != null) 'bundle_id': bundleId,
    });
  }

  ApplicationTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? path,
    Value<String>? bundleId,
  }) {
    return ApplicationTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      bundleId: bundleId ?? this.bundleId,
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
    if (path.present) {
      map['path'] = Variable<String>(path.value);
    }
    if (bundleId.present) {
      map['bundle_id'] = Variable<String>(bundleId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ApplicationTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('path: $path, ')
          ..write('bundleId: $bundleId')
          ..write(')'))
        .toString();
  }
}

class $ShortcutTableTable extends ShortcutTable
    with TableInfo<$ShortcutTableTable, ShortcutEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShortcutTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shortcutLetterMeta = const VerificationMeta(
    'shortcutLetter',
  );
  @override
  late final GeneratedColumn<String> shortcutLetter = GeneratedColumn<String>(
    'shortcut_letter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shortcutIsCmdMeta = const VerificationMeta(
    'shortcutIsCmd',
  );
  @override
  late final GeneratedColumn<bool> shortcutIsCmd = GeneratedColumn<bool>(
    'shortcut_is_cmd',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shortcut_is_cmd" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shortcutIsShiftMeta = const VerificationMeta(
    'shortcutIsShift',
  );
  @override
  late final GeneratedColumn<bool> shortcutIsShift = GeneratedColumn<bool>(
    'shortcut_is_shift',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shortcut_is_shift" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shortcutIsCtrlMeta = const VerificationMeta(
    'shortcutIsCtrl',
  );
  @override
  late final GeneratedColumn<bool> shortcutIsCtrl = GeneratedColumn<bool>(
    'shortcut_is_ctrl',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shortcut_is_ctrl" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shortcutIsOptionMeta = const VerificationMeta(
    'shortcutIsOption',
  );
  @override
  late final GeneratedColumn<bool> shortcutIsOption = GeneratedColumn<bool>(
    'shortcut_is_option',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shortcut_is_option" IN (0, 1))',
    ),
  );
  static const VerificationMeta _applicationIdMeta = const VerificationMeta(
    'applicationId',
  );
  @override
  late final GeneratedColumn<int> applicationId = GeneratedColumn<int>(
    'application_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES application_table (id)',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    isActive,
    shortcutLetter,
    shortcutIsCmd,
    shortcutIsShift,
    shortcutIsCtrl,
    shortcutIsOption,
    applicationId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shortcut_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShortcutEntity> instance, {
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
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    if (data.containsKey('shortcut_letter')) {
      context.handle(
        _shortcutLetterMeta,
        shortcutLetter.isAcceptableOrUnknown(
          data['shortcut_letter']!,
          _shortcutLetterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortcutLetterMeta);
    }
    if (data.containsKey('shortcut_is_cmd')) {
      context.handle(
        _shortcutIsCmdMeta,
        shortcutIsCmd.isAcceptableOrUnknown(
          data['shortcut_is_cmd']!,
          _shortcutIsCmdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortcutIsCmdMeta);
    }
    if (data.containsKey('shortcut_is_shift')) {
      context.handle(
        _shortcutIsShiftMeta,
        shortcutIsShift.isAcceptableOrUnknown(
          data['shortcut_is_shift']!,
          _shortcutIsShiftMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortcutIsShiftMeta);
    }
    if (data.containsKey('shortcut_is_ctrl')) {
      context.handle(
        _shortcutIsCtrlMeta,
        shortcutIsCtrl.isAcceptableOrUnknown(
          data['shortcut_is_ctrl']!,
          _shortcutIsCtrlMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortcutIsCtrlMeta);
    }
    if (data.containsKey('shortcut_is_option')) {
      context.handle(
        _shortcutIsOptionMeta,
        shortcutIsOption.isAcceptableOrUnknown(
          data['shortcut_is_option']!,
          _shortcutIsOptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shortcutIsOptionMeta);
    }
    if (data.containsKey('application_id')) {
      context.handle(
        _applicationIdMeta,
        applicationId.isAcceptableOrUnknown(
          data['application_id']!,
          _applicationIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShortcutEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShortcutEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      shortcutLetter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shortcut_letter'],
      )!,
      shortcutIsCmd: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shortcut_is_cmd'],
      )!,
      shortcutIsShift: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shortcut_is_shift'],
      )!,
      shortcutIsCtrl: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shortcut_is_ctrl'],
      )!,
      shortcutIsOption: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shortcut_is_option'],
      )!,
      applicationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}application_id'],
      )!,
    );
  }

  @override
  $ShortcutTableTable createAlias(String alias) {
    return $ShortcutTableTable(attachedDatabase, alias);
  }
}

class ShortcutEntity extends DataClass implements Insertable<ShortcutEntity> {
  final int id;
  final String name;
  final bool isActive;
  final String shortcutLetter;
  final bool shortcutIsCmd;
  final bool shortcutIsShift;
  final bool shortcutIsCtrl;
  final bool shortcutIsOption;
  final int applicationId;
  const ShortcutEntity({
    required this.id,
    required this.name,
    required this.isActive,
    required this.shortcutLetter,
    required this.shortcutIsCmd,
    required this.shortcutIsShift,
    required this.shortcutIsCtrl,
    required this.shortcutIsOption,
    required this.applicationId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['is_active'] = Variable<bool>(isActive);
    map['shortcut_letter'] = Variable<String>(shortcutLetter);
    map['shortcut_is_cmd'] = Variable<bool>(shortcutIsCmd);
    map['shortcut_is_shift'] = Variable<bool>(shortcutIsShift);
    map['shortcut_is_ctrl'] = Variable<bool>(shortcutIsCtrl);
    map['shortcut_is_option'] = Variable<bool>(shortcutIsOption);
    map['application_id'] = Variable<int>(applicationId);
    return map;
  }

  ShortcutTableCompanion toCompanion(bool nullToAbsent) {
    return ShortcutTableCompanion(
      id: Value(id),
      name: Value(name),
      isActive: Value(isActive),
      shortcutLetter: Value(shortcutLetter),
      shortcutIsCmd: Value(shortcutIsCmd),
      shortcutIsShift: Value(shortcutIsShift),
      shortcutIsCtrl: Value(shortcutIsCtrl),
      shortcutIsOption: Value(shortcutIsOption),
      applicationId: Value(applicationId),
    );
  }

  factory ShortcutEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShortcutEntity(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      shortcutLetter: serializer.fromJson<String>(json['shortcutLetter']),
      shortcutIsCmd: serializer.fromJson<bool>(json['shortcutIsCmd']),
      shortcutIsShift: serializer.fromJson<bool>(json['shortcutIsShift']),
      shortcutIsCtrl: serializer.fromJson<bool>(json['shortcutIsCtrl']),
      shortcutIsOption: serializer.fromJson<bool>(json['shortcutIsOption']),
      applicationId: serializer.fromJson<int>(json['applicationId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'isActive': serializer.toJson<bool>(isActive),
      'shortcutLetter': serializer.toJson<String>(shortcutLetter),
      'shortcutIsCmd': serializer.toJson<bool>(shortcutIsCmd),
      'shortcutIsShift': serializer.toJson<bool>(shortcutIsShift),
      'shortcutIsCtrl': serializer.toJson<bool>(shortcutIsCtrl),
      'shortcutIsOption': serializer.toJson<bool>(shortcutIsOption),
      'applicationId': serializer.toJson<int>(applicationId),
    };
  }

  ShortcutEntity copyWith({
    int? id,
    String? name,
    bool? isActive,
    String? shortcutLetter,
    bool? shortcutIsCmd,
    bool? shortcutIsShift,
    bool? shortcutIsCtrl,
    bool? shortcutIsOption,
    int? applicationId,
  }) => ShortcutEntity(
    id: id ?? this.id,
    name: name ?? this.name,
    isActive: isActive ?? this.isActive,
    shortcutLetter: shortcutLetter ?? this.shortcutLetter,
    shortcutIsCmd: shortcutIsCmd ?? this.shortcutIsCmd,
    shortcutIsShift: shortcutIsShift ?? this.shortcutIsShift,
    shortcutIsCtrl: shortcutIsCtrl ?? this.shortcutIsCtrl,
    shortcutIsOption: shortcutIsOption ?? this.shortcutIsOption,
    applicationId: applicationId ?? this.applicationId,
  );
  ShortcutEntity copyWithCompanion(ShortcutTableCompanion data) {
    return ShortcutEntity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      shortcutLetter: data.shortcutLetter.present
          ? data.shortcutLetter.value
          : this.shortcutLetter,
      shortcutIsCmd: data.shortcutIsCmd.present
          ? data.shortcutIsCmd.value
          : this.shortcutIsCmd,
      shortcutIsShift: data.shortcutIsShift.present
          ? data.shortcutIsShift.value
          : this.shortcutIsShift,
      shortcutIsCtrl: data.shortcutIsCtrl.present
          ? data.shortcutIsCtrl.value
          : this.shortcutIsCtrl,
      shortcutIsOption: data.shortcutIsOption.present
          ? data.shortcutIsOption.value
          : this.shortcutIsOption,
      applicationId: data.applicationId.present
          ? data.applicationId.value
          : this.applicationId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShortcutEntity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('shortcutLetter: $shortcutLetter, ')
          ..write('shortcutIsCmd: $shortcutIsCmd, ')
          ..write('shortcutIsShift: $shortcutIsShift, ')
          ..write('shortcutIsCtrl: $shortcutIsCtrl, ')
          ..write('shortcutIsOption: $shortcutIsOption, ')
          ..write('applicationId: $applicationId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    isActive,
    shortcutLetter,
    shortcutIsCmd,
    shortcutIsShift,
    shortcutIsCtrl,
    shortcutIsOption,
    applicationId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShortcutEntity &&
          other.id == this.id &&
          other.name == this.name &&
          other.isActive == this.isActive &&
          other.shortcutLetter == this.shortcutLetter &&
          other.shortcutIsCmd == this.shortcutIsCmd &&
          other.shortcutIsShift == this.shortcutIsShift &&
          other.shortcutIsCtrl == this.shortcutIsCtrl &&
          other.shortcutIsOption == this.shortcutIsOption &&
          other.applicationId == this.applicationId);
}

class ShortcutTableCompanion extends UpdateCompanion<ShortcutEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<bool> isActive;
  final Value<String> shortcutLetter;
  final Value<bool> shortcutIsCmd;
  final Value<bool> shortcutIsShift;
  final Value<bool> shortcutIsCtrl;
  final Value<bool> shortcutIsOption;
  final Value<int> applicationId;
  const ShortcutTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.isActive = const Value.absent(),
    this.shortcutLetter = const Value.absent(),
    this.shortcutIsCmd = const Value.absent(),
    this.shortcutIsShift = const Value.absent(),
    this.shortcutIsCtrl = const Value.absent(),
    this.shortcutIsOption = const Value.absent(),
    this.applicationId = const Value.absent(),
  });
  ShortcutTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required bool isActive,
    required String shortcutLetter,
    required bool shortcutIsCmd,
    required bool shortcutIsShift,
    required bool shortcutIsCtrl,
    required bool shortcutIsOption,
    required int applicationId,
  }) : name = Value(name),
       isActive = Value(isActive),
       shortcutLetter = Value(shortcutLetter),
       shortcutIsCmd = Value(shortcutIsCmd),
       shortcutIsShift = Value(shortcutIsShift),
       shortcutIsCtrl = Value(shortcutIsCtrl),
       shortcutIsOption = Value(shortcutIsOption),
       applicationId = Value(applicationId);
  static Insertable<ShortcutEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<bool>? isActive,
    Expression<String>? shortcutLetter,
    Expression<bool>? shortcutIsCmd,
    Expression<bool>? shortcutIsShift,
    Expression<bool>? shortcutIsCtrl,
    Expression<bool>? shortcutIsOption,
    Expression<int>? applicationId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (isActive != null) 'is_active': isActive,
      if (shortcutLetter != null) 'shortcut_letter': shortcutLetter,
      if (shortcutIsCmd != null) 'shortcut_is_cmd': shortcutIsCmd,
      if (shortcutIsShift != null) 'shortcut_is_shift': shortcutIsShift,
      if (shortcutIsCtrl != null) 'shortcut_is_ctrl': shortcutIsCtrl,
      if (shortcutIsOption != null) 'shortcut_is_option': shortcutIsOption,
      if (applicationId != null) 'application_id': applicationId,
    });
  }

  ShortcutTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<bool>? isActive,
    Value<String>? shortcutLetter,
    Value<bool>? shortcutIsCmd,
    Value<bool>? shortcutIsShift,
    Value<bool>? shortcutIsCtrl,
    Value<bool>? shortcutIsOption,
    Value<int>? applicationId,
  }) {
    return ShortcutTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      isActive: isActive ?? this.isActive,
      shortcutLetter: shortcutLetter ?? this.shortcutLetter,
      shortcutIsCmd: shortcutIsCmd ?? this.shortcutIsCmd,
      shortcutIsShift: shortcutIsShift ?? this.shortcutIsShift,
      shortcutIsCtrl: shortcutIsCtrl ?? this.shortcutIsCtrl,
      shortcutIsOption: shortcutIsOption ?? this.shortcutIsOption,
      applicationId: applicationId ?? this.applicationId,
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
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (shortcutLetter.present) {
      map['shortcut_letter'] = Variable<String>(shortcutLetter.value);
    }
    if (shortcutIsCmd.present) {
      map['shortcut_is_cmd'] = Variable<bool>(shortcutIsCmd.value);
    }
    if (shortcutIsShift.present) {
      map['shortcut_is_shift'] = Variable<bool>(shortcutIsShift.value);
    }
    if (shortcutIsCtrl.present) {
      map['shortcut_is_ctrl'] = Variable<bool>(shortcutIsCtrl.value);
    }
    if (shortcutIsOption.present) {
      map['shortcut_is_option'] = Variable<bool>(shortcutIsOption.value);
    }
    if (applicationId.present) {
      map['application_id'] = Variable<int>(applicationId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShortcutTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('isActive: $isActive, ')
          ..write('shortcutLetter: $shortcutLetter, ')
          ..write('shortcutIsCmd: $shortcutIsCmd, ')
          ..write('shortcutIsShift: $shortcutIsShift, ')
          ..write('shortcutIsCtrl: $shortcutIsCtrl, ')
          ..write('shortcutIsOption: $shortcutIsOption, ')
          ..write('applicationId: $applicationId')
          ..write(')'))
        .toString();
  }
}

class $AppActivityTableTable extends AppActivityTable
    with TableInfo<$AppActivityTableTable, AppActivityEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppActivityTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [id, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_activity_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppActivityEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    } else if (isInserting) {
      context.missing(_isActiveMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppActivityEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppActivityEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $AppActivityTableTable createAlias(String alias) {
    return $AppActivityTableTable(attachedDatabase, alias);
  }
}

class AppActivityEntity extends DataClass
    implements Insertable<AppActivityEntity> {
  final int id;
  final bool isActive;
  const AppActivityEntity({required this.id, required this.isActive});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  AppActivityTableCompanion toCompanion(bool nullToAbsent) {
    return AppActivityTableCompanion(id: Value(id), isActive: Value(isActive));
  }

  factory AppActivityEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppActivityEntity(
      id: serializer.fromJson<int>(json['id']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  AppActivityEntity copyWith({int? id, bool? isActive}) =>
      AppActivityEntity(id: id ?? this.id, isActive: isActive ?? this.isActive);
  AppActivityEntity copyWithCompanion(AppActivityTableCompanion data) {
    return AppActivityEntity(
      id: data.id.present ? data.id.value : this.id,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppActivityEntity(')
          ..write('id: $id, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppActivityEntity &&
          other.id == this.id &&
          other.isActive == this.isActive);
}

class AppActivityTableCompanion extends UpdateCompanion<AppActivityEntity> {
  final Value<int> id;
  final Value<bool> isActive;
  const AppActivityTableCompanion({
    this.id = const Value.absent(),
    this.isActive = const Value.absent(),
  });
  AppActivityTableCompanion.insert({
    this.id = const Value.absent(),
    required bool isActive,
  }) : isActive = Value(isActive);
  static Insertable<AppActivityEntity> custom({
    Expression<int>? id,
    Expression<bool>? isActive,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (isActive != null) 'is_active': isActive,
    });
  }

  AppActivityTableCompanion copyWith({Value<int>? id, Value<bool>? isActive}) {
    return AppActivityTableCompanion(
      id: id ?? this.id,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppActivityTableCompanion(')
          ..write('id: $id, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }
}

abstract class _$SummonDatabase extends GeneratedDatabase {
  _$SummonDatabase(QueryExecutor e) : super(e);
  $SummonDatabaseManager get managers => $SummonDatabaseManager(this);
  late final $ApplicationTableTable applicationTable = $ApplicationTableTable(
    this,
  );
  late final $ShortcutTableTable shortcutTable = $ShortcutTableTable(this);
  late final $AppActivityTableTable appActivityTable = $AppActivityTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    applicationTable,
    shortcutTable,
    appActivityTable,
  ];
}

typedef $$ApplicationTableTableCreateCompanionBuilder =
    ApplicationTableCompanion Function({
      Value<int> id,
      required String name,
      required String path,
      required String bundleId,
    });
typedef $$ApplicationTableTableUpdateCompanionBuilder =
    ApplicationTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> path,
      Value<String> bundleId,
    });

final class $$ApplicationTableTableReferences
    extends
        BaseReferences<
          _$SummonDatabase,
          $ApplicationTableTable,
          ApplicationEntity
        > {
  $$ApplicationTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$ShortcutTableTable, List<ShortcutEntity>>
  _shortcutTableRefsTable(_$SummonDatabase db) => MultiTypedResultKey.fromTable(
    db.shortcutTable,
    aliasName: 'application_table__id__shortcut_table__application_id',
  );

  $$ShortcutTableTableProcessedTableManager get shortcutTableRefs {
    final manager = $$ShortcutTableTableTableManager(
      $_db,
      $_db.shortcutTable,
    ).filter((f) => f.applicationId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_shortcutTableRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ApplicationTableTableFilterComposer
    extends Composer<_$SummonDatabase, $ApplicationTableTable> {
  $$ApplicationTableTableFilterComposer({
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

  ColumnFilters<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bundleId => $composableBuilder(
    column: $table.bundleId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> shortcutTableRefs(
    Expression<bool> Function($$ShortcutTableTableFilterComposer f) f,
  ) {
    final $$ShortcutTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shortcutTable,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShortcutTableTableFilterComposer(
            $db: $db,
            $table: $db.shortcutTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApplicationTableTableOrderingComposer
    extends Composer<_$SummonDatabase, $ApplicationTableTable> {
  $$ApplicationTableTableOrderingComposer({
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

  ColumnOrderings<String> get path => $composableBuilder(
    column: $table.path,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bundleId => $composableBuilder(
    column: $table.bundleId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ApplicationTableTableAnnotationComposer
    extends Composer<_$SummonDatabase, $ApplicationTableTable> {
  $$ApplicationTableTableAnnotationComposer({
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

  GeneratedColumn<String> get path =>
      $composableBuilder(column: $table.path, builder: (column) => column);

  GeneratedColumn<String> get bundleId =>
      $composableBuilder(column: $table.bundleId, builder: (column) => column);

  Expression<T> shortcutTableRefs<T extends Object>(
    Expression<T> Function($$ShortcutTableTableAnnotationComposer a) f,
  ) {
    final $$ShortcutTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.shortcutTable,
      getReferencedColumn: (t) => t.applicationId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShortcutTableTableAnnotationComposer(
            $db: $db,
            $table: $db.shortcutTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ApplicationTableTableTableManager
    extends
        RootTableManager<
          _$SummonDatabase,
          $ApplicationTableTable,
          ApplicationEntity,
          $$ApplicationTableTableFilterComposer,
          $$ApplicationTableTableOrderingComposer,
          $$ApplicationTableTableAnnotationComposer,
          $$ApplicationTableTableCreateCompanionBuilder,
          $$ApplicationTableTableUpdateCompanionBuilder,
          (ApplicationEntity, $$ApplicationTableTableReferences),
          ApplicationEntity,
          PrefetchHooks Function({bool shortcutTableRefs})
        > {
  $$ApplicationTableTableTableManager(
    _$SummonDatabase db,
    $ApplicationTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ApplicationTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ApplicationTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ApplicationTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> path = const Value.absent(),
                Value<String> bundleId = const Value.absent(),
              }) => ApplicationTableCompanion(
                id: id,
                name: name,
                path: path,
                bundleId: bundleId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String path,
                required String bundleId,
              }) => ApplicationTableCompanion.insert(
                id: id,
                name: name,
                path: path,
                bundleId: bundleId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ApplicationTableTable, ApplicationEntity>(table),
                  $$ApplicationTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shortcutTableRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (shortcutTableRefs) db.shortcutTable,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (shortcutTableRefs)
                    await $_getPrefetchedDataByColumns<
                      ApplicationEntity,
                      $ApplicationTableTable,
                      ShortcutEntity,
                      $ShortcutTableTable
                    >(
                      currentTable: table,
                      referencedTable: $$ApplicationTableTableReferences
                          ._shortcutTableRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$ApplicationTableTableReferences(
                            db,
                            table,
                            p0,
                          ).shortcutTableRefs,
                      currentColumn: 'id',
                      referencedColumn: 'application_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$ApplicationTableTableProcessedTableManager =
    ProcessedTableManager<
      _$SummonDatabase,
      $ApplicationTableTable,
      ApplicationEntity,
      $$ApplicationTableTableFilterComposer,
      $$ApplicationTableTableOrderingComposer,
      $$ApplicationTableTableAnnotationComposer,
      $$ApplicationTableTableCreateCompanionBuilder,
      $$ApplicationTableTableUpdateCompanionBuilder,
      (ApplicationEntity, $$ApplicationTableTableReferences),
      ApplicationEntity,
      PrefetchHooks Function({bool shortcutTableRefs})
    >;
typedef $$ShortcutTableTableCreateCompanionBuilder =
    ShortcutTableCompanion Function({
      Value<int> id,
      required String name,
      required bool isActive,
      required String shortcutLetter,
      required bool shortcutIsCmd,
      required bool shortcutIsShift,
      required bool shortcutIsCtrl,
      required bool shortcutIsOption,
      required int applicationId,
    });
typedef $$ShortcutTableTableUpdateCompanionBuilder =
    ShortcutTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<bool> isActive,
      Value<String> shortcutLetter,
      Value<bool> shortcutIsCmd,
      Value<bool> shortcutIsShift,
      Value<bool> shortcutIsCtrl,
      Value<bool> shortcutIsOption,
      Value<int> applicationId,
    });

final class $$ShortcutTableTableReferences
    extends
        BaseReferences<_$SummonDatabase, $ShortcutTableTable, ShortcutEntity> {
  $$ShortcutTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ApplicationTableTable _applicationIdTable(_$SummonDatabase db) => db
      .applicationTable
      .createAlias('shortcut_table__application_id__application_table__id');

  $$ApplicationTableTableProcessedTableManager get applicationId {
    final $_column = $_itemColumn<int>('application_id')!;

    final manager = $$ApplicationTableTableTableManager(
      $_db,
      $_db.applicationTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_applicationIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ShortcutTableTableFilterComposer
    extends Composer<_$SummonDatabase, $ShortcutTableTable> {
  $$ShortcutTableTableFilterComposer({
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

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shortcutLetter => $composableBuilder(
    column: $table.shortcutLetter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shortcutIsCmd => $composableBuilder(
    column: $table.shortcutIsCmd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shortcutIsShift => $composableBuilder(
    column: $table.shortcutIsShift,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shortcutIsCtrl => $composableBuilder(
    column: $table.shortcutIsCtrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shortcutIsOption => $composableBuilder(
    column: $table.shortcutIsOption,
    builder: (column) => ColumnFilters(column),
  );

  $$ApplicationTableTableFilterComposer get applicationId {
    final $$ApplicationTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applicationTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationTableTableFilterComposer(
            $db: $db,
            $table: $db.applicationTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShortcutTableTableOrderingComposer
    extends Composer<_$SummonDatabase, $ShortcutTableTable> {
  $$ShortcutTableTableOrderingComposer({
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

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shortcutLetter => $composableBuilder(
    column: $table.shortcutLetter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shortcutIsCmd => $composableBuilder(
    column: $table.shortcutIsCmd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shortcutIsShift => $composableBuilder(
    column: $table.shortcutIsShift,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shortcutIsCtrl => $composableBuilder(
    column: $table.shortcutIsCtrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shortcutIsOption => $composableBuilder(
    column: $table.shortcutIsOption,
    builder: (column) => ColumnOrderings(column),
  );

  $$ApplicationTableTableOrderingComposer get applicationId {
    final $$ApplicationTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applicationTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationTableTableOrderingComposer(
            $db: $db,
            $table: $db.applicationTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShortcutTableTableAnnotationComposer
    extends Composer<_$SummonDatabase, $ShortcutTableTable> {
  $$ShortcutTableTableAnnotationComposer({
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

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get shortcutLetter => $composableBuilder(
    column: $table.shortcutLetter,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shortcutIsCmd => $composableBuilder(
    column: $table.shortcutIsCmd,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shortcutIsShift => $composableBuilder(
    column: $table.shortcutIsShift,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shortcutIsCtrl => $composableBuilder(
    column: $table.shortcutIsCtrl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shortcutIsOption => $composableBuilder(
    column: $table.shortcutIsOption,
    builder: (column) => column,
  );

  $$ApplicationTableTableAnnotationComposer get applicationId {
    final $$ApplicationTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.applicationId,
      referencedTable: $db.applicationTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ApplicationTableTableAnnotationComposer(
            $db: $db,
            $table: $db.applicationTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ShortcutTableTableTableManager
    extends
        RootTableManager<
          _$SummonDatabase,
          $ShortcutTableTable,
          ShortcutEntity,
          $$ShortcutTableTableFilterComposer,
          $$ShortcutTableTableOrderingComposer,
          $$ShortcutTableTableAnnotationComposer,
          $$ShortcutTableTableCreateCompanionBuilder,
          $$ShortcutTableTableUpdateCompanionBuilder,
          (ShortcutEntity, $$ShortcutTableTableReferences),
          ShortcutEntity,
          PrefetchHooks Function({bool applicationId})
        > {
  $$ShortcutTableTableTableManager(
    _$SummonDatabase db,
    $ShortcutTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShortcutTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShortcutTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShortcutTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> shortcutLetter = const Value.absent(),
                Value<bool> shortcutIsCmd = const Value.absent(),
                Value<bool> shortcutIsShift = const Value.absent(),
                Value<bool> shortcutIsCtrl = const Value.absent(),
                Value<bool> shortcutIsOption = const Value.absent(),
                Value<int> applicationId = const Value.absent(),
              }) => ShortcutTableCompanion(
                id: id,
                name: name,
                isActive: isActive,
                shortcutLetter: shortcutLetter,
                shortcutIsCmd: shortcutIsCmd,
                shortcutIsShift: shortcutIsShift,
                shortcutIsCtrl: shortcutIsCtrl,
                shortcutIsOption: shortcutIsOption,
                applicationId: applicationId,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required bool isActive,
                required String shortcutLetter,
                required bool shortcutIsCmd,
                required bool shortcutIsShift,
                required bool shortcutIsCtrl,
                required bool shortcutIsOption,
                required int applicationId,
              }) => ShortcutTableCompanion.insert(
                id: id,
                name: name,
                isActive: isActive,
                shortcutLetter: shortcutLetter,
                shortcutIsCmd: shortcutIsCmd,
                shortcutIsShift: shortcutIsShift,
                shortcutIsCtrl: shortcutIsCtrl,
                shortcutIsOption: shortcutIsOption,
                applicationId: applicationId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShortcutTableTable, ShortcutEntity>(table),
                  $$ShortcutTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({applicationId = false}) {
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
                    if (applicationId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.applicationId,
                        referencedTable: $$ShortcutTableTableReferences
                            ._applicationIdTable(db),
                        referencedColumn: $$ShortcutTableTableReferences
                            ._applicationIdTable(db)
                            .id,
                      ) as T;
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

typedef $$ShortcutTableTableProcessedTableManager =
    ProcessedTableManager<
      _$SummonDatabase,
      $ShortcutTableTable,
      ShortcutEntity,
      $$ShortcutTableTableFilterComposer,
      $$ShortcutTableTableOrderingComposer,
      $$ShortcutTableTableAnnotationComposer,
      $$ShortcutTableTableCreateCompanionBuilder,
      $$ShortcutTableTableUpdateCompanionBuilder,
      (ShortcutEntity, $$ShortcutTableTableReferences),
      ShortcutEntity,
      PrefetchHooks Function({bool applicationId})
    >;
typedef $$AppActivityTableTableCreateCompanionBuilder =
    AppActivityTableCompanion Function({Value<int> id, required bool isActive});
typedef $$AppActivityTableTableUpdateCompanionBuilder =
    AppActivityTableCompanion Function({Value<int> id, Value<bool> isActive});

class $$AppActivityTableTableFilterComposer
    extends Composer<_$SummonDatabase, $AppActivityTableTable> {
  $$AppActivityTableTableFilterComposer({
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

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppActivityTableTableOrderingComposer
    extends Composer<_$SummonDatabase, $AppActivityTableTable> {
  $$AppActivityTableTableOrderingComposer({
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

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppActivityTableTableAnnotationComposer
    extends Composer<_$SummonDatabase, $AppActivityTableTable> {
  $$AppActivityTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$AppActivityTableTableTableManager
    extends
        RootTableManager<
          _$SummonDatabase,
          $AppActivityTableTable,
          AppActivityEntity,
          $$AppActivityTableTableFilterComposer,
          $$AppActivityTableTableOrderingComposer,
          $$AppActivityTableTableAnnotationComposer,
          $$AppActivityTableTableCreateCompanionBuilder,
          $$AppActivityTableTableUpdateCompanionBuilder,
          (
            AppActivityEntity,
            BaseReferences<
              _$SummonDatabase,
              $AppActivityTableTable,
              AppActivityEntity
            >,
          ),
          AppActivityEntity,
          PrefetchHooks Function()
        > {
  $$AppActivityTableTableTableManager(
    _$SummonDatabase db,
    $AppActivityTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppActivityTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppActivityTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppActivityTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<bool> isActive = const Value.absent(),
          }) => AppActivityTableCompanion(id: id, isActive: isActive),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required bool isActive,
          }) => AppActivityTableCompanion.insert(id: id, isActive: isActive),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AppActivityTableTable, AppActivityEntity>(table),
                  BaseReferences<
                    _$SummonDatabase,
                    $AppActivityTableTable,
                    AppActivityEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppActivityTableTableProcessedTableManager =
    ProcessedTableManager<
      _$SummonDatabase,
      $AppActivityTableTable,
      AppActivityEntity,
      $$AppActivityTableTableFilterComposer,
      $$AppActivityTableTableOrderingComposer,
      $$AppActivityTableTableAnnotationComposer,
      $$AppActivityTableTableCreateCompanionBuilder,
      $$AppActivityTableTableUpdateCompanionBuilder,
      (
        AppActivityEntity,
        BaseReferences<
          _$SummonDatabase,
          $AppActivityTableTable,
          AppActivityEntity
        >,
      ),
      AppActivityEntity,
      PrefetchHooks Function()
    >;

class $SummonDatabaseManager {
  final _$SummonDatabase _db;
  $SummonDatabaseManager(this._db);
  $$ApplicationTableTableTableManager get applicationTable =>
      $$ApplicationTableTableTableManager(_db, _db.applicationTable);
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db, _db.shortcutTable);
  $$AppActivityTableTableTableManager get appActivityTable =>
      $$AppActivityTableTableTableManager(_db, _db.appActivityTable);
}
