// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summon_database.dart';

// ignore_for_file: type=lint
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
  static const VerificationMeta _applicationPathMeta = const VerificationMeta(
    'applicationPath',
  );
  @override
  late final GeneratedColumn<String> applicationPath = GeneratedColumn<String>(
    'application_path',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    applicationPath,
    isActive,
    shortcutLetter,
    shortcutIsCmd,
    shortcutIsShift,
    shortcutIsCtrl,
    shortcutIsOption,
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
    if (data.containsKey('application_path')) {
      context.handle(
        _applicationPathMeta,
        applicationPath.isAcceptableOrUnknown(
          data['application_path']!,
          _applicationPathMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_applicationPathMeta);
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
      applicationPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}application_path'],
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
  final String applicationPath;
  final bool isActive;
  final String shortcutLetter;
  final bool shortcutIsCmd;
  final bool shortcutIsShift;
  final bool shortcutIsCtrl;
  final bool shortcutIsOption;
  const ShortcutEntity({
    required this.id,
    required this.name,
    required this.applicationPath,
    required this.isActive,
    required this.shortcutLetter,
    required this.shortcutIsCmd,
    required this.shortcutIsShift,
    required this.shortcutIsCtrl,
    required this.shortcutIsOption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['application_path'] = Variable<String>(applicationPath);
    map['is_active'] = Variable<bool>(isActive);
    map['shortcut_letter'] = Variable<String>(shortcutLetter);
    map['shortcut_is_cmd'] = Variable<bool>(shortcutIsCmd);
    map['shortcut_is_shift'] = Variable<bool>(shortcutIsShift);
    map['shortcut_is_ctrl'] = Variable<bool>(shortcutIsCtrl);
    map['shortcut_is_option'] = Variable<bool>(shortcutIsOption);
    return map;
  }

  ShortcutTableCompanion toCompanion(bool nullToAbsent) {
    return ShortcutTableCompanion(
      id: Value(id),
      name: Value(name),
      applicationPath: Value(applicationPath),
      isActive: Value(isActive),
      shortcutLetter: Value(shortcutLetter),
      shortcutIsCmd: Value(shortcutIsCmd),
      shortcutIsShift: Value(shortcutIsShift),
      shortcutIsCtrl: Value(shortcutIsCtrl),
      shortcutIsOption: Value(shortcutIsOption),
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
      applicationPath: serializer.fromJson<String>(json['applicationPath']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      shortcutLetter: serializer.fromJson<String>(json['shortcutLetter']),
      shortcutIsCmd: serializer.fromJson<bool>(json['shortcutIsCmd']),
      shortcutIsShift: serializer.fromJson<bool>(json['shortcutIsShift']),
      shortcutIsCtrl: serializer.fromJson<bool>(json['shortcutIsCtrl']),
      shortcutIsOption: serializer.fromJson<bool>(json['shortcutIsOption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'applicationPath': serializer.toJson<String>(applicationPath),
      'isActive': serializer.toJson<bool>(isActive),
      'shortcutLetter': serializer.toJson<String>(shortcutLetter),
      'shortcutIsCmd': serializer.toJson<bool>(shortcutIsCmd),
      'shortcutIsShift': serializer.toJson<bool>(shortcutIsShift),
      'shortcutIsCtrl': serializer.toJson<bool>(shortcutIsCtrl),
      'shortcutIsOption': serializer.toJson<bool>(shortcutIsOption),
    };
  }

  ShortcutEntity copyWith({
    int? id,
    String? name,
    String? applicationPath,
    bool? isActive,
    String? shortcutLetter,
    bool? shortcutIsCmd,
    bool? shortcutIsShift,
    bool? shortcutIsCtrl,
    bool? shortcutIsOption,
  }) => ShortcutEntity(
    id: id ?? this.id,
    name: name ?? this.name,
    applicationPath: applicationPath ?? this.applicationPath,
    isActive: isActive ?? this.isActive,
    shortcutLetter: shortcutLetter ?? this.shortcutLetter,
    shortcutIsCmd: shortcutIsCmd ?? this.shortcutIsCmd,
    shortcutIsShift: shortcutIsShift ?? this.shortcutIsShift,
    shortcutIsCtrl: shortcutIsCtrl ?? this.shortcutIsCtrl,
    shortcutIsOption: shortcutIsOption ?? this.shortcutIsOption,
  );
  ShortcutEntity copyWithCompanion(ShortcutTableCompanion data) {
    return ShortcutEntity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      applicationPath: data.applicationPath.present
          ? data.applicationPath.value
          : this.applicationPath,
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
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShortcutEntity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('applicationPath: $applicationPath, ')
          ..write('isActive: $isActive, ')
          ..write('shortcutLetter: $shortcutLetter, ')
          ..write('shortcutIsCmd: $shortcutIsCmd, ')
          ..write('shortcutIsShift: $shortcutIsShift, ')
          ..write('shortcutIsCtrl: $shortcutIsCtrl, ')
          ..write('shortcutIsOption: $shortcutIsOption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    applicationPath,
    isActive,
    shortcutLetter,
    shortcutIsCmd,
    shortcutIsShift,
    shortcutIsCtrl,
    shortcutIsOption,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShortcutEntity &&
          other.id == this.id &&
          other.name == this.name &&
          other.applicationPath == this.applicationPath &&
          other.isActive == this.isActive &&
          other.shortcutLetter == this.shortcutLetter &&
          other.shortcutIsCmd == this.shortcutIsCmd &&
          other.shortcutIsShift == this.shortcutIsShift &&
          other.shortcutIsCtrl == this.shortcutIsCtrl &&
          other.shortcutIsOption == this.shortcutIsOption);
}

class ShortcutTableCompanion extends UpdateCompanion<ShortcutEntity> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> applicationPath;
  final Value<bool> isActive;
  final Value<String> shortcutLetter;
  final Value<bool> shortcutIsCmd;
  final Value<bool> shortcutIsShift;
  final Value<bool> shortcutIsCtrl;
  final Value<bool> shortcutIsOption;
  const ShortcutTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.applicationPath = const Value.absent(),
    this.isActive = const Value.absent(),
    this.shortcutLetter = const Value.absent(),
    this.shortcutIsCmd = const Value.absent(),
    this.shortcutIsShift = const Value.absent(),
    this.shortcutIsCtrl = const Value.absent(),
    this.shortcutIsOption = const Value.absent(),
  });
  ShortcutTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String applicationPath,
    required bool isActive,
    required String shortcutLetter,
    required bool shortcutIsCmd,
    required bool shortcutIsShift,
    required bool shortcutIsCtrl,
    required bool shortcutIsOption,
  }) : name = Value(name),
       applicationPath = Value(applicationPath),
       isActive = Value(isActive),
       shortcutLetter = Value(shortcutLetter),
       shortcutIsCmd = Value(shortcutIsCmd),
       shortcutIsShift = Value(shortcutIsShift),
       shortcutIsCtrl = Value(shortcutIsCtrl),
       shortcutIsOption = Value(shortcutIsOption);
  static Insertable<ShortcutEntity> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? applicationPath,
    Expression<bool>? isActive,
    Expression<String>? shortcutLetter,
    Expression<bool>? shortcutIsCmd,
    Expression<bool>? shortcutIsShift,
    Expression<bool>? shortcutIsCtrl,
    Expression<bool>? shortcutIsOption,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (applicationPath != null) 'application_path': applicationPath,
      if (isActive != null) 'is_active': isActive,
      if (shortcutLetter != null) 'shortcut_letter': shortcutLetter,
      if (shortcutIsCmd != null) 'shortcut_is_cmd': shortcutIsCmd,
      if (shortcutIsShift != null) 'shortcut_is_shift': shortcutIsShift,
      if (shortcutIsCtrl != null) 'shortcut_is_ctrl': shortcutIsCtrl,
      if (shortcutIsOption != null) 'shortcut_is_option': shortcutIsOption,
    });
  }

  ShortcutTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? applicationPath,
    Value<bool>? isActive,
    Value<String>? shortcutLetter,
    Value<bool>? shortcutIsCmd,
    Value<bool>? shortcutIsShift,
    Value<bool>? shortcutIsCtrl,
    Value<bool>? shortcutIsOption,
  }) {
    return ShortcutTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      applicationPath: applicationPath ?? this.applicationPath,
      isActive: isActive ?? this.isActive,
      shortcutLetter: shortcutLetter ?? this.shortcutLetter,
      shortcutIsCmd: shortcutIsCmd ?? this.shortcutIsCmd,
      shortcutIsShift: shortcutIsShift ?? this.shortcutIsShift,
      shortcutIsCtrl: shortcutIsCtrl ?? this.shortcutIsCtrl,
      shortcutIsOption: shortcutIsOption ?? this.shortcutIsOption,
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
    if (applicationPath.present) {
      map['application_path'] = Variable<String>(applicationPath.value);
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
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShortcutTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('applicationPath: $applicationPath, ')
          ..write('isActive: $isActive, ')
          ..write('shortcutLetter: $shortcutLetter, ')
          ..write('shortcutIsCmd: $shortcutIsCmd, ')
          ..write('shortcutIsShift: $shortcutIsShift, ')
          ..write('shortcutIsCtrl: $shortcutIsCtrl, ')
          ..write('shortcutIsOption: $shortcutIsOption')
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
  late final $ShortcutTableTable shortcutTable = $ShortcutTableTable(this);
  late final $AppActivityTableTable appActivityTable = $AppActivityTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    shortcutTable,
    appActivityTable,
  ];
}

typedef $$ShortcutTableTableCreateCompanionBuilder =
    ShortcutTableCompanion Function({
      Value<int> id,
      required String name,
      required String applicationPath,
      required bool isActive,
      required String shortcutLetter,
      required bool shortcutIsCmd,
      required bool shortcutIsShift,
      required bool shortcutIsCtrl,
      required bool shortcutIsOption,
    });
typedef $$ShortcutTableTableUpdateCompanionBuilder =
    ShortcutTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> applicationPath,
      Value<bool> isActive,
      Value<String> shortcutLetter,
      Value<bool> shortcutIsCmd,
      Value<bool> shortcutIsShift,
      Value<bool> shortcutIsCtrl,
      Value<bool> shortcutIsOption,
    });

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

  ColumnFilters<String> get applicationPath => $composableBuilder(
    column: $table.applicationPath,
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

  ColumnOrderings<String> get applicationPath => $composableBuilder(
    column: $table.applicationPath,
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

  GeneratedColumn<String> get applicationPath => $composableBuilder(
    column: $table.applicationPath,
    builder: (column) => column,
  );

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
          (
            ShortcutEntity,
            BaseReferences<
              _$SummonDatabase,
              $ShortcutTableTable,
              ShortcutEntity
            >,
          ),
          ShortcutEntity,
          PrefetchHooks Function()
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
                Value<String> applicationPath = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> shortcutLetter = const Value.absent(),
                Value<bool> shortcutIsCmd = const Value.absent(),
                Value<bool> shortcutIsShift = const Value.absent(),
                Value<bool> shortcutIsCtrl = const Value.absent(),
                Value<bool> shortcutIsOption = const Value.absent(),
              }) => ShortcutTableCompanion(
                id: id,
                name: name,
                applicationPath: applicationPath,
                isActive: isActive,
                shortcutLetter: shortcutLetter,
                shortcutIsCmd: shortcutIsCmd,
                shortcutIsShift: shortcutIsShift,
                shortcutIsCtrl: shortcutIsCtrl,
                shortcutIsOption: shortcutIsOption,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String applicationPath,
                required bool isActive,
                required String shortcutLetter,
                required bool shortcutIsCmd,
                required bool shortcutIsShift,
                required bool shortcutIsCtrl,
                required bool shortcutIsOption,
              }) => ShortcutTableCompanion.insert(
                id: id,
                name: name,
                applicationPath: applicationPath,
                isActive: isActive,
                shortcutLetter: shortcutLetter,
                shortcutIsCmd: shortcutIsCmd,
                shortcutIsShift: shortcutIsShift,
                shortcutIsCtrl: shortcutIsCtrl,
                shortcutIsOption: shortcutIsOption,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShortcutTableTable, ShortcutEntity>(table),
                  BaseReferences<
                    _$SummonDatabase,
                    $ShortcutTableTable,
                    ShortcutEntity
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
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
      (
        ShortcutEntity,
        BaseReferences<_$SummonDatabase, $ShortcutTableTable, ShortcutEntity>,
      ),
      ShortcutEntity,
      PrefetchHooks Function()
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
  $$ShortcutTableTableTableManager get shortcutTable =>
      $$ShortcutTableTableTableManager(_db, _db.shortcutTable);
  $$AppActivityTableTableTableManager get appActivityTable =>
      $$AppActivityTableTableTableManager(_db, _db.appActivityTable);
}
