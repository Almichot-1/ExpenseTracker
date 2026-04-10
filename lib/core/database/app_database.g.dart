// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SourceAppsTable extends SourceApps
    with TableInfo<$SourceAppsTable, SourceApp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SourceAppsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _packageNameMeta = const VerificationMeta(
    'packageName',
  );
  @override
  late final GeneratedColumn<String> packageName = GeneratedColumn<String>(
    'package_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isEnabledMeta = const VerificationMeta(
    'isEnabled',
  );
  @override
  late final GeneratedColumn<bool> isEnabled = GeneratedColumn<bool>(
    'is_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isSupportedMeta = const VerificationMeta(
    'isSupported',
  );
  @override
  late final GeneratedColumn<bool> isSupported = GeneratedColumn<bool>(
    'is_supported',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_supported" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastSeenAtMeta = const VerificationMeta(
    'lastSeenAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeenAt = GeneratedColumn<DateTime>(
    'last_seen_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    packageName,
    displayName,
    isEnabled,
    isSupported,
    lastSeenAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'source_apps';
  @override
  VerificationContext validateIntegrity(
    Insertable<SourceApp> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('package_name')) {
      context.handle(
        _packageNameMeta,
        packageName.isAcceptableOrUnknown(
          data['package_name']!,
          _packageNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_packageNameMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('is_enabled')) {
      context.handle(
        _isEnabledMeta,
        isEnabled.isAcceptableOrUnknown(data['is_enabled']!, _isEnabledMeta),
      );
    }
    if (data.containsKey('is_supported')) {
      context.handle(
        _isSupportedMeta,
        isSupported.isAcceptableOrUnknown(
          data['is_supported']!,
          _isSupportedMeta,
        ),
      );
    }
    if (data.containsKey('last_seen_at')) {
      context.handle(
        _lastSeenAtMeta,
        lastSeenAt.isAcceptableOrUnknown(
          data['last_seen_at']!,
          _lastSeenAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SourceApp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SourceApp(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      packageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}package_name'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      isEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_enabled'],
      )!,
      isSupported: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_supported'],
      )!,
      lastSeenAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_seen_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SourceAppsTable createAlias(String alias) {
    return $SourceAppsTable(attachedDatabase, alias);
  }
}

class SourceApp extends DataClass implements Insertable<SourceApp> {
  final int id;
  final String packageName;
  final String displayName;
  final bool isEnabled;
  final bool isSupported;
  final DateTime? lastSeenAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const SourceApp({
    required this.id,
    required this.packageName,
    required this.displayName,
    required this.isEnabled,
    required this.isSupported,
    this.lastSeenAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['package_name'] = Variable<String>(packageName);
    map['display_name'] = Variable<String>(displayName);
    map['is_enabled'] = Variable<bool>(isEnabled);
    map['is_supported'] = Variable<bool>(isSupported);
    if (!nullToAbsent || lastSeenAt != null) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SourceAppsCompanion toCompanion(bool nullToAbsent) {
    return SourceAppsCompanion(
      id: Value(id),
      packageName: Value(packageName),
      displayName: Value(displayName),
      isEnabled: Value(isEnabled),
      isSupported: Value(isSupported),
      lastSeenAt: lastSeenAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSeenAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SourceApp.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SourceApp(
      id: serializer.fromJson<int>(json['id']),
      packageName: serializer.fromJson<String>(json['packageName']),
      displayName: serializer.fromJson<String>(json['displayName']),
      isEnabled: serializer.fromJson<bool>(json['isEnabled']),
      isSupported: serializer.fromJson<bool>(json['isSupported']),
      lastSeenAt: serializer.fromJson<DateTime?>(json['lastSeenAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'packageName': serializer.toJson<String>(packageName),
      'displayName': serializer.toJson<String>(displayName),
      'isEnabled': serializer.toJson<bool>(isEnabled),
      'isSupported': serializer.toJson<bool>(isSupported),
      'lastSeenAt': serializer.toJson<DateTime?>(lastSeenAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SourceApp copyWith({
    int? id,
    String? packageName,
    String? displayName,
    bool? isEnabled,
    bool? isSupported,
    Value<DateTime?> lastSeenAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => SourceApp(
    id: id ?? this.id,
    packageName: packageName ?? this.packageName,
    displayName: displayName ?? this.displayName,
    isEnabled: isEnabled ?? this.isEnabled,
    isSupported: isSupported ?? this.isSupported,
    lastSeenAt: lastSeenAt.present ? lastSeenAt.value : this.lastSeenAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SourceApp copyWithCompanion(SourceAppsCompanion data) {
    return SourceApp(
      id: data.id.present ? data.id.value : this.id,
      packageName: data.packageName.present
          ? data.packageName.value
          : this.packageName,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      isEnabled: data.isEnabled.present ? data.isEnabled.value : this.isEnabled,
      isSupported: data.isSupported.present
          ? data.isSupported.value
          : this.isSupported,
      lastSeenAt: data.lastSeenAt.present
          ? data.lastSeenAt.value
          : this.lastSeenAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SourceApp(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('displayName: $displayName, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('isSupported: $isSupported, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    packageName,
    displayName,
    isEnabled,
    isSupported,
    lastSeenAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SourceApp &&
          other.id == this.id &&
          other.packageName == this.packageName &&
          other.displayName == this.displayName &&
          other.isEnabled == this.isEnabled &&
          other.isSupported == this.isSupported &&
          other.lastSeenAt == this.lastSeenAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SourceAppsCompanion extends UpdateCompanion<SourceApp> {
  final Value<int> id;
  final Value<String> packageName;
  final Value<String> displayName;
  final Value<bool> isEnabled;
  final Value<bool> isSupported;
  final Value<DateTime?> lastSeenAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const SourceAppsCompanion({
    this.id = const Value.absent(),
    this.packageName = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isEnabled = const Value.absent(),
    this.isSupported = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SourceAppsCompanion.insert({
    this.id = const Value.absent(),
    required String packageName,
    required String displayName,
    this.isEnabled = const Value.absent(),
    this.isSupported = const Value.absent(),
    this.lastSeenAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : packageName = Value(packageName),
       displayName = Value(displayName);
  static Insertable<SourceApp> custom({
    Expression<int>? id,
    Expression<String>? packageName,
    Expression<String>? displayName,
    Expression<bool>? isEnabled,
    Expression<bool>? isSupported,
    Expression<DateTime>? lastSeenAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (packageName != null) 'package_name': packageName,
      if (displayName != null) 'display_name': displayName,
      if (isEnabled != null) 'is_enabled': isEnabled,
      if (isSupported != null) 'is_supported': isSupported,
      if (lastSeenAt != null) 'last_seen_at': lastSeenAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SourceAppsCompanion copyWith({
    Value<int>? id,
    Value<String>? packageName,
    Value<String>? displayName,
    Value<bool>? isEnabled,
    Value<bool>? isSupported,
    Value<DateTime?>? lastSeenAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return SourceAppsCompanion(
      id: id ?? this.id,
      packageName: packageName ?? this.packageName,
      displayName: displayName ?? this.displayName,
      isEnabled: isEnabled ?? this.isEnabled,
      isSupported: isSupported ?? this.isSupported,
      lastSeenAt: lastSeenAt ?? this.lastSeenAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (packageName.present) {
      map['package_name'] = Variable<String>(packageName.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (isEnabled.present) {
      map['is_enabled'] = Variable<bool>(isEnabled.value);
    }
    if (isSupported.present) {
      map['is_supported'] = Variable<bool>(isSupported.value);
    }
    if (lastSeenAt.present) {
      map['last_seen_at'] = Variable<DateTime>(lastSeenAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SourceAppsCompanion(')
          ..write('id: $id, ')
          ..write('packageName: $packageName, ')
          ..write('displayName: $displayName, ')
          ..write('isEnabled: $isEnabled, ')
          ..write('isSupported: $isSupported, ')
          ..write('lastSeenAt: $lastSeenAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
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
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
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
  static const VerificationMeta _iconNameMeta = const VerificationMeta(
    'iconName',
  );
  @override
  late final GeneratedColumn<String> iconName = GeneratedColumn<String>(
    'icon_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('category'),
  );
  static const VerificationMeta _colorValueMeta = const VerificationMeta(
    'colorValue',
  );
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
    'color_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isSystemMeta = const VerificationMeta(
    'isSystem',
  );
  @override
  late final GeneratedColumn<bool> isSystem = GeneratedColumn<bool>(
    'is_system',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_system" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isArchivedMeta = const VerificationMeta(
    'isArchived',
  );
  @override
  late final GeneratedColumn<bool> isArchived = GeneratedColumn<bool>(
    'is_archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    iconName,
    colorValue,
    sortOrder,
    isSystem,
    isArchived,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<Category> instance, {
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
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('icon_name')) {
      context.handle(
        _iconNameMeta,
        iconName.isAcceptableOrUnknown(data['icon_name']!, _iconNameMeta),
      );
    }
    if (data.containsKey('color_value')) {
      context.handle(
        _colorValueMeta,
        colorValue.isAcceptableOrUnknown(data['color_value']!, _colorValueMeta),
      );
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('is_system')) {
      context.handle(
        _isSystemMeta,
        isSystem.isAcceptableOrUnknown(data['is_system']!, _isSystemMeta),
      );
    }
    if (data.containsKey('is_archived')) {
      context.handle(
        _isArchivedMeta,
        isArchived.isAcceptableOrUnknown(data['is_archived']!, _isArchivedMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      iconName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icon_name'],
      )!,
      colorValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color_value'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      isSystem: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_system'],
      )!,
      isArchived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_archived'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;
  final String? description;
  final String iconName;
  final int colorValue;
  final int sortOrder;
  final bool isSystem;
  final bool isArchived;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Category({
    required this.id,
    required this.name,
    this.description,
    required this.iconName,
    required this.colorValue,
    required this.sortOrder,
    required this.isSystem,
    required this.isArchived,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['icon_name'] = Variable<String>(iconName);
    map['color_value'] = Variable<int>(colorValue);
    map['sort_order'] = Variable<int>(sortOrder);
    map['is_system'] = Variable<bool>(isSystem);
    map['is_archived'] = Variable<bool>(isArchived);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      iconName: Value(iconName),
      colorValue: Value(colorValue),
      sortOrder: Value(sortOrder),
      isSystem: Value(isSystem),
      isArchived: Value(isArchived),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Category.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String?>(json['description']),
      iconName: serializer.fromJson<String>(json['iconName']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      isSystem: serializer.fromJson<bool>(json['isSystem']),
      isArchived: serializer.fromJson<bool>(json['isArchived']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String?>(description),
      'iconName': serializer.toJson<String>(iconName),
      'colorValue': serializer.toJson<int>(colorValue),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'isSystem': serializer.toJson<bool>(isSystem),
      'isArchived': serializer.toJson<bool>(isArchived),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Category copyWith({
    int? id,
    String? name,
    Value<String?> description = const Value.absent(),
    String? iconName,
    int? colorValue,
    int? sortOrder,
    bool? isSystem,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Category(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description.present ? description.value : this.description,
    iconName: iconName ?? this.iconName,
    colorValue: colorValue ?? this.colorValue,
    sortOrder: sortOrder ?? this.sortOrder,
    isSystem: isSystem ?? this.isSystem,
    isArchived: isArchived ?? this.isArchived,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      iconName: data.iconName.present ? data.iconName.value : this.iconName,
      colorValue: data.colorValue.present
          ? data.colorValue.value
          : this.colorValue,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      isSystem: data.isSystem.present ? data.isSystem.value : this.isSystem,
      isArchived: data.isArchived.present
          ? data.isArchived.value
          : this.isArchived,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconName: $iconName, ')
          ..write('colorValue: $colorValue, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    description,
    iconName,
    colorValue,
    sortOrder,
    isSystem,
    isArchived,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.iconName == this.iconName &&
          other.colorValue == this.colorValue &&
          other.sortOrder == this.sortOrder &&
          other.isSystem == this.isSystem &&
          other.isArchived == this.isArchived &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<String?> description;
  final Value<String> iconName;
  final Value<int> colorValue;
  final Value<int> sortOrder;
  final Value<bool> isSystem;
  final Value<bool> isArchived;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.iconName = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.description = const Value.absent(),
    this.iconName = const Value.absent(),
    required int colorValue,
    this.sortOrder = const Value.absent(),
    this.isSystem = const Value.absent(),
    this.isArchived = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       colorValue = Value(colorValue);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? iconName,
    Expression<int>? colorValue,
    Expression<int>? sortOrder,
    Expression<bool>? isSystem,
    Expression<bool>? isArchived,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (iconName != null) 'icon_name': iconName,
      if (colorValue != null) 'color_value': colorValue,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (isSystem != null) 'is_system': isSystem,
      if (isArchived != null) 'is_archived': isArchived,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String?>? description,
    Value<String>? iconName,
    Value<int>? colorValue,
    Value<int>? sortOrder,
    Value<bool>? isSystem,
    Value<bool>? isArchived,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorValue: colorValue ?? this.colorValue,
      sortOrder: sortOrder ?? this.sortOrder,
      isSystem: isSystem ?? this.isSystem,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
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
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (iconName.present) {
      map['icon_name'] = Variable<String>(iconName.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (isSystem.present) {
      map['is_system'] = Variable<bool>(isSystem.value);
    }
    if (isArchived.present) {
      map['is_archived'] = Variable<bool>(isArchived.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('iconName: $iconName, ')
          ..write('colorValue: $colorValue, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('isSystem: $isSystem, ')
          ..write('isArchived: $isArchived, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions
    with TableInfo<$TransactionsTable, Transaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _sourceAppIdMeta = const VerificationMeta(
    'sourceAppId',
  );
  @override
  late final GeneratedColumn<int> sourceAppId = GeneratedColumn<int>(
    'source_app_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES source_apps (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _sourcePackageNameMeta = const VerificationMeta(
    'sourcePackageName',
  );
  @override
  late final GeneratedColumn<String> sourcePackageName =
      GeneratedColumn<String>(
        'source_package_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceAppLabelMeta = const VerificationMeta(
    'sourceAppLabel',
  );
  @override
  late final GeneratedColumn<String> sourceAppLabel = GeneratedColumn<String>(
    'source_app_label',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceNotificationKeyMeta =
      const VerificationMeta('sourceNotificationKey');
  @override
  late final GeneratedColumn<String> sourceNotificationKey =
      GeneratedColumn<String>(
        'source_notification_key',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _sourceNotificationTagMeta =
      const VerificationMeta('sourceNotificationTag');
  @override
  late final GeneratedColumn<String> sourceNotificationTag =
      GeneratedColumn<String>(
        'source_notification_tag',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _payloadVersionMeta = const VerificationMeta(
    'payloadVersion',
  );
  @override
  late final GeneratedColumn<int> payloadVersion = GeneratedColumn<int>(
    'payload_version',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceChannelIdMeta = const VerificationMeta(
    'sourceChannelId',
  );
  @override
  late final GeneratedColumn<String> sourceChannelId = GeneratedColumn<String>(
    'source_channel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceIsOngoingMeta = const VerificationMeta(
    'sourceIsOngoing',
  );
  @override
  late final GeneratedColumn<bool> sourceIsOngoing = GeneratedColumn<bool>(
    'source_is_ongoing',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("source_is_ongoing" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _notificationFingerprintMeta =
      const VerificationMeta('notificationFingerprint');
  @override
  late final GeneratedColumn<String> notificationFingerprint =
      GeneratedColumn<String>(
        'notification_fingerprint',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
      );
  static const VerificationMeta _rawTitleMeta = const VerificationMeta(
    'rawTitle',
  );
  @override
  late final GeneratedColumn<String> rawTitle = GeneratedColumn<String>(
    'raw_title',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawBodyMeta = const VerificationMeta(
    'rawBody',
  );
  @override
  late final GeneratedColumn<String> rawBody = GeneratedColumn<String>(
    'raw_body',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawSubTextMeta = const VerificationMeta(
    'rawSubText',
  );
  @override
  late final GeneratedColumn<String> rawSubText = GeneratedColumn<String>(
    'raw_sub_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rawExtrasJsonMeta = const VerificationMeta(
    'rawExtrasJson',
  );
  @override
  late final GeneratedColumn<String> rawExtrasJson = GeneratedColumn<String>(
    'raw_extras_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _normalizedTextMeta = const VerificationMeta(
    'normalizedText',
  );
  @override
  late final GeneratedColumn<String> normalizedText = GeneratedColumn<String>(
    'normalized_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _merchantDisplayNameMeta =
      const VerificationMeta('merchantDisplayName');
  @override
  late final GeneratedColumn<String> merchantDisplayName =
      GeneratedColumn<String>(
        'merchant_display_name',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _amountMinorMeta = const VerificationMeta(
    'amountMinor',
  );
  @override
  late final GeneratedColumn<int> amountMinor = GeneratedColumn<int>(
    'amount_minor',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta(
    'occurredAt',
  );
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _capturedAtMeta = const VerificationMeta(
    'capturedAt',
  );
  @override
  late final GeneratedColumn<DateTime> capturedAt = GeneratedColumn<DateTime>(
    'captured_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _parseStatusMeta = const VerificationMeta(
    'parseStatus',
  );
  @override
  late final GeneratedColumn<String> parseStatus = GeneratedColumn<String>(
    'parse_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _classificationStatusMeta =
      const VerificationMeta('classificationStatus');
  @override
  late final GeneratedColumn<String> classificationStatus =
      GeneratedColumn<String>(
        'classification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('draft'),
      );
  static const VerificationMeta _reminderStatusMeta = const VerificationMeta(
    'reminderStatus',
  );
  @override
  late final GeneratedColumn<String> reminderStatus = GeneratedColumn<String>(
    'reminder_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('notScheduled'),
  );
  static const VerificationMeta _parseRuleVersionMeta = const VerificationMeta(
    'parseRuleVersion',
  );
  @override
  late final GeneratedColumn<String> parseRuleVersion = GeneratedColumn<String>(
    'parse_rule_version',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parserProfileIdMeta = const VerificationMeta(
    'parserProfileId',
  );
  @override
  late final GeneratedColumn<String> parserProfileId = GeneratedColumn<String>(
    'parser_profile_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parserOutcomeMeta = const VerificationMeta(
    'parserOutcome',
  );
  @override
  late final GeneratedColumn<String> parserOutcome = GeneratedColumn<String>(
    'parser_outcome',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parserConfidenceMeta = const VerificationMeta(
    'parserConfidence',
  );
  @override
  late final GeneratedColumn<double> parserConfidence = GeneratedColumn<double>(
    'parser_confidence',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parserNotesMeta = const VerificationMeta(
    'parserNotes',
  );
  @override
  late final GeneratedColumn<String> parserNotes = GeneratedColumn<String>(
    'parser_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userNoteMeta = const VerificationMeta(
    'userNote',
  );
  @override
  late final GeneratedColumn<String> userNote = GeneratedColumn<String>(
    'user_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hasUserEditsMeta = const VerificationMeta(
    'hasUserEdits',
  );
  @override
  late final GeneratedColumn<bool> hasUserEdits = GeneratedColumn<bool>(
    'has_user_edits',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_user_edits" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderNotificationIdMeta =
      const VerificationMeta('reminderNotificationId');
  @override
  late final GeneratedColumn<int> reminderNotificationId = GeneratedColumn<int>(
    'reminder_notification_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderSentAtMeta = const VerificationMeta(
    'reminderSentAt',
  );
  @override
  late final GeneratedColumn<DateTime> reminderSentAt =
      GeneratedColumn<DateTime>(
        'reminder_sent_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sourceAppId,
    sourcePackageName,
    sourceAppLabel,
    sourceNotificationKey,
    sourceNotificationTag,
    payloadVersion,
    sourceChannelId,
    sourceIsOngoing,
    notificationFingerprint,
    rawTitle,
    rawBody,
    rawSubText,
    rawExtrasJson,
    normalizedText,
    merchantDisplayName,
    amountMinor,
    currencyCode,
    occurredAt,
    capturedAt,
    categoryId,
    parseStatus,
    classificationStatus,
    reminderStatus,
    parseRuleVersion,
    parserProfileId,
    parserOutcome,
    parserConfidence,
    parserNotes,
    userNote,
    hasUserEdits,
    isDeleted,
    reminderNotificationId,
    reminderSentAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Transaction> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('source_app_id')) {
      context.handle(
        _sourceAppIdMeta,
        sourceAppId.isAcceptableOrUnknown(
          data['source_app_id']!,
          _sourceAppIdMeta,
        ),
      );
    }
    if (data.containsKey('source_package_name')) {
      context.handle(
        _sourcePackageNameMeta,
        sourcePackageName.isAcceptableOrUnknown(
          data['source_package_name']!,
          _sourcePackageNameMeta,
        ),
      );
    }
    if (data.containsKey('source_app_label')) {
      context.handle(
        _sourceAppLabelMeta,
        sourceAppLabel.isAcceptableOrUnknown(
          data['source_app_label']!,
          _sourceAppLabelMeta,
        ),
      );
    }
    if (data.containsKey('source_notification_key')) {
      context.handle(
        _sourceNotificationKeyMeta,
        sourceNotificationKey.isAcceptableOrUnknown(
          data['source_notification_key']!,
          _sourceNotificationKeyMeta,
        ),
      );
    }
    if (data.containsKey('source_notification_tag')) {
      context.handle(
        _sourceNotificationTagMeta,
        sourceNotificationTag.isAcceptableOrUnknown(
          data['source_notification_tag']!,
          _sourceNotificationTagMeta,
        ),
      );
    }
    if (data.containsKey('payload_version')) {
      context.handle(
        _payloadVersionMeta,
        payloadVersion.isAcceptableOrUnknown(
          data['payload_version']!,
          _payloadVersionMeta,
        ),
      );
    }
    if (data.containsKey('source_channel_id')) {
      context.handle(
        _sourceChannelIdMeta,
        sourceChannelId.isAcceptableOrUnknown(
          data['source_channel_id']!,
          _sourceChannelIdMeta,
        ),
      );
    }
    if (data.containsKey('source_is_ongoing')) {
      context.handle(
        _sourceIsOngoingMeta,
        sourceIsOngoing.isAcceptableOrUnknown(
          data['source_is_ongoing']!,
          _sourceIsOngoingMeta,
        ),
      );
    }
    if (data.containsKey('notification_fingerprint')) {
      context.handle(
        _notificationFingerprintMeta,
        notificationFingerprint.isAcceptableOrUnknown(
          data['notification_fingerprint']!,
          _notificationFingerprintMeta,
        ),
      );
    }
    if (data.containsKey('raw_title')) {
      context.handle(
        _rawTitleMeta,
        rawTitle.isAcceptableOrUnknown(data['raw_title']!, _rawTitleMeta),
      );
    }
    if (data.containsKey('raw_body')) {
      context.handle(
        _rawBodyMeta,
        rawBody.isAcceptableOrUnknown(data['raw_body']!, _rawBodyMeta),
      );
    }
    if (data.containsKey('raw_sub_text')) {
      context.handle(
        _rawSubTextMeta,
        rawSubText.isAcceptableOrUnknown(
          data['raw_sub_text']!,
          _rawSubTextMeta,
        ),
      );
    }
    if (data.containsKey('raw_extras_json')) {
      context.handle(
        _rawExtrasJsonMeta,
        rawExtrasJson.isAcceptableOrUnknown(
          data['raw_extras_json']!,
          _rawExtrasJsonMeta,
        ),
      );
    }
    if (data.containsKey('normalized_text')) {
      context.handle(
        _normalizedTextMeta,
        normalizedText.isAcceptableOrUnknown(
          data['normalized_text']!,
          _normalizedTextMeta,
        ),
      );
    }
    if (data.containsKey('merchant_display_name')) {
      context.handle(
        _merchantDisplayNameMeta,
        merchantDisplayName.isAcceptableOrUnknown(
          data['merchant_display_name']!,
          _merchantDisplayNameMeta,
        ),
      );
    }
    if (data.containsKey('amount_minor')) {
      context.handle(
        _amountMinorMeta,
        amountMinor.isAcceptableOrUnknown(
          data['amount_minor']!,
          _amountMinorMeta,
        ),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('occurred_at')) {
      context.handle(
        _occurredAtMeta,
        occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta),
      );
    }
    if (data.containsKey('captured_at')) {
      context.handle(
        _capturedAtMeta,
        capturedAt.isAcceptableOrUnknown(data['captured_at']!, _capturedAtMeta),
      );
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    }
    if (data.containsKey('parse_status')) {
      context.handle(
        _parseStatusMeta,
        parseStatus.isAcceptableOrUnknown(
          data['parse_status']!,
          _parseStatusMeta,
        ),
      );
    }
    if (data.containsKey('classification_status')) {
      context.handle(
        _classificationStatusMeta,
        classificationStatus.isAcceptableOrUnknown(
          data['classification_status']!,
          _classificationStatusMeta,
        ),
      );
    }
    if (data.containsKey('reminder_status')) {
      context.handle(
        _reminderStatusMeta,
        reminderStatus.isAcceptableOrUnknown(
          data['reminder_status']!,
          _reminderStatusMeta,
        ),
      );
    }
    if (data.containsKey('parse_rule_version')) {
      context.handle(
        _parseRuleVersionMeta,
        parseRuleVersion.isAcceptableOrUnknown(
          data['parse_rule_version']!,
          _parseRuleVersionMeta,
        ),
      );
    }
    if (data.containsKey('parser_profile_id')) {
      context.handle(
        _parserProfileIdMeta,
        parserProfileId.isAcceptableOrUnknown(
          data['parser_profile_id']!,
          _parserProfileIdMeta,
        ),
      );
    }
    if (data.containsKey('parser_outcome')) {
      context.handle(
        _parserOutcomeMeta,
        parserOutcome.isAcceptableOrUnknown(
          data['parser_outcome']!,
          _parserOutcomeMeta,
        ),
      );
    }
    if (data.containsKey('parser_confidence')) {
      context.handle(
        _parserConfidenceMeta,
        parserConfidence.isAcceptableOrUnknown(
          data['parser_confidence']!,
          _parserConfidenceMeta,
        ),
      );
    }
    if (data.containsKey('parser_notes')) {
      context.handle(
        _parserNotesMeta,
        parserNotes.isAcceptableOrUnknown(
          data['parser_notes']!,
          _parserNotesMeta,
        ),
      );
    }
    if (data.containsKey('user_note')) {
      context.handle(
        _userNoteMeta,
        userNote.isAcceptableOrUnknown(data['user_note']!, _userNoteMeta),
      );
    }
    if (data.containsKey('has_user_edits')) {
      context.handle(
        _hasUserEditsMeta,
        hasUserEdits.isAcceptableOrUnknown(
          data['has_user_edits']!,
          _hasUserEditsMeta,
        ),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('reminder_notification_id')) {
      context.handle(
        _reminderNotificationIdMeta,
        reminderNotificationId.isAcceptableOrUnknown(
          data['reminder_notification_id']!,
          _reminderNotificationIdMeta,
        ),
      );
    }
    if (data.containsKey('reminder_sent_at')) {
      context.handle(
        _reminderSentAtMeta,
        reminderSentAt.isAcceptableOrUnknown(
          data['reminder_sent_at']!,
          _reminderSentAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Transaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Transaction(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      sourceAppId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}source_app_id'],
      ),
      sourcePackageName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_package_name'],
      ),
      sourceAppLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_app_label'],
      ),
      sourceNotificationKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_notification_key'],
      ),
      sourceNotificationTag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_notification_tag'],
      ),
      payloadVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payload_version'],
      ),
      sourceChannelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_channel_id'],
      ),
      sourceIsOngoing: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}source_is_ongoing'],
      )!,
      notificationFingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notification_fingerprint'],
      ),
      rawTitle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_title'],
      ),
      rawBody: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_body'],
      ),
      rawSubText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_sub_text'],
      ),
      rawExtrasJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}raw_extras_json'],
      ),
      normalizedText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized_text'],
      ),
      merchantDisplayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}merchant_display_name'],
      ),
      amountMinor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_minor'],
      ),
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      ),
      occurredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}occurred_at'],
      ),
      capturedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}captured_at'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      ),
      parseStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parse_status'],
      )!,
      classificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}classification_status'],
      )!,
      reminderStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reminder_status'],
      )!,
      parseRuleVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parse_rule_version'],
      ),
      parserProfileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parser_profile_id'],
      ),
      parserOutcome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parser_outcome'],
      ),
      parserConfidence: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}parser_confidence'],
      ),
      parserNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parser_notes'],
      ),
      userNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_note'],
      ),
      hasUserEdits: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_user_edits'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      reminderNotificationId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_notification_id'],
      ),
      reminderSentAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}reminder_sent_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }
}

class Transaction extends DataClass implements Insertable<Transaction> {
  final int id;
  final int? sourceAppId;
  final String? sourcePackageName;
  final String? sourceAppLabel;
  final String? sourceNotificationKey;
  final String? sourceNotificationTag;
  final int? payloadVersion;
  final String? sourceChannelId;
  final bool sourceIsOngoing;
  final String? notificationFingerprint;
  final String? rawTitle;
  final String? rawBody;
  final String? rawSubText;
  final String? rawExtrasJson;
  final String? normalizedText;
  final String? merchantDisplayName;
  final int? amountMinor;
  final String? currencyCode;
  final DateTime? occurredAt;
  final DateTime capturedAt;
  final int? categoryId;
  final String parseStatus;
  final String classificationStatus;
  final String reminderStatus;
  final String? parseRuleVersion;
  final String? parserProfileId;
  final String? parserOutcome;
  final double? parserConfidence;
  final String? parserNotes;
  final String? userNote;
  final bool hasUserEdits;
  final bool isDeleted;
  final int? reminderNotificationId;
  final DateTime? reminderSentAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const Transaction({
    required this.id,
    this.sourceAppId,
    this.sourcePackageName,
    this.sourceAppLabel,
    this.sourceNotificationKey,
    this.sourceNotificationTag,
    this.payloadVersion,
    this.sourceChannelId,
    required this.sourceIsOngoing,
    this.notificationFingerprint,
    this.rawTitle,
    this.rawBody,
    this.rawSubText,
    this.rawExtrasJson,
    this.normalizedText,
    this.merchantDisplayName,
    this.amountMinor,
    this.currencyCode,
    this.occurredAt,
    required this.capturedAt,
    this.categoryId,
    required this.parseStatus,
    required this.classificationStatus,
    required this.reminderStatus,
    this.parseRuleVersion,
    this.parserProfileId,
    this.parserOutcome,
    this.parserConfidence,
    this.parserNotes,
    this.userNote,
    required this.hasUserEdits,
    required this.isDeleted,
    this.reminderNotificationId,
    this.reminderSentAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || sourceAppId != null) {
      map['source_app_id'] = Variable<int>(sourceAppId);
    }
    if (!nullToAbsent || sourcePackageName != null) {
      map['source_package_name'] = Variable<String>(sourcePackageName);
    }
    if (!nullToAbsent || sourceAppLabel != null) {
      map['source_app_label'] = Variable<String>(sourceAppLabel);
    }
    if (!nullToAbsent || sourceNotificationKey != null) {
      map['source_notification_key'] = Variable<String>(sourceNotificationKey);
    }
    if (!nullToAbsent || sourceNotificationTag != null) {
      map['source_notification_tag'] = Variable<String>(sourceNotificationTag);
    }
    if (!nullToAbsent || payloadVersion != null) {
      map['payload_version'] = Variable<int>(payloadVersion);
    }
    if (!nullToAbsent || sourceChannelId != null) {
      map['source_channel_id'] = Variable<String>(sourceChannelId);
    }
    map['source_is_ongoing'] = Variable<bool>(sourceIsOngoing);
    if (!nullToAbsent || notificationFingerprint != null) {
      map['notification_fingerprint'] = Variable<String>(
        notificationFingerprint,
      );
    }
    if (!nullToAbsent || rawTitle != null) {
      map['raw_title'] = Variable<String>(rawTitle);
    }
    if (!nullToAbsent || rawBody != null) {
      map['raw_body'] = Variable<String>(rawBody);
    }
    if (!nullToAbsent || rawSubText != null) {
      map['raw_sub_text'] = Variable<String>(rawSubText);
    }
    if (!nullToAbsent || rawExtrasJson != null) {
      map['raw_extras_json'] = Variable<String>(rawExtrasJson);
    }
    if (!nullToAbsent || normalizedText != null) {
      map['normalized_text'] = Variable<String>(normalizedText);
    }
    if (!nullToAbsent || merchantDisplayName != null) {
      map['merchant_display_name'] = Variable<String>(merchantDisplayName);
    }
    if (!nullToAbsent || amountMinor != null) {
      map['amount_minor'] = Variable<int>(amountMinor);
    }
    if (!nullToAbsent || currencyCode != null) {
      map['currency_code'] = Variable<String>(currencyCode);
    }
    if (!nullToAbsent || occurredAt != null) {
      map['occurred_at'] = Variable<DateTime>(occurredAt);
    }
    map['captured_at'] = Variable<DateTime>(capturedAt);
    if (!nullToAbsent || categoryId != null) {
      map['category_id'] = Variable<int>(categoryId);
    }
    map['parse_status'] = Variable<String>(parseStatus);
    map['classification_status'] = Variable<String>(classificationStatus);
    map['reminder_status'] = Variable<String>(reminderStatus);
    if (!nullToAbsent || parseRuleVersion != null) {
      map['parse_rule_version'] = Variable<String>(parseRuleVersion);
    }
    if (!nullToAbsent || parserProfileId != null) {
      map['parser_profile_id'] = Variable<String>(parserProfileId);
    }
    if (!nullToAbsent || parserOutcome != null) {
      map['parser_outcome'] = Variable<String>(parserOutcome);
    }
    if (!nullToAbsent || parserConfidence != null) {
      map['parser_confidence'] = Variable<double>(parserConfidence);
    }
    if (!nullToAbsent || parserNotes != null) {
      map['parser_notes'] = Variable<String>(parserNotes);
    }
    if (!nullToAbsent || userNote != null) {
      map['user_note'] = Variable<String>(userNote);
    }
    map['has_user_edits'] = Variable<bool>(hasUserEdits);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || reminderNotificationId != null) {
      map['reminder_notification_id'] = Variable<int>(reminderNotificationId);
    }
    if (!nullToAbsent || reminderSentAt != null) {
      map['reminder_sent_at'] = Variable<DateTime>(reminderSentAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      sourceAppId: sourceAppId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAppId),
      sourcePackageName: sourcePackageName == null && nullToAbsent
          ? const Value.absent()
          : Value(sourcePackageName),
      sourceAppLabel: sourceAppLabel == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceAppLabel),
      sourceNotificationKey: sourceNotificationKey == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceNotificationKey),
      sourceNotificationTag: sourceNotificationTag == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceNotificationTag),
      payloadVersion: payloadVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(payloadVersion),
      sourceChannelId: sourceChannelId == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceChannelId),
      sourceIsOngoing: Value(sourceIsOngoing),
      notificationFingerprint: notificationFingerprint == null && nullToAbsent
          ? const Value.absent()
          : Value(notificationFingerprint),
      rawTitle: rawTitle == null && nullToAbsent
          ? const Value.absent()
          : Value(rawTitle),
      rawBody: rawBody == null && nullToAbsent
          ? const Value.absent()
          : Value(rawBody),
      rawSubText: rawSubText == null && nullToAbsent
          ? const Value.absent()
          : Value(rawSubText),
      rawExtrasJson: rawExtrasJson == null && nullToAbsent
          ? const Value.absent()
          : Value(rawExtrasJson),
      normalizedText: normalizedText == null && nullToAbsent
          ? const Value.absent()
          : Value(normalizedText),
      merchantDisplayName: merchantDisplayName == null && nullToAbsent
          ? const Value.absent()
          : Value(merchantDisplayName),
      amountMinor: amountMinor == null && nullToAbsent
          ? const Value.absent()
          : Value(amountMinor),
      currencyCode: currencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(currencyCode),
      occurredAt: occurredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(occurredAt),
      capturedAt: Value(capturedAt),
      categoryId: categoryId == null && nullToAbsent
          ? const Value.absent()
          : Value(categoryId),
      parseStatus: Value(parseStatus),
      classificationStatus: Value(classificationStatus),
      reminderStatus: Value(reminderStatus),
      parseRuleVersion: parseRuleVersion == null && nullToAbsent
          ? const Value.absent()
          : Value(parseRuleVersion),
      parserProfileId: parserProfileId == null && nullToAbsent
          ? const Value.absent()
          : Value(parserProfileId),
      parserOutcome: parserOutcome == null && nullToAbsent
          ? const Value.absent()
          : Value(parserOutcome),
      parserConfidence: parserConfidence == null && nullToAbsent
          ? const Value.absent()
          : Value(parserConfidence),
      parserNotes: parserNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(parserNotes),
      userNote: userNote == null && nullToAbsent
          ? const Value.absent()
          : Value(userNote),
      hasUserEdits: Value(hasUserEdits),
      isDeleted: Value(isDeleted),
      reminderNotificationId: reminderNotificationId == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderNotificationId),
      reminderSentAt: reminderSentAt == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderSentAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Transaction.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Transaction(
      id: serializer.fromJson<int>(json['id']),
      sourceAppId: serializer.fromJson<int?>(json['sourceAppId']),
      sourcePackageName: serializer.fromJson<String?>(
        json['sourcePackageName'],
      ),
      sourceAppLabel: serializer.fromJson<String?>(json['sourceAppLabel']),
      sourceNotificationKey: serializer.fromJson<String?>(
        json['sourceNotificationKey'],
      ),
      sourceNotificationTag: serializer.fromJson<String?>(
        json['sourceNotificationTag'],
      ),
      payloadVersion: serializer.fromJson<int?>(json['payloadVersion']),
      sourceChannelId: serializer.fromJson<String?>(json['sourceChannelId']),
      sourceIsOngoing: serializer.fromJson<bool>(json['sourceIsOngoing']),
      notificationFingerprint: serializer.fromJson<String?>(
        json['notificationFingerprint'],
      ),
      rawTitle: serializer.fromJson<String?>(json['rawTitle']),
      rawBody: serializer.fromJson<String?>(json['rawBody']),
      rawSubText: serializer.fromJson<String?>(json['rawSubText']),
      rawExtrasJson: serializer.fromJson<String?>(json['rawExtrasJson']),
      normalizedText: serializer.fromJson<String?>(json['normalizedText']),
      merchantDisplayName: serializer.fromJson<String?>(
        json['merchantDisplayName'],
      ),
      amountMinor: serializer.fromJson<int?>(json['amountMinor']),
      currencyCode: serializer.fromJson<String?>(json['currencyCode']),
      occurredAt: serializer.fromJson<DateTime?>(json['occurredAt']),
      capturedAt: serializer.fromJson<DateTime>(json['capturedAt']),
      categoryId: serializer.fromJson<int?>(json['categoryId']),
      parseStatus: serializer.fromJson<String>(json['parseStatus']),
      classificationStatus: serializer.fromJson<String>(
        json['classificationStatus'],
      ),
      reminderStatus: serializer.fromJson<String>(json['reminderStatus']),
      parseRuleVersion: serializer.fromJson<String?>(json['parseRuleVersion']),
      parserProfileId: serializer.fromJson<String?>(json['parserProfileId']),
      parserOutcome: serializer.fromJson<String?>(json['parserOutcome']),
      parserConfidence: serializer.fromJson<double?>(json['parserConfidence']),
      parserNotes: serializer.fromJson<String?>(json['parserNotes']),
      userNote: serializer.fromJson<String?>(json['userNote']),
      hasUserEdits: serializer.fromJson<bool>(json['hasUserEdits']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      reminderNotificationId: serializer.fromJson<int?>(
        json['reminderNotificationId'],
      ),
      reminderSentAt: serializer.fromJson<DateTime?>(json['reminderSentAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'sourceAppId': serializer.toJson<int?>(sourceAppId),
      'sourcePackageName': serializer.toJson<String?>(sourcePackageName),
      'sourceAppLabel': serializer.toJson<String?>(sourceAppLabel),
      'sourceNotificationKey': serializer.toJson<String?>(
        sourceNotificationKey,
      ),
      'sourceNotificationTag': serializer.toJson<String?>(
        sourceNotificationTag,
      ),
      'payloadVersion': serializer.toJson<int?>(payloadVersion),
      'sourceChannelId': serializer.toJson<String?>(sourceChannelId),
      'sourceIsOngoing': serializer.toJson<bool>(sourceIsOngoing),
      'notificationFingerprint': serializer.toJson<String?>(
        notificationFingerprint,
      ),
      'rawTitle': serializer.toJson<String?>(rawTitle),
      'rawBody': serializer.toJson<String?>(rawBody),
      'rawSubText': serializer.toJson<String?>(rawSubText),
      'rawExtrasJson': serializer.toJson<String?>(rawExtrasJson),
      'normalizedText': serializer.toJson<String?>(normalizedText),
      'merchantDisplayName': serializer.toJson<String?>(merchantDisplayName),
      'amountMinor': serializer.toJson<int?>(amountMinor),
      'currencyCode': serializer.toJson<String?>(currencyCode),
      'occurredAt': serializer.toJson<DateTime?>(occurredAt),
      'capturedAt': serializer.toJson<DateTime>(capturedAt),
      'categoryId': serializer.toJson<int?>(categoryId),
      'parseStatus': serializer.toJson<String>(parseStatus),
      'classificationStatus': serializer.toJson<String>(classificationStatus),
      'reminderStatus': serializer.toJson<String>(reminderStatus),
      'parseRuleVersion': serializer.toJson<String?>(parseRuleVersion),
      'parserProfileId': serializer.toJson<String?>(parserProfileId),
      'parserOutcome': serializer.toJson<String?>(parserOutcome),
      'parserConfidence': serializer.toJson<double?>(parserConfidence),
      'parserNotes': serializer.toJson<String?>(parserNotes),
      'userNote': serializer.toJson<String?>(userNote),
      'hasUserEdits': serializer.toJson<bool>(hasUserEdits),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'reminderNotificationId': serializer.toJson<int?>(reminderNotificationId),
      'reminderSentAt': serializer.toJson<DateTime?>(reminderSentAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Transaction copyWith({
    int? id,
    Value<int?> sourceAppId = const Value.absent(),
    Value<String?> sourcePackageName = const Value.absent(),
    Value<String?> sourceAppLabel = const Value.absent(),
    Value<String?> sourceNotificationKey = const Value.absent(),
    Value<String?> sourceNotificationTag = const Value.absent(),
    Value<int?> payloadVersion = const Value.absent(),
    Value<String?> sourceChannelId = const Value.absent(),
    bool? sourceIsOngoing,
    Value<String?> notificationFingerprint = const Value.absent(),
    Value<String?> rawTitle = const Value.absent(),
    Value<String?> rawBody = const Value.absent(),
    Value<String?> rawSubText = const Value.absent(),
    Value<String?> rawExtrasJson = const Value.absent(),
    Value<String?> normalizedText = const Value.absent(),
    Value<String?> merchantDisplayName = const Value.absent(),
    Value<int?> amountMinor = const Value.absent(),
    Value<String?> currencyCode = const Value.absent(),
    Value<DateTime?> occurredAt = const Value.absent(),
    DateTime? capturedAt,
    Value<int?> categoryId = const Value.absent(),
    String? parseStatus,
    String? classificationStatus,
    String? reminderStatus,
    Value<String?> parseRuleVersion = const Value.absent(),
    Value<String?> parserProfileId = const Value.absent(),
    Value<String?> parserOutcome = const Value.absent(),
    Value<double?> parserConfidence = const Value.absent(),
    Value<String?> parserNotes = const Value.absent(),
    Value<String?> userNote = const Value.absent(),
    bool? hasUserEdits,
    bool? isDeleted,
    Value<int?> reminderNotificationId = const Value.absent(),
    Value<DateTime?> reminderSentAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Transaction(
    id: id ?? this.id,
    sourceAppId: sourceAppId.present ? sourceAppId.value : this.sourceAppId,
    sourcePackageName: sourcePackageName.present
        ? sourcePackageName.value
        : this.sourcePackageName,
    sourceAppLabel: sourceAppLabel.present
        ? sourceAppLabel.value
        : this.sourceAppLabel,
    sourceNotificationKey: sourceNotificationKey.present
        ? sourceNotificationKey.value
        : this.sourceNotificationKey,
    sourceNotificationTag: sourceNotificationTag.present
        ? sourceNotificationTag.value
        : this.sourceNotificationTag,
    payloadVersion: payloadVersion.present
        ? payloadVersion.value
        : this.payloadVersion,
    sourceChannelId: sourceChannelId.present
        ? sourceChannelId.value
        : this.sourceChannelId,
    sourceIsOngoing: sourceIsOngoing ?? this.sourceIsOngoing,
    notificationFingerprint: notificationFingerprint.present
        ? notificationFingerprint.value
        : this.notificationFingerprint,
    rawTitle: rawTitle.present ? rawTitle.value : this.rawTitle,
    rawBody: rawBody.present ? rawBody.value : this.rawBody,
    rawSubText: rawSubText.present ? rawSubText.value : this.rawSubText,
    rawExtrasJson: rawExtrasJson.present
        ? rawExtrasJson.value
        : this.rawExtrasJson,
    normalizedText: normalizedText.present
        ? normalizedText.value
        : this.normalizedText,
    merchantDisplayName: merchantDisplayName.present
        ? merchantDisplayName.value
        : this.merchantDisplayName,
    amountMinor: amountMinor.present ? amountMinor.value : this.amountMinor,
    currencyCode: currencyCode.present ? currencyCode.value : this.currencyCode,
    occurredAt: occurredAt.present ? occurredAt.value : this.occurredAt,
    capturedAt: capturedAt ?? this.capturedAt,
    categoryId: categoryId.present ? categoryId.value : this.categoryId,
    parseStatus: parseStatus ?? this.parseStatus,
    classificationStatus: classificationStatus ?? this.classificationStatus,
    reminderStatus: reminderStatus ?? this.reminderStatus,
    parseRuleVersion: parseRuleVersion.present
        ? parseRuleVersion.value
        : this.parseRuleVersion,
    parserProfileId: parserProfileId.present
        ? parserProfileId.value
        : this.parserProfileId,
    parserOutcome: parserOutcome.present
        ? parserOutcome.value
        : this.parserOutcome,
    parserConfidence: parserConfidence.present
        ? parserConfidence.value
        : this.parserConfidence,
    parserNotes: parserNotes.present ? parserNotes.value : this.parserNotes,
    userNote: userNote.present ? userNote.value : this.userNote,
    hasUserEdits: hasUserEdits ?? this.hasUserEdits,
    isDeleted: isDeleted ?? this.isDeleted,
    reminderNotificationId: reminderNotificationId.present
        ? reminderNotificationId.value
        : this.reminderNotificationId,
    reminderSentAt: reminderSentAt.present
        ? reminderSentAt.value
        : this.reminderSentAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Transaction copyWithCompanion(TransactionsCompanion data) {
    return Transaction(
      id: data.id.present ? data.id.value : this.id,
      sourceAppId: data.sourceAppId.present
          ? data.sourceAppId.value
          : this.sourceAppId,
      sourcePackageName: data.sourcePackageName.present
          ? data.sourcePackageName.value
          : this.sourcePackageName,
      sourceAppLabel: data.sourceAppLabel.present
          ? data.sourceAppLabel.value
          : this.sourceAppLabel,
      sourceNotificationKey: data.sourceNotificationKey.present
          ? data.sourceNotificationKey.value
          : this.sourceNotificationKey,
      sourceNotificationTag: data.sourceNotificationTag.present
          ? data.sourceNotificationTag.value
          : this.sourceNotificationTag,
      payloadVersion: data.payloadVersion.present
          ? data.payloadVersion.value
          : this.payloadVersion,
      sourceChannelId: data.sourceChannelId.present
          ? data.sourceChannelId.value
          : this.sourceChannelId,
      sourceIsOngoing: data.sourceIsOngoing.present
          ? data.sourceIsOngoing.value
          : this.sourceIsOngoing,
      notificationFingerprint: data.notificationFingerprint.present
          ? data.notificationFingerprint.value
          : this.notificationFingerprint,
      rawTitle: data.rawTitle.present ? data.rawTitle.value : this.rawTitle,
      rawBody: data.rawBody.present ? data.rawBody.value : this.rawBody,
      rawSubText: data.rawSubText.present
          ? data.rawSubText.value
          : this.rawSubText,
      rawExtrasJson: data.rawExtrasJson.present
          ? data.rawExtrasJson.value
          : this.rawExtrasJson,
      normalizedText: data.normalizedText.present
          ? data.normalizedText.value
          : this.normalizedText,
      merchantDisplayName: data.merchantDisplayName.present
          ? data.merchantDisplayName.value
          : this.merchantDisplayName,
      amountMinor: data.amountMinor.present
          ? data.amountMinor.value
          : this.amountMinor,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      occurredAt: data.occurredAt.present
          ? data.occurredAt.value
          : this.occurredAt,
      capturedAt: data.capturedAt.present
          ? data.capturedAt.value
          : this.capturedAt,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      parseStatus: data.parseStatus.present
          ? data.parseStatus.value
          : this.parseStatus,
      classificationStatus: data.classificationStatus.present
          ? data.classificationStatus.value
          : this.classificationStatus,
      reminderStatus: data.reminderStatus.present
          ? data.reminderStatus.value
          : this.reminderStatus,
      parseRuleVersion: data.parseRuleVersion.present
          ? data.parseRuleVersion.value
          : this.parseRuleVersion,
      parserProfileId: data.parserProfileId.present
          ? data.parserProfileId.value
          : this.parserProfileId,
      parserOutcome: data.parserOutcome.present
          ? data.parserOutcome.value
          : this.parserOutcome,
      parserConfidence: data.parserConfidence.present
          ? data.parserConfidence.value
          : this.parserConfidence,
      parserNotes: data.parserNotes.present
          ? data.parserNotes.value
          : this.parserNotes,
      userNote: data.userNote.present ? data.userNote.value : this.userNote,
      hasUserEdits: data.hasUserEdits.present
          ? data.hasUserEdits.value
          : this.hasUserEdits,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      reminderNotificationId: data.reminderNotificationId.present
          ? data.reminderNotificationId.value
          : this.reminderNotificationId,
      reminderSentAt: data.reminderSentAt.present
          ? data.reminderSentAt.value
          : this.reminderSentAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Transaction(')
          ..write('id: $id, ')
          ..write('sourceAppId: $sourceAppId, ')
          ..write('sourcePackageName: $sourcePackageName, ')
          ..write('sourceAppLabel: $sourceAppLabel, ')
          ..write('sourceNotificationKey: $sourceNotificationKey, ')
          ..write('sourceNotificationTag: $sourceNotificationTag, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('sourceChannelId: $sourceChannelId, ')
          ..write('sourceIsOngoing: $sourceIsOngoing, ')
          ..write('notificationFingerprint: $notificationFingerprint, ')
          ..write('rawTitle: $rawTitle, ')
          ..write('rawBody: $rawBody, ')
          ..write('rawSubText: $rawSubText, ')
          ..write('rawExtrasJson: $rawExtrasJson, ')
          ..write('normalizedText: $normalizedText, ')
          ..write('merchantDisplayName: $merchantDisplayName, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('categoryId: $categoryId, ')
          ..write('parseStatus: $parseStatus, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('reminderStatus: $reminderStatus, ')
          ..write('parseRuleVersion: $parseRuleVersion, ')
          ..write('parserProfileId: $parserProfileId, ')
          ..write('parserOutcome: $parserOutcome, ')
          ..write('parserConfidence: $parserConfidence, ')
          ..write('parserNotes: $parserNotes, ')
          ..write('userNote: $userNote, ')
          ..write('hasUserEdits: $hasUserEdits, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('reminderNotificationId: $reminderNotificationId, ')
          ..write('reminderSentAt: $reminderSentAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    sourceAppId,
    sourcePackageName,
    sourceAppLabel,
    sourceNotificationKey,
    sourceNotificationTag,
    payloadVersion,
    sourceChannelId,
    sourceIsOngoing,
    notificationFingerprint,
    rawTitle,
    rawBody,
    rawSubText,
    rawExtrasJson,
    normalizedText,
    merchantDisplayName,
    amountMinor,
    currencyCode,
    occurredAt,
    capturedAt,
    categoryId,
    parseStatus,
    classificationStatus,
    reminderStatus,
    parseRuleVersion,
    parserProfileId,
    parserOutcome,
    parserConfidence,
    parserNotes,
    userNote,
    hasUserEdits,
    isDeleted,
    reminderNotificationId,
    reminderSentAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Transaction &&
          other.id == this.id &&
          other.sourceAppId == this.sourceAppId &&
          other.sourcePackageName == this.sourcePackageName &&
          other.sourceAppLabel == this.sourceAppLabel &&
          other.sourceNotificationKey == this.sourceNotificationKey &&
          other.sourceNotificationTag == this.sourceNotificationTag &&
          other.payloadVersion == this.payloadVersion &&
          other.sourceChannelId == this.sourceChannelId &&
          other.sourceIsOngoing == this.sourceIsOngoing &&
          other.notificationFingerprint == this.notificationFingerprint &&
          other.rawTitle == this.rawTitle &&
          other.rawBody == this.rawBody &&
          other.rawSubText == this.rawSubText &&
          other.rawExtrasJson == this.rawExtrasJson &&
          other.normalizedText == this.normalizedText &&
          other.merchantDisplayName == this.merchantDisplayName &&
          other.amountMinor == this.amountMinor &&
          other.currencyCode == this.currencyCode &&
          other.occurredAt == this.occurredAt &&
          other.capturedAt == this.capturedAt &&
          other.categoryId == this.categoryId &&
          other.parseStatus == this.parseStatus &&
          other.classificationStatus == this.classificationStatus &&
          other.reminderStatus == this.reminderStatus &&
          other.parseRuleVersion == this.parseRuleVersion &&
          other.parserProfileId == this.parserProfileId &&
          other.parserOutcome == this.parserOutcome &&
          other.parserConfidence == this.parserConfidence &&
          other.parserNotes == this.parserNotes &&
          other.userNote == this.userNote &&
          other.hasUserEdits == this.hasUserEdits &&
          other.isDeleted == this.isDeleted &&
          other.reminderNotificationId == this.reminderNotificationId &&
          other.reminderSentAt == this.reminderSentAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class TransactionsCompanion extends UpdateCompanion<Transaction> {
  final Value<int> id;
  final Value<int?> sourceAppId;
  final Value<String?> sourcePackageName;
  final Value<String?> sourceAppLabel;
  final Value<String?> sourceNotificationKey;
  final Value<String?> sourceNotificationTag;
  final Value<int?> payloadVersion;
  final Value<String?> sourceChannelId;
  final Value<bool> sourceIsOngoing;
  final Value<String?> notificationFingerprint;
  final Value<String?> rawTitle;
  final Value<String?> rawBody;
  final Value<String?> rawSubText;
  final Value<String?> rawExtrasJson;
  final Value<String?> normalizedText;
  final Value<String?> merchantDisplayName;
  final Value<int?> amountMinor;
  final Value<String?> currencyCode;
  final Value<DateTime?> occurredAt;
  final Value<DateTime> capturedAt;
  final Value<int?> categoryId;
  final Value<String> parseStatus;
  final Value<String> classificationStatus;
  final Value<String> reminderStatus;
  final Value<String?> parseRuleVersion;
  final Value<String?> parserProfileId;
  final Value<String?> parserOutcome;
  final Value<double?> parserConfidence;
  final Value<String?> parserNotes;
  final Value<String?> userNote;
  final Value<bool> hasUserEdits;
  final Value<bool> isDeleted;
  final Value<int?> reminderNotificationId;
  final Value<DateTime?> reminderSentAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.sourceAppId = const Value.absent(),
    this.sourcePackageName = const Value.absent(),
    this.sourceAppLabel = const Value.absent(),
    this.sourceNotificationKey = const Value.absent(),
    this.sourceNotificationTag = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    this.sourceChannelId = const Value.absent(),
    this.sourceIsOngoing = const Value.absent(),
    this.notificationFingerprint = const Value.absent(),
    this.rawTitle = const Value.absent(),
    this.rawBody = const Value.absent(),
    this.rawSubText = const Value.absent(),
    this.rawExtrasJson = const Value.absent(),
    this.normalizedText = const Value.absent(),
    this.merchantDisplayName = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.parseStatus = const Value.absent(),
    this.classificationStatus = const Value.absent(),
    this.reminderStatus = const Value.absent(),
    this.parseRuleVersion = const Value.absent(),
    this.parserProfileId = const Value.absent(),
    this.parserOutcome = const Value.absent(),
    this.parserConfidence = const Value.absent(),
    this.parserNotes = const Value.absent(),
    this.userNote = const Value.absent(),
    this.hasUserEdits = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.reminderNotificationId = const Value.absent(),
    this.reminderSentAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    this.sourceAppId = const Value.absent(),
    this.sourcePackageName = const Value.absent(),
    this.sourceAppLabel = const Value.absent(),
    this.sourceNotificationKey = const Value.absent(),
    this.sourceNotificationTag = const Value.absent(),
    this.payloadVersion = const Value.absent(),
    this.sourceChannelId = const Value.absent(),
    this.sourceIsOngoing = const Value.absent(),
    this.notificationFingerprint = const Value.absent(),
    this.rawTitle = const Value.absent(),
    this.rawBody = const Value.absent(),
    this.rawSubText = const Value.absent(),
    this.rawExtrasJson = const Value.absent(),
    this.normalizedText = const Value.absent(),
    this.merchantDisplayName = const Value.absent(),
    this.amountMinor = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.occurredAt = const Value.absent(),
    this.capturedAt = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.parseStatus = const Value.absent(),
    this.classificationStatus = const Value.absent(),
    this.reminderStatus = const Value.absent(),
    this.parseRuleVersion = const Value.absent(),
    this.parserProfileId = const Value.absent(),
    this.parserOutcome = const Value.absent(),
    this.parserConfidence = const Value.absent(),
    this.parserNotes = const Value.absent(),
    this.userNote = const Value.absent(),
    this.hasUserEdits = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.reminderNotificationId = const Value.absent(),
    this.reminderSentAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<Transaction> custom({
    Expression<int>? id,
    Expression<int>? sourceAppId,
    Expression<String>? sourcePackageName,
    Expression<String>? sourceAppLabel,
    Expression<String>? sourceNotificationKey,
    Expression<String>? sourceNotificationTag,
    Expression<int>? payloadVersion,
    Expression<String>? sourceChannelId,
    Expression<bool>? sourceIsOngoing,
    Expression<String>? notificationFingerprint,
    Expression<String>? rawTitle,
    Expression<String>? rawBody,
    Expression<String>? rawSubText,
    Expression<String>? rawExtrasJson,
    Expression<String>? normalizedText,
    Expression<String>? merchantDisplayName,
    Expression<int>? amountMinor,
    Expression<String>? currencyCode,
    Expression<DateTime>? occurredAt,
    Expression<DateTime>? capturedAt,
    Expression<int>? categoryId,
    Expression<String>? parseStatus,
    Expression<String>? classificationStatus,
    Expression<String>? reminderStatus,
    Expression<String>? parseRuleVersion,
    Expression<String>? parserProfileId,
    Expression<String>? parserOutcome,
    Expression<double>? parserConfidence,
    Expression<String>? parserNotes,
    Expression<String>? userNote,
    Expression<bool>? hasUserEdits,
    Expression<bool>? isDeleted,
    Expression<int>? reminderNotificationId,
    Expression<DateTime>? reminderSentAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sourceAppId != null) 'source_app_id': sourceAppId,
      if (sourcePackageName != null) 'source_package_name': sourcePackageName,
      if (sourceAppLabel != null) 'source_app_label': sourceAppLabel,
      if (sourceNotificationKey != null)
        'source_notification_key': sourceNotificationKey,
      if (sourceNotificationTag != null)
        'source_notification_tag': sourceNotificationTag,
      if (payloadVersion != null) 'payload_version': payloadVersion,
      if (sourceChannelId != null) 'source_channel_id': sourceChannelId,
      if (sourceIsOngoing != null) 'source_is_ongoing': sourceIsOngoing,
      if (notificationFingerprint != null)
        'notification_fingerprint': notificationFingerprint,
      if (rawTitle != null) 'raw_title': rawTitle,
      if (rawBody != null) 'raw_body': rawBody,
      if (rawSubText != null) 'raw_sub_text': rawSubText,
      if (rawExtrasJson != null) 'raw_extras_json': rawExtrasJson,
      if (normalizedText != null) 'normalized_text': normalizedText,
      if (merchantDisplayName != null)
        'merchant_display_name': merchantDisplayName,
      if (amountMinor != null) 'amount_minor': amountMinor,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (occurredAt != null) 'occurred_at': occurredAt,
      if (capturedAt != null) 'captured_at': capturedAt,
      if (categoryId != null) 'category_id': categoryId,
      if (parseStatus != null) 'parse_status': parseStatus,
      if (classificationStatus != null)
        'classification_status': classificationStatus,
      if (reminderStatus != null) 'reminder_status': reminderStatus,
      if (parseRuleVersion != null) 'parse_rule_version': parseRuleVersion,
      if (parserProfileId != null) 'parser_profile_id': parserProfileId,
      if (parserOutcome != null) 'parser_outcome': parserOutcome,
      if (parserConfidence != null) 'parser_confidence': parserConfidence,
      if (parserNotes != null) 'parser_notes': parserNotes,
      if (userNote != null) 'user_note': userNote,
      if (hasUserEdits != null) 'has_user_edits': hasUserEdits,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (reminderNotificationId != null)
        'reminder_notification_id': reminderNotificationId,
      if (reminderSentAt != null) 'reminder_sent_at': reminderSentAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<int?>? sourceAppId,
    Value<String?>? sourcePackageName,
    Value<String?>? sourceAppLabel,
    Value<String?>? sourceNotificationKey,
    Value<String?>? sourceNotificationTag,
    Value<int?>? payloadVersion,
    Value<String?>? sourceChannelId,
    Value<bool>? sourceIsOngoing,
    Value<String?>? notificationFingerprint,
    Value<String?>? rawTitle,
    Value<String?>? rawBody,
    Value<String?>? rawSubText,
    Value<String?>? rawExtrasJson,
    Value<String?>? normalizedText,
    Value<String?>? merchantDisplayName,
    Value<int?>? amountMinor,
    Value<String?>? currencyCode,
    Value<DateTime?>? occurredAt,
    Value<DateTime>? capturedAt,
    Value<int?>? categoryId,
    Value<String>? parseStatus,
    Value<String>? classificationStatus,
    Value<String>? reminderStatus,
    Value<String?>? parseRuleVersion,
    Value<String?>? parserProfileId,
    Value<String?>? parserOutcome,
    Value<double?>? parserConfidence,
    Value<String?>? parserNotes,
    Value<String?>? userNote,
    Value<bool>? hasUserEdits,
    Value<bool>? isDeleted,
    Value<int?>? reminderNotificationId,
    Value<DateTime?>? reminderSentAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      sourceAppId: sourceAppId ?? this.sourceAppId,
      sourcePackageName: sourcePackageName ?? this.sourcePackageName,
      sourceAppLabel: sourceAppLabel ?? this.sourceAppLabel,
      sourceNotificationKey:
          sourceNotificationKey ?? this.sourceNotificationKey,
      sourceNotificationTag:
          sourceNotificationTag ?? this.sourceNotificationTag,
      payloadVersion: payloadVersion ?? this.payloadVersion,
      sourceChannelId: sourceChannelId ?? this.sourceChannelId,
      sourceIsOngoing: sourceIsOngoing ?? this.sourceIsOngoing,
      notificationFingerprint:
          notificationFingerprint ?? this.notificationFingerprint,
      rawTitle: rawTitle ?? this.rawTitle,
      rawBody: rawBody ?? this.rawBody,
      rawSubText: rawSubText ?? this.rawSubText,
      rawExtrasJson: rawExtrasJson ?? this.rawExtrasJson,
      normalizedText: normalizedText ?? this.normalizedText,
      merchantDisplayName: merchantDisplayName ?? this.merchantDisplayName,
      amountMinor: amountMinor ?? this.amountMinor,
      currencyCode: currencyCode ?? this.currencyCode,
      occurredAt: occurredAt ?? this.occurredAt,
      capturedAt: capturedAt ?? this.capturedAt,
      categoryId: categoryId ?? this.categoryId,
      parseStatus: parseStatus ?? this.parseStatus,
      classificationStatus: classificationStatus ?? this.classificationStatus,
      reminderStatus: reminderStatus ?? this.reminderStatus,
      parseRuleVersion: parseRuleVersion ?? this.parseRuleVersion,
      parserProfileId: parserProfileId ?? this.parserProfileId,
      parserOutcome: parserOutcome ?? this.parserOutcome,
      parserConfidence: parserConfidence ?? this.parserConfidence,
      parserNotes: parserNotes ?? this.parserNotes,
      userNote: userNote ?? this.userNote,
      hasUserEdits: hasUserEdits ?? this.hasUserEdits,
      isDeleted: isDeleted ?? this.isDeleted,
      reminderNotificationId:
          reminderNotificationId ?? this.reminderNotificationId,
      reminderSentAt: reminderSentAt ?? this.reminderSentAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (sourceAppId.present) {
      map['source_app_id'] = Variable<int>(sourceAppId.value);
    }
    if (sourcePackageName.present) {
      map['source_package_name'] = Variable<String>(sourcePackageName.value);
    }
    if (sourceAppLabel.present) {
      map['source_app_label'] = Variable<String>(sourceAppLabel.value);
    }
    if (sourceNotificationKey.present) {
      map['source_notification_key'] = Variable<String>(
        sourceNotificationKey.value,
      );
    }
    if (sourceNotificationTag.present) {
      map['source_notification_tag'] = Variable<String>(
        sourceNotificationTag.value,
      );
    }
    if (payloadVersion.present) {
      map['payload_version'] = Variable<int>(payloadVersion.value);
    }
    if (sourceChannelId.present) {
      map['source_channel_id'] = Variable<String>(sourceChannelId.value);
    }
    if (sourceIsOngoing.present) {
      map['source_is_ongoing'] = Variable<bool>(sourceIsOngoing.value);
    }
    if (notificationFingerprint.present) {
      map['notification_fingerprint'] = Variable<String>(
        notificationFingerprint.value,
      );
    }
    if (rawTitle.present) {
      map['raw_title'] = Variable<String>(rawTitle.value);
    }
    if (rawBody.present) {
      map['raw_body'] = Variable<String>(rawBody.value);
    }
    if (rawSubText.present) {
      map['raw_sub_text'] = Variable<String>(rawSubText.value);
    }
    if (rawExtrasJson.present) {
      map['raw_extras_json'] = Variable<String>(rawExtrasJson.value);
    }
    if (normalizedText.present) {
      map['normalized_text'] = Variable<String>(normalizedText.value);
    }
    if (merchantDisplayName.present) {
      map['merchant_display_name'] = Variable<String>(
        merchantDisplayName.value,
      );
    }
    if (amountMinor.present) {
      map['amount_minor'] = Variable<int>(amountMinor.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    if (capturedAt.present) {
      map['captured_at'] = Variable<DateTime>(capturedAt.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (parseStatus.present) {
      map['parse_status'] = Variable<String>(parseStatus.value);
    }
    if (classificationStatus.present) {
      map['classification_status'] = Variable<String>(
        classificationStatus.value,
      );
    }
    if (reminderStatus.present) {
      map['reminder_status'] = Variable<String>(reminderStatus.value);
    }
    if (parseRuleVersion.present) {
      map['parse_rule_version'] = Variable<String>(parseRuleVersion.value);
    }
    if (parserProfileId.present) {
      map['parser_profile_id'] = Variable<String>(parserProfileId.value);
    }
    if (parserOutcome.present) {
      map['parser_outcome'] = Variable<String>(parserOutcome.value);
    }
    if (parserConfidence.present) {
      map['parser_confidence'] = Variable<double>(parserConfidence.value);
    }
    if (parserNotes.present) {
      map['parser_notes'] = Variable<String>(parserNotes.value);
    }
    if (userNote.present) {
      map['user_note'] = Variable<String>(userNote.value);
    }
    if (hasUserEdits.present) {
      map['has_user_edits'] = Variable<bool>(hasUserEdits.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (reminderNotificationId.present) {
      map['reminder_notification_id'] = Variable<int>(
        reminderNotificationId.value,
      );
    }
    if (reminderSentAt.present) {
      map['reminder_sent_at'] = Variable<DateTime>(reminderSentAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('sourceAppId: $sourceAppId, ')
          ..write('sourcePackageName: $sourcePackageName, ')
          ..write('sourceAppLabel: $sourceAppLabel, ')
          ..write('sourceNotificationKey: $sourceNotificationKey, ')
          ..write('sourceNotificationTag: $sourceNotificationTag, ')
          ..write('payloadVersion: $payloadVersion, ')
          ..write('sourceChannelId: $sourceChannelId, ')
          ..write('sourceIsOngoing: $sourceIsOngoing, ')
          ..write('notificationFingerprint: $notificationFingerprint, ')
          ..write('rawTitle: $rawTitle, ')
          ..write('rawBody: $rawBody, ')
          ..write('rawSubText: $rawSubText, ')
          ..write('rawExtrasJson: $rawExtrasJson, ')
          ..write('normalizedText: $normalizedText, ')
          ..write('merchantDisplayName: $merchantDisplayName, ')
          ..write('amountMinor: $amountMinor, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('occurredAt: $occurredAt, ')
          ..write('capturedAt: $capturedAt, ')
          ..write('categoryId: $categoryId, ')
          ..write('parseStatus: $parseStatus, ')
          ..write('classificationStatus: $classificationStatus, ')
          ..write('reminderStatus: $reminderStatus, ')
          ..write('parseRuleVersion: $parseRuleVersion, ')
          ..write('parserProfileId: $parserProfileId, ')
          ..write('parserOutcome: $parserOutcome, ')
          ..write('parserConfidence: $parserConfidence, ')
          ..write('parserNotes: $parserNotes, ')
          ..write('userNote: $userNote, ')
          ..write('hasUserEdits: $hasUserEdits, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('reminderNotificationId: $reminderNotificationId, ')
          ..write('reminderSentAt: $reminderSentAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $AppPreferencesTable extends AppPreferences
    with TableInfo<$AppPreferencesTable, AppPreference> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppPreferencesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _hasCompletedOnboardingMeta =
      const VerificationMeta('hasCompletedOnboarding');
  @override
  late final GeneratedColumn<bool> hasCompletedOnboarding =
      GeneratedColumn<bool>(
        'has_completed_onboarding',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_completed_onboarding" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _hasSeenPrivacyPrimerMeta =
      const VerificationMeta('hasSeenPrivacyPrimer');
  @override
  late final GeneratedColumn<bool> hasSeenPrivacyPrimer = GeneratedColumn<bool>(
    'has_seen_privacy_primer',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("has_seen_privacy_primer" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasSeenNotificationPrimerMeta =
      const VerificationMeta('hasSeenNotificationPrimer');
  @override
  late final GeneratedColumn<bool> hasSeenNotificationPrimer =
      GeneratedColumn<bool>(
        'has_seen_notification_primer',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_seen_notification_primer" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _monitoredAppsConfiguredMeta =
      const VerificationMeta('monitoredAppsConfigured');
  @override
  late final GeneratedColumn<bool> monitoredAppsConfigured =
      GeneratedColumn<bool>(
        'monitored_apps_configured',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("monitored_apps_configured" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _defaultCurrencyCodeMeta =
      const VerificationMeta('defaultCurrencyCode');
  @override
  late final GeneratedColumn<String> defaultCurrencyCode =
      GeneratedColumn<String>(
        'default_currency_code',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _themePreferenceMeta = const VerificationMeta(
    'themePreference',
  );
  @override
  late final GeneratedColumn<String> themePreference = GeneratedColumn<String>(
    'theme_preference',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _lastCategorySeededAtMeta =
      const VerificationMeta('lastCategorySeededAt');
  @override
  late final GeneratedColumn<DateTime> lastCategorySeededAt =
      GeneratedColumn<DateTime>(
        'last_category_seeded_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    hasCompletedOnboarding,
    hasSeenPrivacyPrimer,
    hasSeenNotificationPrimer,
    monitoredAppsConfigured,
    defaultCurrencyCode,
    themePreference,
    lastCategorySeededAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_preferences';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppPreference> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('has_completed_onboarding')) {
      context.handle(
        _hasCompletedOnboardingMeta,
        hasCompletedOnboarding.isAcceptableOrUnknown(
          data['has_completed_onboarding']!,
          _hasCompletedOnboardingMeta,
        ),
      );
    }
    if (data.containsKey('has_seen_privacy_primer')) {
      context.handle(
        _hasSeenPrivacyPrimerMeta,
        hasSeenPrivacyPrimer.isAcceptableOrUnknown(
          data['has_seen_privacy_primer']!,
          _hasSeenPrivacyPrimerMeta,
        ),
      );
    }
    if (data.containsKey('has_seen_notification_primer')) {
      context.handle(
        _hasSeenNotificationPrimerMeta,
        hasSeenNotificationPrimer.isAcceptableOrUnknown(
          data['has_seen_notification_primer']!,
          _hasSeenNotificationPrimerMeta,
        ),
      );
    }
    if (data.containsKey('monitored_apps_configured')) {
      context.handle(
        _monitoredAppsConfiguredMeta,
        monitoredAppsConfigured.isAcceptableOrUnknown(
          data['monitored_apps_configured']!,
          _monitoredAppsConfiguredMeta,
        ),
      );
    }
    if (data.containsKey('default_currency_code')) {
      context.handle(
        _defaultCurrencyCodeMeta,
        defaultCurrencyCode.isAcceptableOrUnknown(
          data['default_currency_code']!,
          _defaultCurrencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('theme_preference')) {
      context.handle(
        _themePreferenceMeta,
        themePreference.isAcceptableOrUnknown(
          data['theme_preference']!,
          _themePreferenceMeta,
        ),
      );
    }
    if (data.containsKey('last_category_seeded_at')) {
      context.handle(
        _lastCategorySeededAtMeta,
        lastCategorySeededAt.isAcceptableOrUnknown(
          data['last_category_seeded_at']!,
          _lastCategorySeededAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppPreference map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppPreference(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      hasCompletedOnboarding: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_completed_onboarding'],
      )!,
      hasSeenPrivacyPrimer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_seen_privacy_primer'],
      )!,
      hasSeenNotificationPrimer: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_seen_notification_primer'],
      )!,
      monitoredAppsConfigured: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}monitored_apps_configured'],
      )!,
      defaultCurrencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}default_currency_code'],
      ),
      themePreference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_preference'],
      )!,
      lastCategorySeededAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_category_seeded_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppPreferencesTable createAlias(String alias) {
    return $AppPreferencesTable(attachedDatabase, alias);
  }
}

class AppPreference extends DataClass implements Insertable<AppPreference> {
  final int id;
  final bool hasCompletedOnboarding;
  final bool hasSeenPrivacyPrimer;
  final bool hasSeenNotificationPrimer;
  final bool monitoredAppsConfigured;
  final String? defaultCurrencyCode;
  final String themePreference;
  final DateTime? lastCategorySeededAt;
  final DateTime createdAt;
  final DateTime updatedAt;
  const AppPreference({
    required this.id,
    required this.hasCompletedOnboarding,
    required this.hasSeenPrivacyPrimer,
    required this.hasSeenNotificationPrimer,
    required this.monitoredAppsConfigured,
    this.defaultCurrencyCode,
    required this.themePreference,
    this.lastCategorySeededAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['has_completed_onboarding'] = Variable<bool>(hasCompletedOnboarding);
    map['has_seen_privacy_primer'] = Variable<bool>(hasSeenPrivacyPrimer);
    map['has_seen_notification_primer'] = Variable<bool>(
      hasSeenNotificationPrimer,
    );
    map['monitored_apps_configured'] = Variable<bool>(monitoredAppsConfigured);
    if (!nullToAbsent || defaultCurrencyCode != null) {
      map['default_currency_code'] = Variable<String>(defaultCurrencyCode);
    }
    map['theme_preference'] = Variable<String>(themePreference);
    if (!nullToAbsent || lastCategorySeededAt != null) {
      map['last_category_seeded_at'] = Variable<DateTime>(lastCategorySeededAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppPreferencesCompanion toCompanion(bool nullToAbsent) {
    return AppPreferencesCompanion(
      id: Value(id),
      hasCompletedOnboarding: Value(hasCompletedOnboarding),
      hasSeenPrivacyPrimer: Value(hasSeenPrivacyPrimer),
      hasSeenNotificationPrimer: Value(hasSeenNotificationPrimer),
      monitoredAppsConfigured: Value(monitoredAppsConfigured),
      defaultCurrencyCode: defaultCurrencyCode == null && nullToAbsent
          ? const Value.absent()
          : Value(defaultCurrencyCode),
      themePreference: Value(themePreference),
      lastCategorySeededAt: lastCategorySeededAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCategorySeededAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppPreference.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppPreference(
      id: serializer.fromJson<int>(json['id']),
      hasCompletedOnboarding: serializer.fromJson<bool>(
        json['hasCompletedOnboarding'],
      ),
      hasSeenPrivacyPrimer: serializer.fromJson<bool>(
        json['hasSeenPrivacyPrimer'],
      ),
      hasSeenNotificationPrimer: serializer.fromJson<bool>(
        json['hasSeenNotificationPrimer'],
      ),
      monitoredAppsConfigured: serializer.fromJson<bool>(
        json['monitoredAppsConfigured'],
      ),
      defaultCurrencyCode: serializer.fromJson<String?>(
        json['defaultCurrencyCode'],
      ),
      themePreference: serializer.fromJson<String>(json['themePreference']),
      lastCategorySeededAt: serializer.fromJson<DateTime?>(
        json['lastCategorySeededAt'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'hasCompletedOnboarding': serializer.toJson<bool>(hasCompletedOnboarding),
      'hasSeenPrivacyPrimer': serializer.toJson<bool>(hasSeenPrivacyPrimer),
      'hasSeenNotificationPrimer': serializer.toJson<bool>(
        hasSeenNotificationPrimer,
      ),
      'monitoredAppsConfigured': serializer.toJson<bool>(
        monitoredAppsConfigured,
      ),
      'defaultCurrencyCode': serializer.toJson<String?>(defaultCurrencyCode),
      'themePreference': serializer.toJson<String>(themePreference),
      'lastCategorySeededAt': serializer.toJson<DateTime?>(
        lastCategorySeededAt,
      ),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppPreference copyWith({
    int? id,
    bool? hasCompletedOnboarding,
    bool? hasSeenPrivacyPrimer,
    bool? hasSeenNotificationPrimer,
    bool? monitoredAppsConfigured,
    Value<String?> defaultCurrencyCode = const Value.absent(),
    String? themePreference,
    Value<DateTime?> lastCategorySeededAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AppPreference(
    id: id ?? this.id,
    hasCompletedOnboarding:
        hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    hasSeenPrivacyPrimer: hasSeenPrivacyPrimer ?? this.hasSeenPrivacyPrimer,
    hasSeenNotificationPrimer:
        hasSeenNotificationPrimer ?? this.hasSeenNotificationPrimer,
    monitoredAppsConfigured:
        monitoredAppsConfigured ?? this.monitoredAppsConfigured,
    defaultCurrencyCode: defaultCurrencyCode.present
        ? defaultCurrencyCode.value
        : this.defaultCurrencyCode,
    themePreference: themePreference ?? this.themePreference,
    lastCategorySeededAt: lastCategorySeededAt.present
        ? lastCategorySeededAt.value
        : this.lastCategorySeededAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppPreference copyWithCompanion(AppPreferencesCompanion data) {
    return AppPreference(
      id: data.id.present ? data.id.value : this.id,
      hasCompletedOnboarding: data.hasCompletedOnboarding.present
          ? data.hasCompletedOnboarding.value
          : this.hasCompletedOnboarding,
      hasSeenPrivacyPrimer: data.hasSeenPrivacyPrimer.present
          ? data.hasSeenPrivacyPrimer.value
          : this.hasSeenPrivacyPrimer,
      hasSeenNotificationPrimer: data.hasSeenNotificationPrimer.present
          ? data.hasSeenNotificationPrimer.value
          : this.hasSeenNotificationPrimer,
      monitoredAppsConfigured: data.monitoredAppsConfigured.present
          ? data.monitoredAppsConfigured.value
          : this.monitoredAppsConfigured,
      defaultCurrencyCode: data.defaultCurrencyCode.present
          ? data.defaultCurrencyCode.value
          : this.defaultCurrencyCode,
      themePreference: data.themePreference.present
          ? data.themePreference.value
          : this.themePreference,
      lastCategorySeededAt: data.lastCategorySeededAt.present
          ? data.lastCategorySeededAt.value
          : this.lastCategorySeededAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppPreference(')
          ..write('id: $id, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasSeenPrivacyPrimer: $hasSeenPrivacyPrimer, ')
          ..write('hasSeenNotificationPrimer: $hasSeenNotificationPrimer, ')
          ..write('monitoredAppsConfigured: $monitoredAppsConfigured, ')
          ..write('defaultCurrencyCode: $defaultCurrencyCode, ')
          ..write('themePreference: $themePreference, ')
          ..write('lastCategorySeededAt: $lastCategorySeededAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    hasCompletedOnboarding,
    hasSeenPrivacyPrimer,
    hasSeenNotificationPrimer,
    monitoredAppsConfigured,
    defaultCurrencyCode,
    themePreference,
    lastCategorySeededAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppPreference &&
          other.id == this.id &&
          other.hasCompletedOnboarding == this.hasCompletedOnboarding &&
          other.hasSeenPrivacyPrimer == this.hasSeenPrivacyPrimer &&
          other.hasSeenNotificationPrimer == this.hasSeenNotificationPrimer &&
          other.monitoredAppsConfigured == this.monitoredAppsConfigured &&
          other.defaultCurrencyCode == this.defaultCurrencyCode &&
          other.themePreference == this.themePreference &&
          other.lastCategorySeededAt == this.lastCategorySeededAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class AppPreferencesCompanion extends UpdateCompanion<AppPreference> {
  final Value<int> id;
  final Value<bool> hasCompletedOnboarding;
  final Value<bool> hasSeenPrivacyPrimer;
  final Value<bool> hasSeenNotificationPrimer;
  final Value<bool> monitoredAppsConfigured;
  final Value<String?> defaultCurrencyCode;
  final Value<String> themePreference;
  final Value<DateTime?> lastCategorySeededAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  const AppPreferencesCompanion({
    this.id = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasSeenPrivacyPrimer = const Value.absent(),
    this.hasSeenNotificationPrimer = const Value.absent(),
    this.monitoredAppsConfigured = const Value.absent(),
    this.defaultCurrencyCode = const Value.absent(),
    this.themePreference = const Value.absent(),
    this.lastCategorySeededAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  AppPreferencesCompanion.insert({
    this.id = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.hasSeenPrivacyPrimer = const Value.absent(),
    this.hasSeenNotificationPrimer = const Value.absent(),
    this.monitoredAppsConfigured = const Value.absent(),
    this.defaultCurrencyCode = const Value.absent(),
    this.themePreference = const Value.absent(),
    this.lastCategorySeededAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  static Insertable<AppPreference> custom({
    Expression<int>? id,
    Expression<bool>? hasCompletedOnboarding,
    Expression<bool>? hasSeenPrivacyPrimer,
    Expression<bool>? hasSeenNotificationPrimer,
    Expression<bool>? monitoredAppsConfigured,
    Expression<String>? defaultCurrencyCode,
    Expression<String>? themePreference,
    Expression<DateTime>? lastCategorySeededAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (hasCompletedOnboarding != null)
        'has_completed_onboarding': hasCompletedOnboarding,
      if (hasSeenPrivacyPrimer != null)
        'has_seen_privacy_primer': hasSeenPrivacyPrimer,
      if (hasSeenNotificationPrimer != null)
        'has_seen_notification_primer': hasSeenNotificationPrimer,
      if (monitoredAppsConfigured != null)
        'monitored_apps_configured': monitoredAppsConfigured,
      if (defaultCurrencyCode != null)
        'default_currency_code': defaultCurrencyCode,
      if (themePreference != null) 'theme_preference': themePreference,
      if (lastCategorySeededAt != null)
        'last_category_seeded_at': lastCategorySeededAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  AppPreferencesCompanion copyWith({
    Value<int>? id,
    Value<bool>? hasCompletedOnboarding,
    Value<bool>? hasSeenPrivacyPrimer,
    Value<bool>? hasSeenNotificationPrimer,
    Value<bool>? monitoredAppsConfigured,
    Value<String?>? defaultCurrencyCode,
    Value<String>? themePreference,
    Value<DateTime?>? lastCategorySeededAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
  }) {
    return AppPreferencesCompanion(
      id: id ?? this.id,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      hasSeenPrivacyPrimer: hasSeenPrivacyPrimer ?? this.hasSeenPrivacyPrimer,
      hasSeenNotificationPrimer:
          hasSeenNotificationPrimer ?? this.hasSeenNotificationPrimer,
      monitoredAppsConfigured:
          monitoredAppsConfigured ?? this.monitoredAppsConfigured,
      defaultCurrencyCode: defaultCurrencyCode ?? this.defaultCurrencyCode,
      themePreference: themePreference ?? this.themePreference,
      lastCategorySeededAt: lastCategorySeededAt ?? this.lastCategorySeededAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (hasCompletedOnboarding.present) {
      map['has_completed_onboarding'] = Variable<bool>(
        hasCompletedOnboarding.value,
      );
    }
    if (hasSeenPrivacyPrimer.present) {
      map['has_seen_privacy_primer'] = Variable<bool>(
        hasSeenPrivacyPrimer.value,
      );
    }
    if (hasSeenNotificationPrimer.present) {
      map['has_seen_notification_primer'] = Variable<bool>(
        hasSeenNotificationPrimer.value,
      );
    }
    if (monitoredAppsConfigured.present) {
      map['monitored_apps_configured'] = Variable<bool>(
        monitoredAppsConfigured.value,
      );
    }
    if (defaultCurrencyCode.present) {
      map['default_currency_code'] = Variable<String>(
        defaultCurrencyCode.value,
      );
    }
    if (themePreference.present) {
      map['theme_preference'] = Variable<String>(themePreference.value);
    }
    if (lastCategorySeededAt.present) {
      map['last_category_seeded_at'] = Variable<DateTime>(
        lastCategorySeededAt.value,
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppPreferencesCompanion(')
          ..write('id: $id, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('hasSeenPrivacyPrimer: $hasSeenPrivacyPrimer, ')
          ..write('hasSeenNotificationPrimer: $hasSeenNotificationPrimer, ')
          ..write('monitoredAppsConfigured: $monitoredAppsConfigured, ')
          ..write('defaultCurrencyCode: $defaultCurrencyCode, ')
          ..write('themePreference: $themePreference, ')
          ..write('lastCategorySeededAt: $lastCategorySeededAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SourceAppsTable sourceApps = $SourceAppsTable(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $AppPreferencesTable appPreferences = $AppPreferencesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sourceApps,
    categories,
    transactions,
    appPreferences,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'source_apps',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'categories',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('transactions', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$SourceAppsTableCreateCompanionBuilder =
    SourceAppsCompanion Function({
      Value<int> id,
      required String packageName,
      required String displayName,
      Value<bool> isEnabled,
      Value<bool> isSupported,
      Value<DateTime?> lastSeenAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$SourceAppsTableUpdateCompanionBuilder =
    SourceAppsCompanion Function({
      Value<int> id,
      Value<String> packageName,
      Value<String> displayName,
      Value<bool> isEnabled,
      Value<bool> isSupported,
      Value<DateTime?> lastSeenAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$SourceAppsTableReferences
    extends BaseReferences<_$AppDatabase, $SourceAppsTable, SourceApp> {
  $$SourceAppsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(
      db.sourceApps.id,
      db.transactions.sourceAppId,
    ),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.sourceAppId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SourceAppsTableFilterComposer
    extends Composer<_$AppDatabase, $SourceAppsTable> {
  $$SourceAppsTableFilterComposer({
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

  ColumnFilters<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSupported => $composableBuilder(
    column: $table.isSupported,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.sourceAppId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceAppsTableOrderingComposer
    extends Composer<_$AppDatabase, $SourceAppsTable> {
  $$SourceAppsTableOrderingComposer({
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

  ColumnOrderings<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isEnabled => $composableBuilder(
    column: $table.isEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSupported => $composableBuilder(
    column: $table.isSupported,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SourceAppsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SourceAppsTable> {
  $$SourceAppsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get packageName => $composableBuilder(
    column: $table.packageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isEnabled =>
      $composableBuilder(column: $table.isEnabled, builder: (column) => column);

  GeneratedColumn<bool> get isSupported => $composableBuilder(
    column: $table.isSupported,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSeenAt => $composableBuilder(
    column: $table.lastSeenAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.sourceAppId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SourceAppsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SourceAppsTable,
          SourceApp,
          $$SourceAppsTableFilterComposer,
          $$SourceAppsTableOrderingComposer,
          $$SourceAppsTableAnnotationComposer,
          $$SourceAppsTableCreateCompanionBuilder,
          $$SourceAppsTableUpdateCompanionBuilder,
          (SourceApp, $$SourceAppsTableReferences),
          SourceApp,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$SourceAppsTableTableManager(_$AppDatabase db, $SourceAppsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SourceAppsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SourceAppsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SourceAppsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> packageName = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<bool> isEnabled = const Value.absent(),
                Value<bool> isSupported = const Value.absent(),
                Value<DateTime?> lastSeenAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SourceAppsCompanion(
                id: id,
                packageName: packageName,
                displayName: displayName,
                isEnabled: isEnabled,
                isSupported: isSupported,
                lastSeenAt: lastSeenAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String packageName,
                required String displayName,
                Value<bool> isEnabled = const Value.absent(),
                Value<bool> isSupported = const Value.absent(),
                Value<DateTime?> lastSeenAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SourceAppsCompanion.insert(
                id: id,
                packageName: packageName,
                displayName: displayName,
                isEnabled: isEnabled,
                isSupported: isSupported,
                lastSeenAt: lastSeenAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SourceAppsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedData<
                      SourceApp,
                      $SourceAppsTable,
                      Transaction
                    >(
                      currentTable: table,
                      referencedTable: $$SourceAppsTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SourceAppsTableReferences(
                            db,
                            table,
                            p0,
                          ).transactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where(
                            (e) => e.sourceAppId == item.id,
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

typedef $$SourceAppsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SourceAppsTable,
      SourceApp,
      $$SourceAppsTableFilterComposer,
      $$SourceAppsTableOrderingComposer,
      $$SourceAppsTableAnnotationComposer,
      $$SourceAppsTableCreateCompanionBuilder,
      $$SourceAppsTableUpdateCompanionBuilder,
      (SourceApp, $$SourceAppsTableReferences),
      SourceApp,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$CategoriesTableCreateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      required String name,
      Value<String?> description,
      Value<String> iconName,
      required int colorValue,
      Value<int> sortOrder,
      Value<bool> isSystem,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$CategoriesTableUpdateCompanionBuilder =
    CategoriesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String?> description,
      Value<String> iconName,
      Value<int> colorValue,
      Value<int> sortOrder,
      Value<bool> isSystem,
      Value<bool> isArchived,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TransactionsTable, List<Transaction>>
  _transactionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.transactions,
    aliasName: $_aliasNameGenerator(
      db.categories.id,
      db.transactions.categoryId,
    ),
  );

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> transactionsRefs(
    Expression<bool> Function($$TransactionsTableFilterComposer f) f,
  ) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get iconName => $composableBuilder(
    column: $table.iconName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSystem => $composableBuilder(
    column: $table.isSystem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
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

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get iconName =>
      $composableBuilder(column: $table.iconName, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
    column: $table.colorValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<bool> get isSystem =>
      $composableBuilder(column: $table.isSystem, builder: (column) => column);

  GeneratedColumn<bool> get isArchived => $composableBuilder(
    column: $table.isArchived,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> transactionsRefs<T extends Object>(
    Expression<T> Function($$TransactionsTableAnnotationComposer a) f,
  ) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          Category,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (Category, $$CategoriesTableReferences),
          Category,
          PrefetchHooks Function({bool transactionsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                Value<int> colorValue = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                name: name,
                description: description,
                iconName: iconName,
                colorValue: colorValue,
                sortOrder: sortOrder,
                isSystem: isSystem,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<String?> description = const Value.absent(),
                Value<String> iconName = const Value.absent(),
                required int colorValue,
                Value<int> sortOrder = const Value.absent(),
                Value<bool> isSystem = const Value.absent(),
                Value<bool> isArchived = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => CategoriesCompanion.insert(
                id: id,
                name: name,
                description: description,
                iconName: iconName,
                colorValue: colorValue,
                sortOrder: sortOrder,
                isSystem: isSystem,
                isArchived: isArchived,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedData<
                      Category,
                      $CategoriesTable,
                      Transaction
                    >(
                      currentTable: table,
                      referencedTable: $$CategoriesTableReferences
                          ._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).transactionsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      Category,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (Category, $$CategoriesTableReferences),
      Category,
      PrefetchHooks Function({bool transactionsRefs})
    >;
typedef $$TransactionsTableCreateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int?> sourceAppId,
      Value<String?> sourcePackageName,
      Value<String?> sourceAppLabel,
      Value<String?> sourceNotificationKey,
      Value<String?> sourceNotificationTag,
      Value<int?> payloadVersion,
      Value<String?> sourceChannelId,
      Value<bool> sourceIsOngoing,
      Value<String?> notificationFingerprint,
      Value<String?> rawTitle,
      Value<String?> rawBody,
      Value<String?> rawSubText,
      Value<String?> rawExtrasJson,
      Value<String?> normalizedText,
      Value<String?> merchantDisplayName,
      Value<int?> amountMinor,
      Value<String?> currencyCode,
      Value<DateTime?> occurredAt,
      Value<DateTime> capturedAt,
      Value<int?> categoryId,
      Value<String> parseStatus,
      Value<String> classificationStatus,
      Value<String> reminderStatus,
      Value<String?> parseRuleVersion,
      Value<String?> parserProfileId,
      Value<String?> parserOutcome,
      Value<double?> parserConfidence,
      Value<String?> parserNotes,
      Value<String?> userNote,
      Value<bool> hasUserEdits,
      Value<bool> isDeleted,
      Value<int?> reminderNotificationId,
      Value<DateTime?> reminderSentAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$TransactionsTableUpdateCompanionBuilder =
    TransactionsCompanion Function({
      Value<int> id,
      Value<int?> sourceAppId,
      Value<String?> sourcePackageName,
      Value<String?> sourceAppLabel,
      Value<String?> sourceNotificationKey,
      Value<String?> sourceNotificationTag,
      Value<int?> payloadVersion,
      Value<String?> sourceChannelId,
      Value<bool> sourceIsOngoing,
      Value<String?> notificationFingerprint,
      Value<String?> rawTitle,
      Value<String?> rawBody,
      Value<String?> rawSubText,
      Value<String?> rawExtrasJson,
      Value<String?> normalizedText,
      Value<String?> merchantDisplayName,
      Value<int?> amountMinor,
      Value<String?> currencyCode,
      Value<DateTime?> occurredAt,
      Value<DateTime> capturedAt,
      Value<int?> categoryId,
      Value<String> parseStatus,
      Value<String> classificationStatus,
      Value<String> reminderStatus,
      Value<String?> parseRuleVersion,
      Value<String?> parserProfileId,
      Value<String?> parserOutcome,
      Value<double?> parserConfidence,
      Value<String?> parserNotes,
      Value<String?> userNote,
      Value<bool> hasUserEdits,
      Value<bool> isDeleted,
      Value<int?> reminderNotificationId,
      Value<DateTime?> reminderSentAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

final class $$TransactionsTableReferences
    extends BaseReferences<_$AppDatabase, $TransactionsTable, Transaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SourceAppsTable _sourceAppIdTable(_$AppDatabase db) =>
      db.sourceApps.createAlias(
        $_aliasNameGenerator(db.transactions.sourceAppId, db.sourceApps.id),
      );

  $$SourceAppsTableProcessedTableManager? get sourceAppId {
    final $_column = $_itemColumn<int>('source_app_id');
    if ($_column == null) return null;
    final manager = $$SourceAppsTableTableManager(
      $_db,
      $_db.sourceApps,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sourceAppIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias(
        $_aliasNameGenerator(db.transactions.categoryId, db.categories.id),
      );

  $$CategoriesTableProcessedTableManager? get categoryId {
    final $_column = $_itemColumn<int>('category_id');
    if ($_column == null) return null;
    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TransactionsTableFilterComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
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

  ColumnFilters<String> get sourcePackageName => $composableBuilder(
    column: $table.sourcePackageName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceAppLabel => $composableBuilder(
    column: $table.sourceAppLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceNotificationKey => $composableBuilder(
    column: $table.sourceNotificationKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceNotificationTag => $composableBuilder(
    column: $table.sourceNotificationTag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceChannelId => $composableBuilder(
    column: $table.sourceChannelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get sourceIsOngoing => $composableBuilder(
    column: $table.sourceIsOngoing,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notificationFingerprint => $composableBuilder(
    column: $table.notificationFingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawTitle => $composableBuilder(
    column: $table.rawTitle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawBody => $composableBuilder(
    column: $table.rawBody,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawSubText => $composableBuilder(
    column: $table.rawSubText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rawExtrasJson => $composableBuilder(
    column: $table.rawExtrasJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalizedText => $composableBuilder(
    column: $table.normalizedText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get merchantDisplayName => $composableBuilder(
    column: $table.merchantDisplayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parseStatus => $composableBuilder(
    column: $table.parseStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reminderStatus => $composableBuilder(
    column: $table.reminderStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parseRuleVersion => $composableBuilder(
    column: $table.parseRuleVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parserProfileId => $composableBuilder(
    column: $table.parserProfileId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parserOutcome => $composableBuilder(
    column: $table.parserOutcome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get parserConfidence => $composableBuilder(
    column: $table.parserConfidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parserNotes => $composableBuilder(
    column: $table.parserNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userNote => $composableBuilder(
    column: $table.userNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasUserEdits => $composableBuilder(
    column: $table.hasUserEdits,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderNotificationId => $composableBuilder(
    column: $table.reminderNotificationId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get reminderSentAt => $composableBuilder(
    column: $table.reminderSentAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SourceAppsTableFilterComposer get sourceAppId {
    final $$SourceAppsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceAppId,
      referencedTable: $db.sourceApps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceAppsTableFilterComposer(
            $db: $db,
            $table: $db.sourceApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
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

  ColumnOrderings<String> get sourcePackageName => $composableBuilder(
    column: $table.sourcePackageName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceAppLabel => $composableBuilder(
    column: $table.sourceAppLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceNotificationKey => $composableBuilder(
    column: $table.sourceNotificationKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceNotificationTag => $composableBuilder(
    column: $table.sourceNotificationTag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceChannelId => $composableBuilder(
    column: $table.sourceChannelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get sourceIsOngoing => $composableBuilder(
    column: $table.sourceIsOngoing,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notificationFingerprint => $composableBuilder(
    column: $table.notificationFingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawTitle => $composableBuilder(
    column: $table.rawTitle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawBody => $composableBuilder(
    column: $table.rawBody,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawSubText => $composableBuilder(
    column: $table.rawSubText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rawExtrasJson => $composableBuilder(
    column: $table.rawExtrasJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalizedText => $composableBuilder(
    column: $table.normalizedText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get merchantDisplayName => $composableBuilder(
    column: $table.merchantDisplayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parseStatus => $composableBuilder(
    column: $table.parseStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reminderStatus => $composableBuilder(
    column: $table.reminderStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parseRuleVersion => $composableBuilder(
    column: $table.parseRuleVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parserProfileId => $composableBuilder(
    column: $table.parserProfileId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parserOutcome => $composableBuilder(
    column: $table.parserOutcome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get parserConfidence => $composableBuilder(
    column: $table.parserConfidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parserNotes => $composableBuilder(
    column: $table.parserNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userNote => $composableBuilder(
    column: $table.userNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasUserEdits => $composableBuilder(
    column: $table.hasUserEdits,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderNotificationId => $composableBuilder(
    column: $table.reminderNotificationId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get reminderSentAt => $composableBuilder(
    column: $table.reminderSentAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SourceAppsTableOrderingComposer get sourceAppId {
    final $$SourceAppsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceAppId,
      referencedTable: $db.sourceApps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceAppsTableOrderingComposer(
            $db: $db,
            $table: $db.sourceApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get sourcePackageName => $composableBuilder(
    column: $table.sourcePackageName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceAppLabel => $composableBuilder(
    column: $table.sourceAppLabel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceNotificationKey => $composableBuilder(
    column: $table.sourceNotificationKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceNotificationTag => $composableBuilder(
    column: $table.sourceNotificationTag,
    builder: (column) => column,
  );

  GeneratedColumn<int> get payloadVersion => $composableBuilder(
    column: $table.payloadVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceChannelId => $composableBuilder(
    column: $table.sourceChannelId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get sourceIsOngoing => $composableBuilder(
    column: $table.sourceIsOngoing,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notificationFingerprint => $composableBuilder(
    column: $table.notificationFingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawTitle =>
      $composableBuilder(column: $table.rawTitle, builder: (column) => column);

  GeneratedColumn<String> get rawBody =>
      $composableBuilder(column: $table.rawBody, builder: (column) => column);

  GeneratedColumn<String> get rawSubText => $composableBuilder(
    column: $table.rawSubText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rawExtrasJson => $composableBuilder(
    column: $table.rawExtrasJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get normalizedText => $composableBuilder(
    column: $table.normalizedText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get merchantDisplayName => $composableBuilder(
    column: $table.merchantDisplayName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMinor => $composableBuilder(
    column: $table.amountMinor,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get occurredAt => $composableBuilder(
    column: $table.occurredAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get capturedAt => $composableBuilder(
    column: $table.capturedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parseStatus => $composableBuilder(
    column: $table.parseStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get classificationStatus => $composableBuilder(
    column: $table.classificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reminderStatus => $composableBuilder(
    column: $table.reminderStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parseRuleVersion => $composableBuilder(
    column: $table.parseRuleVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parserProfileId => $composableBuilder(
    column: $table.parserProfileId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parserOutcome => $composableBuilder(
    column: $table.parserOutcome,
    builder: (column) => column,
  );

  GeneratedColumn<double> get parserConfidence => $composableBuilder(
    column: $table.parserConfidence,
    builder: (column) => column,
  );

  GeneratedColumn<String> get parserNotes => $composableBuilder(
    column: $table.parserNotes,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userNote =>
      $composableBuilder(column: $table.userNote, builder: (column) => column);

  GeneratedColumn<bool> get hasUserEdits => $composableBuilder(
    column: $table.hasUserEdits,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get reminderNotificationId => $composableBuilder(
    column: $table.reminderNotificationId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get reminderSentAt => $composableBuilder(
    column: $table.reminderSentAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SourceAppsTableAnnotationComposer get sourceAppId {
    final $$SourceAppsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sourceAppId,
      referencedTable: $db.sourceApps,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SourceAppsTableAnnotationComposer(
            $db: $db,
            $table: $db.sourceApps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          Transaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (Transaction, $$TransactionsTableReferences),
          Transaction,
          PrefetchHooks Function({bool sourceAppId, bool categoryId})
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> sourceAppId = const Value.absent(),
                Value<String?> sourcePackageName = const Value.absent(),
                Value<String?> sourceAppLabel = const Value.absent(),
                Value<String?> sourceNotificationKey = const Value.absent(),
                Value<String?> sourceNotificationTag = const Value.absent(),
                Value<int?> payloadVersion = const Value.absent(),
                Value<String?> sourceChannelId = const Value.absent(),
                Value<bool> sourceIsOngoing = const Value.absent(),
                Value<String?> notificationFingerprint = const Value.absent(),
                Value<String?> rawTitle = const Value.absent(),
                Value<String?> rawBody = const Value.absent(),
                Value<String?> rawSubText = const Value.absent(),
                Value<String?> rawExtrasJson = const Value.absent(),
                Value<String?> normalizedText = const Value.absent(),
                Value<String?> merchantDisplayName = const Value.absent(),
                Value<int?> amountMinor = const Value.absent(),
                Value<String?> currencyCode = const Value.absent(),
                Value<DateTime?> occurredAt = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> parseStatus = const Value.absent(),
                Value<String> classificationStatus = const Value.absent(),
                Value<String> reminderStatus = const Value.absent(),
                Value<String?> parseRuleVersion = const Value.absent(),
                Value<String?> parserProfileId = const Value.absent(),
                Value<String?> parserOutcome = const Value.absent(),
                Value<double?> parserConfidence = const Value.absent(),
                Value<String?> parserNotes = const Value.absent(),
                Value<String?> userNote = const Value.absent(),
                Value<bool> hasUserEdits = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int?> reminderNotificationId = const Value.absent(),
                Value<DateTime?> reminderSentAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                sourceAppId: sourceAppId,
                sourcePackageName: sourcePackageName,
                sourceAppLabel: sourceAppLabel,
                sourceNotificationKey: sourceNotificationKey,
                sourceNotificationTag: sourceNotificationTag,
                payloadVersion: payloadVersion,
                sourceChannelId: sourceChannelId,
                sourceIsOngoing: sourceIsOngoing,
                notificationFingerprint: notificationFingerprint,
                rawTitle: rawTitle,
                rawBody: rawBody,
                rawSubText: rawSubText,
                rawExtrasJson: rawExtrasJson,
                normalizedText: normalizedText,
                merchantDisplayName: merchantDisplayName,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                occurredAt: occurredAt,
                capturedAt: capturedAt,
                categoryId: categoryId,
                parseStatus: parseStatus,
                classificationStatus: classificationStatus,
                reminderStatus: reminderStatus,
                parseRuleVersion: parseRuleVersion,
                parserProfileId: parserProfileId,
                parserOutcome: parserOutcome,
                parserConfidence: parserConfidence,
                parserNotes: parserNotes,
                userNote: userNote,
                hasUserEdits: hasUserEdits,
                isDeleted: isDeleted,
                reminderNotificationId: reminderNotificationId,
                reminderSentAt: reminderSentAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int?> sourceAppId = const Value.absent(),
                Value<String?> sourcePackageName = const Value.absent(),
                Value<String?> sourceAppLabel = const Value.absent(),
                Value<String?> sourceNotificationKey = const Value.absent(),
                Value<String?> sourceNotificationTag = const Value.absent(),
                Value<int?> payloadVersion = const Value.absent(),
                Value<String?> sourceChannelId = const Value.absent(),
                Value<bool> sourceIsOngoing = const Value.absent(),
                Value<String?> notificationFingerprint = const Value.absent(),
                Value<String?> rawTitle = const Value.absent(),
                Value<String?> rawBody = const Value.absent(),
                Value<String?> rawSubText = const Value.absent(),
                Value<String?> rawExtrasJson = const Value.absent(),
                Value<String?> normalizedText = const Value.absent(),
                Value<String?> merchantDisplayName = const Value.absent(),
                Value<int?> amountMinor = const Value.absent(),
                Value<String?> currencyCode = const Value.absent(),
                Value<DateTime?> occurredAt = const Value.absent(),
                Value<DateTime> capturedAt = const Value.absent(),
                Value<int?> categoryId = const Value.absent(),
                Value<String> parseStatus = const Value.absent(),
                Value<String> classificationStatus = const Value.absent(),
                Value<String> reminderStatus = const Value.absent(),
                Value<String?> parseRuleVersion = const Value.absent(),
                Value<String?> parserProfileId = const Value.absent(),
                Value<String?> parserOutcome = const Value.absent(),
                Value<double?> parserConfidence = const Value.absent(),
                Value<String?> parserNotes = const Value.absent(),
                Value<String?> userNote = const Value.absent(),
                Value<bool> hasUserEdits = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int?> reminderNotificationId = const Value.absent(),
                Value<DateTime?> reminderSentAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                sourceAppId: sourceAppId,
                sourcePackageName: sourcePackageName,
                sourceAppLabel: sourceAppLabel,
                sourceNotificationKey: sourceNotificationKey,
                sourceNotificationTag: sourceNotificationTag,
                payloadVersion: payloadVersion,
                sourceChannelId: sourceChannelId,
                sourceIsOngoing: sourceIsOngoing,
                notificationFingerprint: notificationFingerprint,
                rawTitle: rawTitle,
                rawBody: rawBody,
                rawSubText: rawSubText,
                rawExtrasJson: rawExtrasJson,
                normalizedText: normalizedText,
                merchantDisplayName: merchantDisplayName,
                amountMinor: amountMinor,
                currencyCode: currencyCode,
                occurredAt: occurredAt,
                capturedAt: capturedAt,
                categoryId: categoryId,
                parseStatus: parseStatus,
                classificationStatus: classificationStatus,
                reminderStatus: reminderStatus,
                parseRuleVersion: parseRuleVersion,
                parserProfileId: parserProfileId,
                parserOutcome: parserOutcome,
                parserConfidence: parserConfidence,
                parserNotes: parserNotes,
                userNote: userNote,
                hasUserEdits: hasUserEdits,
                isDeleted: isDeleted,
                reminderNotificationId: reminderNotificationId,
                reminderSentAt: reminderSentAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sourceAppId = false, categoryId = false}) {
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
                    if (sourceAppId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.sourceAppId,
                                referencedTable: $$TransactionsTableReferences
                                    ._sourceAppIdTable(db),
                                referencedColumn: $$TransactionsTableReferences
                                    ._sourceAppIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$TransactionsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$TransactionsTableReferences
                                    ._categoryIdTable(db)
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

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      Transaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (Transaction, $$TransactionsTableReferences),
      Transaction,
      PrefetchHooks Function({bool sourceAppId, bool categoryId})
    >;
typedef $$AppPreferencesTableCreateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<int> id,
      Value<bool> hasCompletedOnboarding,
      Value<bool> hasSeenPrivacyPrimer,
      Value<bool> hasSeenNotificationPrimer,
      Value<bool> monitoredAppsConfigured,
      Value<String?> defaultCurrencyCode,
      Value<String> themePreference,
      Value<DateTime?> lastCategorySeededAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });
typedef $$AppPreferencesTableUpdateCompanionBuilder =
    AppPreferencesCompanion Function({
      Value<int> id,
      Value<bool> hasCompletedOnboarding,
      Value<bool> hasSeenPrivacyPrimer,
      Value<bool> hasSeenNotificationPrimer,
      Value<bool> monitoredAppsConfigured,
      Value<String?> defaultCurrencyCode,
      Value<String> themePreference,
      Value<DateTime?> lastCategorySeededAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
    });

class $$AppPreferencesTableFilterComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableFilterComposer({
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

  ColumnFilters<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasSeenPrivacyPrimer => $composableBuilder(
    column: $table.hasSeenPrivacyPrimer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get monitoredAppsConfigured => $composableBuilder(
    column: $table.monitoredAppsConfigured,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get defaultCurrencyCode => $composableBuilder(
    column: $table.defaultCurrencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastCategorySeededAt => $composableBuilder(
    column: $table.lastCategorySeededAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppPreferencesTableOrderingComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableOrderingComposer({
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

  ColumnOrderings<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasSeenPrivacyPrimer => $composableBuilder(
    column: $table.hasSeenPrivacyPrimer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get monitoredAppsConfigured => $composableBuilder(
    column: $table.monitoredAppsConfigured,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get defaultCurrencyCode => $composableBuilder(
    column: $table.defaultCurrencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastCategorySeededAt => $composableBuilder(
    column: $table.lastCategorySeededAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppPreferencesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppPreferencesTable> {
  $$AppPreferencesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasSeenPrivacyPrimer => $composableBuilder(
    column: $table.hasSeenPrivacyPrimer,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasSeenNotificationPrimer => $composableBuilder(
    column: $table.hasSeenNotificationPrimer,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get monitoredAppsConfigured => $composableBuilder(
    column: $table.monitoredAppsConfigured,
    builder: (column) => column,
  );

  GeneratedColumn<String> get defaultCurrencyCode => $composableBuilder(
    column: $table.defaultCurrencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themePreference => $composableBuilder(
    column: $table.themePreference,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastCategorySeededAt => $composableBuilder(
    column: $table.lastCategorySeededAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppPreferencesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppPreferencesTable,
          AppPreference,
          $$AppPreferencesTableFilterComposer,
          $$AppPreferencesTableOrderingComposer,
          $$AppPreferencesTableAnnotationComposer,
          $$AppPreferencesTableCreateCompanionBuilder,
          $$AppPreferencesTableUpdateCompanionBuilder,
          (
            AppPreference,
            BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>,
          ),
          AppPreference,
          PrefetchHooks Function()
        > {
  $$AppPreferencesTableTableManager(
    _$AppDatabase db,
    $AppPreferencesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppPreferencesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppPreferencesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppPreferencesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasSeenPrivacyPrimer = const Value.absent(),
                Value<bool> hasSeenNotificationPrimer = const Value.absent(),
                Value<bool> monitoredAppsConfigured = const Value.absent(),
                Value<String?> defaultCurrencyCode = const Value.absent(),
                Value<String> themePreference = const Value.absent(),
                Value<DateTime?> lastCategorySeededAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppPreferencesCompanion(
                id: id,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasSeenPrivacyPrimer: hasSeenPrivacyPrimer,
                hasSeenNotificationPrimer: hasSeenNotificationPrimer,
                monitoredAppsConfigured: monitoredAppsConfigured,
                defaultCurrencyCode: defaultCurrencyCode,
                themePreference: themePreference,
                lastCategorySeededAt: lastCategorySeededAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<bool> hasSeenPrivacyPrimer = const Value.absent(),
                Value<bool> hasSeenNotificationPrimer = const Value.absent(),
                Value<bool> monitoredAppsConfigured = const Value.absent(),
                Value<String?> defaultCurrencyCode = const Value.absent(),
                Value<String> themePreference = const Value.absent(),
                Value<DateTime?> lastCategorySeededAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => AppPreferencesCompanion.insert(
                id: id,
                hasCompletedOnboarding: hasCompletedOnboarding,
                hasSeenPrivacyPrimer: hasSeenPrivacyPrimer,
                hasSeenNotificationPrimer: hasSeenNotificationPrimer,
                monitoredAppsConfigured: monitoredAppsConfigured,
                defaultCurrencyCode: defaultCurrencyCode,
                themePreference: themePreference,
                lastCategorySeededAt: lastCategorySeededAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppPreferencesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppPreferencesTable,
      AppPreference,
      $$AppPreferencesTableFilterComposer,
      $$AppPreferencesTableOrderingComposer,
      $$AppPreferencesTableAnnotationComposer,
      $$AppPreferencesTableCreateCompanionBuilder,
      $$AppPreferencesTableUpdateCompanionBuilder,
      (
        AppPreference,
        BaseReferences<_$AppDatabase, $AppPreferencesTable, AppPreference>,
      ),
      AppPreference,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SourceAppsTableTableManager get sourceApps =>
      $$SourceAppsTableTableManager(_db, _db.sourceApps);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$TransactionsTableTableManager get transactions =>
      $$TransactionsTableTableManager(_db, _db.transactions);
  $$AppPreferencesTableTableManager get appPreferences =>
      $$AppPreferencesTableTableManager(_db, _db.appPreferences);
}
