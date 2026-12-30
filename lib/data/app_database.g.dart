// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _shortMeta = const VerificationMeta('short');
  @override
  late final GeneratedColumn<String> short = GeneratedColumn<String>(
    'short',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('adult'),
  );
  static const VerificationMeta _birthYearMeta = const VerificationMeta(
    'birthYear',
  );
  @override
  late final GeneratedColumn<int> birthYear = GeneratedColumn<int>(
    'birth_year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _managedByMeta = const VerificationMeta(
    'managedBy',
  );
  @override
  late final GeneratedColumn<String> managedBy = GeneratedColumn<String>(
    'managed_by',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _eatsWithFamilyMeta = const VerificationMeta(
    'eatsWithFamily',
  );
  @override
  late final GeneratedColumn<bool> eatsWithFamily = GeneratedColumn<bool>(
    'eats_with_family',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("eats_with_family" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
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
  static const VerificationMeta _extraMeta = const VerificationMeta('extra');
  @override
  late final GeneratedColumn<String> extra = GeneratedColumn<String>(
    'extra',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    short,
    color,
    kind,
    birthYear,
    userId,
    managedBy,
    eatsWithFamily,
    sortOrder,
    extra,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('short')) {
      context.handle(
        _shortMeta,
        short.isAcceptableOrUnknown(data['short']!, _shortMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    if (data.containsKey('birth_year')) {
      context.handle(
        _birthYearMeta,
        birthYear.isAcceptableOrUnknown(data['birth_year']!, _birthYearMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('managed_by')) {
      context.handle(
        _managedByMeta,
        managedBy.isAcceptableOrUnknown(data['managed_by']!, _managedByMeta),
      );
    }
    if (data.containsKey('eats_with_family')) {
      context.handle(
        _eatsWithFamilyMeta,
        eatsWithFamily.isAcceptableOrUnknown(
          data['eats_with_family']!,
          _eatsWithFamilyMeta,
        ),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    if (data.containsKey('extra')) {
      context.handle(
        _extraMeta,
        extra.isAcceptableOrUnknown(data['extra']!, _extraMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      short: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}short'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      birthYear: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}birth_year'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      managedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}managed_by'],
      )!,
      eatsWithFamily: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}eats_with_family'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
      extra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String name;

  /// Kürzel für Chips und für KI-Anfragen (statt Namen).
  final String? short;
  final int color;

  /// `adult`, `child` oder `pet`.
  final String kind;
  final int? birthYear;

  /// Konto auf dem Familienserver, wenn es das eigene Profil eines Kontos ist.
  final String? userId;

  /// Kommagetrennte Konto-IDs, die ein verwaltetes Profil bearbeiten dürfen.
  final String managedBy;

  /// Isst normalerweise mit (Standard für neue Mahlzeiten).
  final bool eatsWithFamily;
  final int sortOrder;

  /// Unbekannte Felder aus dem Hub (andere Mai-Apps, neuere Versionen),
  /// als JSON-Objekt; werden beim Hochladen unverändert mitgeschickt.
  final String extra;
  const Profile({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.name,
    this.short,
    required this.color,
    required this.kind,
    this.birthYear,
    this.userId,
    required this.managedBy,
    required this.eatsWithFamily,
    required this.sortOrder,
    required this.extra,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || short != null) {
      map['short'] = Variable<String>(short);
    }
    map['color'] = Variable<int>(color);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || birthYear != null) {
      map['birth_year'] = Variable<int>(birthYear);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['managed_by'] = Variable<String>(managedBy);
    map['eats_with_family'] = Variable<bool>(eatsWithFamily);
    map['sort_order'] = Variable<int>(sortOrder);
    map['extra'] = Variable<String>(extra);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: Value(name),
      short: short == null && nullToAbsent
          ? const Value.absent()
          : Value(short),
      color: Value(color),
      kind: Value(kind),
      birthYear: birthYear == null && nullToAbsent
          ? const Value.absent()
          : Value(birthYear),
      userId: userId == null && nullToAbsent
          ? const Value.absent()
          : Value(userId),
      managedBy: Value(managedBy),
      eatsWithFamily: Value(eatsWithFamily),
      sortOrder: Value(sortOrder),
      extra: Value(extra),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      short: serializer.fromJson<String?>(json['short']),
      color: serializer.fromJson<int>(json['color']),
      kind: serializer.fromJson<String>(json['kind']),
      birthYear: serializer.fromJson<int?>(json['birthYear']),
      userId: serializer.fromJson<String?>(json['userId']),
      managedBy: serializer.fromJson<String>(json['managedBy']),
      eatsWithFamily: serializer.fromJson<bool>(json['eatsWithFamily']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      extra: serializer.fromJson<String>(json['extra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'short': serializer.toJson<String?>(short),
      'color': serializer.toJson<int>(color),
      'kind': serializer.toJson<String>(kind),
      'birthYear': serializer.toJson<int?>(birthYear),
      'userId': serializer.toJson<String?>(userId),
      'managedBy': serializer.toJson<String>(managedBy),
      'eatsWithFamily': serializer.toJson<bool>(eatsWithFamily),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'extra': serializer.toJson<String>(extra),
    };
  }

  Profile copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? name,
    Value<String?> short = const Value.absent(),
    int? color,
    String? kind,
    Value<int?> birthYear = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    String? managedBy,
    bool? eatsWithFamily,
    int? sortOrder,
    String? extra,
  }) => Profile(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    short: short.present ? short.value : this.short,
    color: color ?? this.color,
    kind: kind ?? this.kind,
    birthYear: birthYear.present ? birthYear.value : this.birthYear,
    userId: userId.present ? userId.value : this.userId,
    managedBy: managedBy ?? this.managedBy,
    eatsWithFamily: eatsWithFamily ?? this.eatsWithFamily,
    sortOrder: sortOrder ?? this.sortOrder,
    extra: extra ?? this.extra,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      short: data.short.present ? data.short.value : this.short,
      color: data.color.present ? data.color.value : this.color,
      kind: data.kind.present ? data.kind.value : this.kind,
      birthYear: data.birthYear.present ? data.birthYear.value : this.birthYear,
      userId: data.userId.present ? data.userId.value : this.userId,
      managedBy: data.managedBy.present ? data.managedBy.value : this.managedBy,
      eatsWithFamily: data.eatsWithFamily.present
          ? data.eatsWithFamily.value
          : this.eatsWithFamily,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      extra: data.extra.present ? data.extra.value : this.extra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('birthYear: $birthYear, ')
          ..write('userId: $userId, ')
          ..write('managedBy: $managedBy, ')
          ..write('eatsWithFamily: $eatsWithFamily, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('extra: $extra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    short,
    color,
    kind,
    birthYear,
    userId,
    managedBy,
    eatsWithFamily,
    sortOrder,
    extra,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.short == this.short &&
          other.color == this.color &&
          other.kind == this.kind &&
          other.birthYear == this.birthYear &&
          other.userId == this.userId &&
          other.managedBy == this.managedBy &&
          other.eatsWithFamily == this.eatsWithFamily &&
          other.sortOrder == this.sortOrder &&
          other.extra == this.extra);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<String?> short;
  final Value<int> color;
  final Value<String> kind;
  final Value<int?> birthYear;
  final Value<String?> userId;
  final Value<String> managedBy;
  final Value<bool> eatsWithFamily;
  final Value<int> sortOrder;
  final Value<String> extra;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.short = const Value.absent(),
    this.color = const Value.absent(),
    this.kind = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.userId = const Value.absent(),
    this.managedBy = const Value.absent(),
    this.eatsWithFamily = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    this.short = const Value.absent(),
    required int color,
    this.kind = const Value.absent(),
    this.birthYear = const Value.absent(),
    this.userId = const Value.absent(),
    this.managedBy = const Value.absent(),
    this.eatsWithFamily = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       color = Value(color);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<String>? short,
    Expression<int>? color,
    Expression<String>? kind,
    Expression<int>? birthYear,
    Expression<String>? userId,
    Expression<String>? managedBy,
    Expression<bool>? eatsWithFamily,
    Expression<int>? sortOrder,
    Expression<String>? extra,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (short != null) 'short': short,
      if (color != null) 'color': color,
      if (kind != null) 'kind': kind,
      if (birthYear != null) 'birth_year': birthYear,
      if (userId != null) 'user_id': userId,
      if (managedBy != null) 'managed_by': managedBy,
      if (eatsWithFamily != null) 'eats_with_family': eatsWithFamily,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (extra != null) 'extra': extra,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? name,
    Value<String?>? short,
    Value<int>? color,
    Value<String>? kind,
    Value<int?>? birthYear,
    Value<String?>? userId,
    Value<String>? managedBy,
    Value<bool>? eatsWithFamily,
    Value<int>? sortOrder,
    Value<String>? extra,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      short: short ?? this.short,
      color: color ?? this.color,
      kind: kind ?? this.kind,
      birthYear: birthYear ?? this.birthYear,
      userId: userId ?? this.userId,
      managedBy: managedBy ?? this.managedBy,
      eatsWithFamily: eatsWithFamily ?? this.eatsWithFamily,
      sortOrder: sortOrder ?? this.sortOrder,
      extra: extra ?? this.extra,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (short.present) {
      map['short'] = Variable<String>(short.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (birthYear.present) {
      map['birth_year'] = Variable<int>(birthYear.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (managedBy.present) {
      map['managed_by'] = Variable<String>(managedBy.value);
    }
    if (eatsWithFamily.present) {
      map['eats_with_family'] = Variable<bool>(eatsWithFamily.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (extra.present) {
      map['extra'] = Variable<String>(extra.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('short: $short, ')
          ..write('color: $color, ')
          ..write('kind: $kind, ')
          ..write('birthYear: $birthYear, ')
          ..write('userId: $userId, ')
          ..write('managedBy: $managedBy, ')
          ..write('eatsWithFamily: $eatsWithFamily, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('extra: $extra, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DietsTable extends Diets with TableInfo<$DietsTable, Diet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DietsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _intolerancesMeta = const VerificationMeta(
    'intolerances',
  );
  @override
  late final GeneratedColumn<String> intolerances = GeneratedColumn<String>(
    'intolerances',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _allergiesMeta = const VerificationMeta(
    'allergies',
  );
  @override
  late final GeneratedColumn<String> allergies = GeneratedColumn<String>(
    'allergies',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dietMeta = const VerificationMeta('diet');
  @override
  late final GeneratedColumn<String> diet = GeneratedColumn<String>(
    'diet',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('omnivore'),
  );
  static const VerificationMeta _dislikesMeta = const VerificationMeta(
    'dislikes',
  );
  @override
  late final GeneratedColumn<String> dislikes = GeneratedColumn<String>(
    'dislikes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _extraMeta = const VerificationMeta('extra');
  @override
  late final GeneratedColumn<String> extra = GeneratedColumn<String>(
    'extra',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('{}'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    intolerances,
    allergies,
    diet,
    dislikes,
    notes,
    extra,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'diets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Diet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('intolerances')) {
      context.handle(
        _intolerancesMeta,
        intolerances.isAcceptableOrUnknown(
          data['intolerances']!,
          _intolerancesMeta,
        ),
      );
    }
    if (data.containsKey('allergies')) {
      context.handle(
        _allergiesMeta,
        allergies.isAcceptableOrUnknown(data['allergies']!, _allergiesMeta),
      );
    }
    if (data.containsKey('diet')) {
      context.handle(
        _dietMeta,
        diet.isAcceptableOrUnknown(data['diet']!, _dietMeta),
      );
    }
    if (data.containsKey('dislikes')) {
      context.handle(
        _dislikesMeta,
        dislikes.isAcceptableOrUnknown(data['dislikes']!, _dislikesMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('extra')) {
      context.handle(
        _extraMeta,
        extra.isAcceptableOrUnknown(data['extra']!, _extraMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Diet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Diet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      intolerances: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}intolerances'],
      )!,
      allergies: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergies'],
      )!,
      diet: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diet'],
      )!,
      dislikes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dislikes'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      )!,
      extra: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}extra'],
      )!,
    );
  }

  @override
  $DietsTable createAlias(String alias) {
    return $DietsTable(attachedDatabase, alias);
  }
}

class Diet extends DataClass implements Insertable<Diet> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;

  /// Kommagetrennte Codes (`lactose`, `fructose`, …), Protokoll § 9.
  final String intolerances;

  /// Kommagetrennte Codes (`peanut`, `egg`, …).
  final String allergies;

  /// `omnivore`, `vegetarian`, `vegan`, `pescatarian`.
  final String diet;

  /// Mag nicht (frei, eine Angabe pro Zeile).
  final String dislikes;
  final String notes;

  /// Unbekannte Felder aus dem Hub (andere Mai-Apps, neuere Versionen),
  /// als JSON-Objekt; werden beim Hochladen unverändert mitgeschickt.
  final String extra;
  const Diet({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.intolerances,
    required this.allergies,
    required this.diet,
    required this.dislikes,
    required this.notes,
    required this.extra,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['intolerances'] = Variable<String>(intolerances);
    map['allergies'] = Variable<String>(allergies);
    map['diet'] = Variable<String>(diet);
    map['dislikes'] = Variable<String>(dislikes);
    map['notes'] = Variable<String>(notes);
    map['extra'] = Variable<String>(extra);
    return map;
  }

  DietsCompanion toCompanion(bool nullToAbsent) {
    return DietsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      intolerances: Value(intolerances),
      allergies: Value(allergies),
      diet: Value(diet),
      dislikes: Value(dislikes),
      notes: Value(notes),
      extra: Value(extra),
    );
  }

  factory Diet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Diet(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      intolerances: serializer.fromJson<String>(json['intolerances']),
      allergies: serializer.fromJson<String>(json['allergies']),
      diet: serializer.fromJson<String>(json['diet']),
      dislikes: serializer.fromJson<String>(json['dislikes']),
      notes: serializer.fromJson<String>(json['notes']),
      extra: serializer.fromJson<String>(json['extra']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'intolerances': serializer.toJson<String>(intolerances),
      'allergies': serializer.toJson<String>(allergies),
      'diet': serializer.toJson<String>(diet),
      'dislikes': serializer.toJson<String>(dislikes),
      'notes': serializer.toJson<String>(notes),
      'extra': serializer.toJson<String>(extra),
    };
  }

  Diet copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? intolerances,
    String? allergies,
    String? diet,
    String? dislikes,
    String? notes,
    String? extra,
  }) => Diet(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    intolerances: intolerances ?? this.intolerances,
    allergies: allergies ?? this.allergies,
    diet: diet ?? this.diet,
    dislikes: dislikes ?? this.dislikes,
    notes: notes ?? this.notes,
    extra: extra ?? this.extra,
  );
  Diet copyWithCompanion(DietsCompanion data) {
    return Diet(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      intolerances: data.intolerances.present
          ? data.intolerances.value
          : this.intolerances,
      allergies: data.allergies.present ? data.allergies.value : this.allergies,
      diet: data.diet.present ? data.diet.value : this.diet,
      dislikes: data.dislikes.present ? data.dislikes.value : this.dislikes,
      notes: data.notes.present ? data.notes.value : this.notes,
      extra: data.extra.present ? data.extra.value : this.extra,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Diet(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('intolerances: $intolerances, ')
          ..write('allergies: $allergies, ')
          ..write('diet: $diet, ')
          ..write('dislikes: $dislikes, ')
          ..write('notes: $notes, ')
          ..write('extra: $extra')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    intolerances,
    allergies,
    diet,
    dislikes,
    notes,
    extra,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Diet &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.intolerances == this.intolerances &&
          other.allergies == this.allergies &&
          other.diet == this.diet &&
          other.dislikes == this.dislikes &&
          other.notes == this.notes &&
          other.extra == this.extra);
}

class DietsCompanion extends UpdateCompanion<Diet> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> intolerances;
  final Value<String> allergies;
  final Value<String> diet;
  final Value<String> dislikes;
  final Value<String> notes;
  final Value<String> extra;
  final Value<int> rowid;
  const DietsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.intolerances = const Value.absent(),
    this.allergies = const Value.absent(),
    this.diet = const Value.absent(),
    this.dislikes = const Value.absent(),
    this.notes = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DietsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.intolerances = const Value.absent(),
    this.allergies = const Value.absent(),
    this.diet = const Value.absent(),
    this.dislikes = const Value.absent(),
    this.notes = const Value.absent(),
    this.extra = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq);
  static Insertable<Diet> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? intolerances,
    Expression<String>? allergies,
    Expression<String>? diet,
    Expression<String>? dislikes,
    Expression<String>? notes,
    Expression<String>? extra,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (intolerances != null) 'intolerances': intolerances,
      if (allergies != null) 'allergies': allergies,
      if (diet != null) 'diet': diet,
      if (dislikes != null) 'dislikes': dislikes,
      if (notes != null) 'notes': notes,
      if (extra != null) 'extra': extra,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DietsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? intolerances,
    Value<String>? allergies,
    Value<String>? diet,
    Value<String>? dislikes,
    Value<String>? notes,
    Value<String>? extra,
    Value<int>? rowid,
  }) {
    return DietsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      intolerances: intolerances ?? this.intolerances,
      allergies: allergies ?? this.allergies,
      diet: diet ?? this.diet,
      dislikes: dislikes ?? this.dislikes,
      notes: notes ?? this.notes,
      extra: extra ?? this.extra,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (intolerances.present) {
      map['intolerances'] = Variable<String>(intolerances.value);
    }
    if (allergies.present) {
      map['allergies'] = Variable<String>(allergies.value);
    }
    if (diet.present) {
      map['diet'] = Variable<String>(diet.value);
    }
    if (dislikes.present) {
      map['dislikes'] = Variable<String>(dislikes.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (extra.present) {
      map['extra'] = Variable<String>(extra.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DietsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('intolerances: $intolerances, ')
          ..write('allergies: $allergies, ')
          ..write('diet: $diet, ')
          ..write('dislikes: $dislikes, ')
          ..write('notes: $notes, ')
          ..write('extra: $extra, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StoresTable extends Stores with TableInfo<$StoresTable, Store> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StoresTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    color,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stores';
  @override
  VerificationContext validateIntegrity(
    Insertable<Store> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Store map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Store(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $StoresTable createAlias(String alias) {
    return $StoresTable(attachedDatabase, alias);
  }
}

class Store extends DataClass implements Insertable<Store> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String name;
  final int color;
  final int sortOrder;
  const Store({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.name,
    required this.color,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  StoresCompanion toCompanion(bool nullToAbsent) {
    return StoresCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: Value(name),
      color: Value(color),
      sortOrder: Value(sortOrder),
    );
  }

  factory Store.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Store(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Store copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? name,
    int? color,
    int? sortOrder,
  }) => Store(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    color: color ?? this.color,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Store copyWithCompanion(StoresCompanion data) {
    return Store(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Store(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    color,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Store &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.color == this.color &&
          other.sortOrder == this.sortOrder);
}

class StoresCompanion extends UpdateCompanion<Store> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<int> color;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const StoresCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StoresCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    required int color,
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       color = Value(color);
  static Insertable<Store> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<int>? color,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StoresCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? name,
    Value<int>? color,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return StoresCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      color: color ?? this.color,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StoresCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DepartmentsTable extends Departments
    with TableInfo<$DepartmentsTable, Department> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepartmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    sortOrder,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'departments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Department> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Department map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Department(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $DepartmentsTable createAlias(String alias) {
    return $DepartmentsTable(attachedDatabase, alias);
  }
}

class Department extends DataClass implements Insertable<Department> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;

  /// `null` bei eingebauten Abteilungen → Name aus der Übersetzung.
  final String? name;
  final int sortOrder;
  const Department({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    this.name,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  DepartmentsCompanion toCompanion(bool nullToAbsent) {
    return DepartmentsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      sortOrder: Value(sortOrder),
    );
  }

  factory Department.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Department(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String?>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String?>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  Department copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    Value<String?> name = const Value.absent(),
    int? sortOrder,
  }) => Department(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name.present ? name.value : this.name,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  Department copyWithCompanion(DepartmentsCompanion data) {
    return Department(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Department(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    sortOrder,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Department &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder);
}

class DepartmentsCompanion extends UpdateCompanion<Department> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String?> name;
  final Value<int> sortOrder;
  final Value<int> rowid;
  const DepartmentsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DepartmentsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq);
  static Insertable<Department> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DepartmentsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String?>? name,
    Value<int>? sortOrder,
    Value<int>? rowid,
  }) {
    return DepartmentsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepartmentsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StoreDepartmentOrdersTable extends StoreDepartmentOrders
    with TableInfo<$StoreDepartmentOrdersTable, StoreDepartmentOrder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StoreDepartmentOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _storeIdMeta = const VerificationMeta(
    'storeId',
  );
  @override
  late final GeneratedColumn<String> storeId = GeneratedColumn<String>(
    'store_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<String> departmentId = GeneratedColumn<String>(
    'department_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<double> position = GeneratedColumn<double>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    storeId,
    departmentId,
    position,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'store_department_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<StoreDepartmentOrder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('store_id')) {
      context.handle(
        _storeIdMeta,
        storeId.isAcceptableOrUnknown(data['store_id']!, _storeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_storeIdMeta);
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StoreDepartmentOrder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StoreDepartmentOrder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      storeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_id'],
      )!,
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  $StoreDepartmentOrdersTable createAlias(String alias) {
    return $StoreDepartmentOrdersTable(attachedDatabase, alias);
  }
}

class StoreDepartmentOrder extends DataClass
    implements Insertable<StoreDepartmentOrder> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String storeId;
  final String departmentId;
  final double position;
  const StoreDepartmentOrder({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.storeId,
    required this.departmentId,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['store_id'] = Variable<String>(storeId);
    map['department_id'] = Variable<String>(departmentId);
    map['position'] = Variable<double>(position);
    return map;
  }

  StoreDepartmentOrdersCompanion toCompanion(bool nullToAbsent) {
    return StoreDepartmentOrdersCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      storeId: Value(storeId),
      departmentId: Value(departmentId),
      position: Value(position),
    );
  }

  factory StoreDepartmentOrder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StoreDepartmentOrder(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      storeId: serializer.fromJson<String>(json['storeId']),
      departmentId: serializer.fromJson<String>(json['departmentId']),
      position: serializer.fromJson<double>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'storeId': serializer.toJson<String>(storeId),
      'departmentId': serializer.toJson<String>(departmentId),
      'position': serializer.toJson<double>(position),
    };
  }

  StoreDepartmentOrder copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? storeId,
    String? departmentId,
    double? position,
  }) => StoreDepartmentOrder(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    storeId: storeId ?? this.storeId,
    departmentId: departmentId ?? this.departmentId,
    position: position ?? this.position,
  );
  StoreDepartmentOrder copyWithCompanion(StoreDepartmentOrdersCompanion data) {
    return StoreDepartmentOrder(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      storeId: data.storeId.present ? data.storeId.value : this.storeId,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StoreDepartmentOrder(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('storeId: $storeId, ')
          ..write('departmentId: $departmentId, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    storeId,
    departmentId,
    position,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StoreDepartmentOrder &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.storeId == this.storeId &&
          other.departmentId == this.departmentId &&
          other.position == this.position);
}

class StoreDepartmentOrdersCompanion
    extends UpdateCompanion<StoreDepartmentOrder> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> storeId;
  final Value<String> departmentId;
  final Value<double> position;
  final Value<int> rowid;
  const StoreDepartmentOrdersCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.storeId = const Value.absent(),
    this.departmentId = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StoreDepartmentOrdersCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String storeId,
    required String departmentId,
    required double position,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       storeId = Value(storeId),
       departmentId = Value(departmentId),
       position = Value(position);
  static Insertable<StoreDepartmentOrder> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? storeId,
    Expression<String>? departmentId,
    Expression<double>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (storeId != null) 'store_id': storeId,
      if (departmentId != null) 'department_id': departmentId,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StoreDepartmentOrdersCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? storeId,
    Value<String>? departmentId,
    Value<double>? position,
    Value<int>? rowid,
  }) {
    return StoreDepartmentOrdersCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      storeId: storeId ?? this.storeId,
      departmentId: departmentId ?? this.departmentId,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (storeId.present) {
      map['store_id'] = Variable<String>(storeId.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<String>(departmentId.value);
    }
    if (position.present) {
      map['position'] = Variable<double>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StoreDepartmentOrdersCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('storeId: $storeId, ')
          ..write('departmentId: $departmentId, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShoppingItemsTable extends ShoppingItems
    with TableInfo<$ShoppingItemsTable, ShoppingItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShoppingItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _normalizedMeta = const VerificationMeta(
    'normalized',
  );
  @override
  late final GeneratedColumn<String> normalized = GeneratedColumn<String>(
    'normalized',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
    'amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<String> departmentId = GeneratedColumn<String>(
    'department_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeIdsMeta = const VerificationMeta(
    'storeIds',
  );
  @override
  late final GeneratedColumn<String> storeIds = GeneratedColumn<String>(
    'store_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _addedByMeta = const VerificationMeta(
    'addedBy',
  );
  @override
  late final GeneratedColumn<String> addedBy = GeneratedColumn<String>(
    'added_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doneAtMeta = const VerificationMeta('doneAt');
  @override
  late final GeneratedColumn<int> doneAt = GeneratedColumn<int>(
    'done_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _doneStoreIdMeta = const VerificationMeta(
    'doneStoreId',
  );
  @override
  late final GeneratedColumn<String> doneStoreId = GeneratedColumn<String>(
    'done_store_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    normalized,
    amount,
    unit,
    note,
    departmentId,
    storeIds,
    status,
    addedBy,
    source,
    createdAt,
    doneAt,
    doneStoreId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shopping_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShoppingItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('normalized')) {
      context.handle(
        _normalizedMeta,
        normalized.isAcceptableOrUnknown(data['normalized']!, _normalizedMeta),
      );
    } else if (isInserting) {
      context.missing(_normalizedMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(
        _amountMeta,
        amount.isAcceptableOrUnknown(data['amount']!, _amountMeta),
      );
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentIdMeta);
    }
    if (data.containsKey('store_ids')) {
      context.handle(
        _storeIdsMeta,
        storeIds.isAcceptableOrUnknown(data['store_ids']!, _storeIdsMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('added_by')) {
      context.handle(
        _addedByMeta,
        addedBy.isAcceptableOrUnknown(data['added_by']!, _addedByMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('done_at')) {
      context.handle(
        _doneAtMeta,
        doneAt.isAcceptableOrUnknown(data['done_at']!, _doneAtMeta),
      );
    }
    if (data.containsKey('done_store_id')) {
      context.handle(
        _doneStoreIdMeta,
        doneStoreId.isAcceptableOrUnknown(
          data['done_store_id']!,
          _doneStoreIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShoppingItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShoppingItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      normalized: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}normalized'],
      )!,
      amount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount'],
      ),
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department_id'],
      )!,
      storeIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_ids'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      addedBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}added_by'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      doneAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}done_at'],
      ),
      doneStoreId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}done_store_id'],
      ),
    );
  }

  @override
  $ShoppingItemsTable createAlias(String alias) {
    return $ShoppingItemsTable(attachedDatabase, alias);
  }
}

class ShoppingItem extends DataClass implements Insertable<ShoppingItem> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String name;

  /// `TextNorm.key(name)` — für Zusammenführen und Historie.
  final String normalized;
  final double? amount;
  final String? unit;
  final String? note;
  final String departmentId;

  /// Kommagetrennte Laden-IDs; leer = egal.
  final String storeIds;

  /// `ItemStatus`-Index (offen, erledigt, gab's nicht).
  final int status;
  final String? addedBy;

  /// Herkunft, z. B. „Lasagne (Do)“, wenn aus einem Rezept.
  final String? source;
  final int createdAt;
  final int? doneAt;
  final String? doneStoreId;
  const ShoppingItem({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.name,
    required this.normalized,
    this.amount,
    this.unit,
    this.note,
    required this.departmentId,
    required this.storeIds,
    required this.status,
    this.addedBy,
    this.source,
    required this.createdAt,
    this.doneAt,
    this.doneStoreId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['normalized'] = Variable<String>(normalized);
    if (!nullToAbsent || amount != null) {
      map['amount'] = Variable<double>(amount);
    }
    if (!nullToAbsent || unit != null) {
      map['unit'] = Variable<String>(unit);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['department_id'] = Variable<String>(departmentId);
    map['store_ids'] = Variable<String>(storeIds);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || addedBy != null) {
      map['added_by'] = Variable<String>(addedBy);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || doneAt != null) {
      map['done_at'] = Variable<int>(doneAt);
    }
    if (!nullToAbsent || doneStoreId != null) {
      map['done_store_id'] = Variable<String>(doneStoreId);
    }
    return map;
  }

  ShoppingItemsCompanion toCompanion(bool nullToAbsent) {
    return ShoppingItemsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: Value(name),
      normalized: Value(normalized),
      amount: amount == null && nullToAbsent
          ? const Value.absent()
          : Value(amount),
      unit: unit == null && nullToAbsent ? const Value.absent() : Value(unit),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      departmentId: Value(departmentId),
      storeIds: Value(storeIds),
      status: Value(status),
      addedBy: addedBy == null && nullToAbsent
          ? const Value.absent()
          : Value(addedBy),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      createdAt: Value(createdAt),
      doneAt: doneAt == null && nullToAbsent
          ? const Value.absent()
          : Value(doneAt),
      doneStoreId: doneStoreId == null && nullToAbsent
          ? const Value.absent()
          : Value(doneStoreId),
    );
  }

  factory ShoppingItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShoppingItem(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      normalized: serializer.fromJson<String>(json['normalized']),
      amount: serializer.fromJson<double?>(json['amount']),
      unit: serializer.fromJson<String?>(json['unit']),
      note: serializer.fromJson<String?>(json['note']),
      departmentId: serializer.fromJson<String>(json['departmentId']),
      storeIds: serializer.fromJson<String>(json['storeIds']),
      status: serializer.fromJson<int>(json['status']),
      addedBy: serializer.fromJson<String?>(json['addedBy']),
      source: serializer.fromJson<String?>(json['source']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      doneAt: serializer.fromJson<int?>(json['doneAt']),
      doneStoreId: serializer.fromJson<String?>(json['doneStoreId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'normalized': serializer.toJson<String>(normalized),
      'amount': serializer.toJson<double?>(amount),
      'unit': serializer.toJson<String?>(unit),
      'note': serializer.toJson<String?>(note),
      'departmentId': serializer.toJson<String>(departmentId),
      'storeIds': serializer.toJson<String>(storeIds),
      'status': serializer.toJson<int>(status),
      'addedBy': serializer.toJson<String?>(addedBy),
      'source': serializer.toJson<String?>(source),
      'createdAt': serializer.toJson<int>(createdAt),
      'doneAt': serializer.toJson<int?>(doneAt),
      'doneStoreId': serializer.toJson<String?>(doneStoreId),
    };
  }

  ShoppingItem copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? name,
    String? normalized,
    Value<double?> amount = const Value.absent(),
    Value<String?> unit = const Value.absent(),
    Value<String?> note = const Value.absent(),
    String? departmentId,
    String? storeIds,
    int? status,
    Value<String?> addedBy = const Value.absent(),
    Value<String?> source = const Value.absent(),
    int? createdAt,
    Value<int?> doneAt = const Value.absent(),
    Value<String?> doneStoreId = const Value.absent(),
  }) => ShoppingItem(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    normalized: normalized ?? this.normalized,
    amount: amount.present ? amount.value : this.amount,
    unit: unit.present ? unit.value : this.unit,
    note: note.present ? note.value : this.note,
    departmentId: departmentId ?? this.departmentId,
    storeIds: storeIds ?? this.storeIds,
    status: status ?? this.status,
    addedBy: addedBy.present ? addedBy.value : this.addedBy,
    source: source.present ? source.value : this.source,
    createdAt: createdAt ?? this.createdAt,
    doneAt: doneAt.present ? doneAt.value : this.doneAt,
    doneStoreId: doneStoreId.present ? doneStoreId.value : this.doneStoreId,
  );
  ShoppingItem copyWithCompanion(ShoppingItemsCompanion data) {
    return ShoppingItem(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      normalized: data.normalized.present
          ? data.normalized.value
          : this.normalized,
      amount: data.amount.present ? data.amount.value : this.amount,
      unit: data.unit.present ? data.unit.value : this.unit,
      note: data.note.present ? data.note.value : this.note,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
      storeIds: data.storeIds.present ? data.storeIds.value : this.storeIds,
      status: data.status.present ? data.status.value : this.status,
      addedBy: data.addedBy.present ? data.addedBy.value : this.addedBy,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      doneAt: data.doneAt.present ? data.doneAt.value : this.doneAt,
      doneStoreId: data.doneStoreId.present
          ? data.doneStoreId.value
          : this.doneStoreId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItem(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('normalized: $normalized, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('departmentId: $departmentId, ')
          ..write('storeIds: $storeIds, ')
          ..write('status: $status, ')
          ..write('addedBy: $addedBy, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('doneAt: $doneAt, ')
          ..write('doneStoreId: $doneStoreId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    normalized,
    amount,
    unit,
    note,
    departmentId,
    storeIds,
    status,
    addedBy,
    source,
    createdAt,
    doneAt,
    doneStoreId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShoppingItem &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.normalized == this.normalized &&
          other.amount == this.amount &&
          other.unit == this.unit &&
          other.note == this.note &&
          other.departmentId == this.departmentId &&
          other.storeIds == this.storeIds &&
          other.status == this.status &&
          other.addedBy == this.addedBy &&
          other.source == this.source &&
          other.createdAt == this.createdAt &&
          other.doneAt == this.doneAt &&
          other.doneStoreId == this.doneStoreId);
}

class ShoppingItemsCompanion extends UpdateCompanion<ShoppingItem> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<String> normalized;
  final Value<double?> amount;
  final Value<String?> unit;
  final Value<String?> note;
  final Value<String> departmentId;
  final Value<String> storeIds;
  final Value<int> status;
  final Value<String?> addedBy;
  final Value<String?> source;
  final Value<int> createdAt;
  final Value<int?> doneAt;
  final Value<String?> doneStoreId;
  final Value<int> rowid;
  const ShoppingItemsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.normalized = const Value.absent(),
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    this.departmentId = const Value.absent(),
    this.storeIds = const Value.absent(),
    this.status = const Value.absent(),
    this.addedBy = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.doneAt = const Value.absent(),
    this.doneStoreId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShoppingItemsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    required String normalized,
    this.amount = const Value.absent(),
    this.unit = const Value.absent(),
    this.note = const Value.absent(),
    required String departmentId,
    this.storeIds = const Value.absent(),
    this.status = const Value.absent(),
    this.addedBy = const Value.absent(),
    this.source = const Value.absent(),
    required int createdAt,
    this.doneAt = const Value.absent(),
    this.doneStoreId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       normalized = Value(normalized),
       departmentId = Value(departmentId),
       createdAt = Value(createdAt);
  static Insertable<ShoppingItem> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<String>? normalized,
    Expression<double>? amount,
    Expression<String>? unit,
    Expression<String>? note,
    Expression<String>? departmentId,
    Expression<String>? storeIds,
    Expression<int>? status,
    Expression<String>? addedBy,
    Expression<String>? source,
    Expression<int>? createdAt,
    Expression<int>? doneAt,
    Expression<String>? doneStoreId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (normalized != null) 'normalized': normalized,
      if (amount != null) 'amount': amount,
      if (unit != null) 'unit': unit,
      if (note != null) 'note': note,
      if (departmentId != null) 'department_id': departmentId,
      if (storeIds != null) 'store_ids': storeIds,
      if (status != null) 'status': status,
      if (addedBy != null) 'added_by': addedBy,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
      if (doneAt != null) 'done_at': doneAt,
      if (doneStoreId != null) 'done_store_id': doneStoreId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShoppingItemsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? name,
    Value<String>? normalized,
    Value<double?>? amount,
    Value<String?>? unit,
    Value<String?>? note,
    Value<String>? departmentId,
    Value<String>? storeIds,
    Value<int>? status,
    Value<String?>? addedBy,
    Value<String?>? source,
    Value<int>? createdAt,
    Value<int?>? doneAt,
    Value<String?>? doneStoreId,
    Value<int>? rowid,
  }) {
    return ShoppingItemsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      normalized: normalized ?? this.normalized,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      departmentId: departmentId ?? this.departmentId,
      storeIds: storeIds ?? this.storeIds,
      status: status ?? this.status,
      addedBy: addedBy ?? this.addedBy,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
      doneAt: doneAt ?? this.doneAt,
      doneStoreId: doneStoreId ?? this.doneStoreId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (normalized.present) {
      map['normalized'] = Variable<String>(normalized.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<String>(departmentId.value);
    }
    if (storeIds.present) {
      map['store_ids'] = Variable<String>(storeIds.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (addedBy.present) {
      map['added_by'] = Variable<String>(addedBy.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (doneAt.present) {
      map['done_at'] = Variable<int>(doneAt.value);
    }
    if (doneStoreId.present) {
      map['done_store_id'] = Variable<String>(doneStoreId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShoppingItemsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('normalized: $normalized, ')
          ..write('amount: $amount, ')
          ..write('unit: $unit, ')
          ..write('note: $note, ')
          ..write('departmentId: $departmentId, ')
          ..write('storeIds: $storeIds, ')
          ..write('status: $status, ')
          ..write('addedBy: $addedBy, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt, ')
          ..write('doneAt: $doneAt, ')
          ..write('doneStoreId: $doneStoreId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProductMemoriesTable extends ProductMemories
    with TableInfo<$ProductMemoriesTable, ProductMemory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductMemoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _departmentIdMeta = const VerificationMeta(
    'departmentId',
  );
  @override
  late final GeneratedColumn<String> departmentId = GeneratedColumn<String>(
    'department_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _storeCountsMeta = const VerificationMeta(
    'storeCounts',
  );
  @override
  late final GeneratedColumn<String> storeCounts = GeneratedColumn<String>(
    'store_counts',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _usageCountMeta = const VerificationMeta(
    'usageCount',
  );
  @override
  late final GeneratedColumn<int> usageCount = GeneratedColumn<int>(
    'usage_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastBoughtAtMeta = const VerificationMeta(
    'lastBoughtAt',
  );
  @override
  late final GeneratedColumn<int> lastBoughtAt = GeneratedColumn<int>(
    'last_bought_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _avgIntervalDaysMeta = const VerificationMeta(
    'avgIntervalDays',
  );
  @override
  late final GeneratedColumn<double> avgIntervalDays = GeneratedColumn<double>(
    'avg_interval_days',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stapleMeta = const VerificationMeta('staple');
  @override
  late final GeneratedColumn<bool> staple = GeneratedColumn<bool>(
    'staple',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("staple" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    departmentId,
    storeCounts,
    usageCount,
    lastBoughtAt,
    avgIntervalDays,
    staple,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'product_memories';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductMemory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('department_id')) {
      context.handle(
        _departmentIdMeta,
        departmentId.isAcceptableOrUnknown(
          data['department_id']!,
          _departmentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_departmentIdMeta);
    }
    if (data.containsKey('store_counts')) {
      context.handle(
        _storeCountsMeta,
        storeCounts.isAcceptableOrUnknown(
          data['store_counts']!,
          _storeCountsMeta,
        ),
      );
    }
    if (data.containsKey('usage_count')) {
      context.handle(
        _usageCountMeta,
        usageCount.isAcceptableOrUnknown(data['usage_count']!, _usageCountMeta),
      );
    }
    if (data.containsKey('last_bought_at')) {
      context.handle(
        _lastBoughtAtMeta,
        lastBoughtAt.isAcceptableOrUnknown(
          data['last_bought_at']!,
          _lastBoughtAtMeta,
        ),
      );
    }
    if (data.containsKey('avg_interval_days')) {
      context.handle(
        _avgIntervalDaysMeta,
        avgIntervalDays.isAcceptableOrUnknown(
          data['avg_interval_days']!,
          _avgIntervalDaysMeta,
        ),
      );
    }
    if (data.containsKey('staple')) {
      context.handle(
        _stapleMeta,
        staple.isAcceptableOrUnknown(data['staple']!, _stapleMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductMemory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductMemory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      departmentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}department_id'],
      )!,
      storeCounts: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store_counts'],
      )!,
      usageCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}usage_count'],
      )!,
      lastBoughtAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_bought_at'],
      ),
      avgIntervalDays: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}avg_interval_days'],
      ),
      staple: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}staple'],
      )!,
    );
  }

  @override
  $ProductMemoriesTable createAlias(String alias) {
    return $ProductMemoriesTable(attachedDatabase, alias);
  }
}

class ProductMemory extends DataClass implements Insertable<ProductMemory> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String name;
  final String departmentId;

  /// Laden-ID → Anzahl Käufe dort, als `id:n,id:n`.
  final String storeCounts;
  final int usageCount;
  final int? lastBoughtAt;

  /// Gleitender Mittelwert der Tage zwischen zwei Käufen.
  final double? avgIntervalDays;

  /// „Immer da haben“ (Vorrat) — Vorschlag, wenn lange nicht gekauft.
  final bool staple;
  const ProductMemory({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.name,
    required this.departmentId,
    required this.storeCounts,
    required this.usageCount,
    this.lastBoughtAt,
    this.avgIntervalDays,
    required this.staple,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['department_id'] = Variable<String>(departmentId);
    map['store_counts'] = Variable<String>(storeCounts);
    map['usage_count'] = Variable<int>(usageCount);
    if (!nullToAbsent || lastBoughtAt != null) {
      map['last_bought_at'] = Variable<int>(lastBoughtAt);
    }
    if (!nullToAbsent || avgIntervalDays != null) {
      map['avg_interval_days'] = Variable<double>(avgIntervalDays);
    }
    map['staple'] = Variable<bool>(staple);
    return map;
  }

  ProductMemoriesCompanion toCompanion(bool nullToAbsent) {
    return ProductMemoriesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: Value(name),
      departmentId: Value(departmentId),
      storeCounts: Value(storeCounts),
      usageCount: Value(usageCount),
      lastBoughtAt: lastBoughtAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBoughtAt),
      avgIntervalDays: avgIntervalDays == null && nullToAbsent
          ? const Value.absent()
          : Value(avgIntervalDays),
      staple: Value(staple),
    );
  }

  factory ProductMemory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductMemory(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      departmentId: serializer.fromJson<String>(json['departmentId']),
      storeCounts: serializer.fromJson<String>(json['storeCounts']),
      usageCount: serializer.fromJson<int>(json['usageCount']),
      lastBoughtAt: serializer.fromJson<int?>(json['lastBoughtAt']),
      avgIntervalDays: serializer.fromJson<double?>(json['avgIntervalDays']),
      staple: serializer.fromJson<bool>(json['staple']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'departmentId': serializer.toJson<String>(departmentId),
      'storeCounts': serializer.toJson<String>(storeCounts),
      'usageCount': serializer.toJson<int>(usageCount),
      'lastBoughtAt': serializer.toJson<int?>(lastBoughtAt),
      'avgIntervalDays': serializer.toJson<double?>(avgIntervalDays),
      'staple': serializer.toJson<bool>(staple),
    };
  }

  ProductMemory copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? name,
    String? departmentId,
    String? storeCounts,
    int? usageCount,
    Value<int?> lastBoughtAt = const Value.absent(),
    Value<double?> avgIntervalDays = const Value.absent(),
    bool? staple,
  }) => ProductMemory(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    departmentId: departmentId ?? this.departmentId,
    storeCounts: storeCounts ?? this.storeCounts,
    usageCount: usageCount ?? this.usageCount,
    lastBoughtAt: lastBoughtAt.present ? lastBoughtAt.value : this.lastBoughtAt,
    avgIntervalDays: avgIntervalDays.present
        ? avgIntervalDays.value
        : this.avgIntervalDays,
    staple: staple ?? this.staple,
  );
  ProductMemory copyWithCompanion(ProductMemoriesCompanion data) {
    return ProductMemory(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      departmentId: data.departmentId.present
          ? data.departmentId.value
          : this.departmentId,
      storeCounts: data.storeCounts.present
          ? data.storeCounts.value
          : this.storeCounts,
      usageCount: data.usageCount.present
          ? data.usageCount.value
          : this.usageCount,
      lastBoughtAt: data.lastBoughtAt.present
          ? data.lastBoughtAt.value
          : this.lastBoughtAt,
      avgIntervalDays: data.avgIntervalDays.present
          ? data.avgIntervalDays.value
          : this.avgIntervalDays,
      staple: data.staple.present ? data.staple.value : this.staple,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductMemory(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('departmentId: $departmentId, ')
          ..write('storeCounts: $storeCounts, ')
          ..write('usageCount: $usageCount, ')
          ..write('lastBoughtAt: $lastBoughtAt, ')
          ..write('avgIntervalDays: $avgIntervalDays, ')
          ..write('staple: $staple')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    departmentId,
    storeCounts,
    usageCount,
    lastBoughtAt,
    avgIntervalDays,
    staple,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductMemory &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.departmentId == this.departmentId &&
          other.storeCounts == this.storeCounts &&
          other.usageCount == this.usageCount &&
          other.lastBoughtAt == this.lastBoughtAt &&
          other.avgIntervalDays == this.avgIntervalDays &&
          other.staple == this.staple);
}

class ProductMemoriesCompanion extends UpdateCompanion<ProductMemory> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<String> departmentId;
  final Value<String> storeCounts;
  final Value<int> usageCount;
  final Value<int?> lastBoughtAt;
  final Value<double?> avgIntervalDays;
  final Value<bool> staple;
  final Value<int> rowid;
  const ProductMemoriesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.departmentId = const Value.absent(),
    this.storeCounts = const Value.absent(),
    this.usageCount = const Value.absent(),
    this.lastBoughtAt = const Value.absent(),
    this.avgIntervalDays = const Value.absent(),
    this.staple = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProductMemoriesCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    required String departmentId,
    this.storeCounts = const Value.absent(),
    this.usageCount = const Value.absent(),
    this.lastBoughtAt = const Value.absent(),
    this.avgIntervalDays = const Value.absent(),
    this.staple = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name),
       departmentId = Value(departmentId);
  static Insertable<ProductMemory> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<String>? departmentId,
    Expression<String>? storeCounts,
    Expression<int>? usageCount,
    Expression<int>? lastBoughtAt,
    Expression<double>? avgIntervalDays,
    Expression<bool>? staple,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (departmentId != null) 'department_id': departmentId,
      if (storeCounts != null) 'store_counts': storeCounts,
      if (usageCount != null) 'usage_count': usageCount,
      if (lastBoughtAt != null) 'last_bought_at': lastBoughtAt,
      if (avgIntervalDays != null) 'avg_interval_days': avgIntervalDays,
      if (staple != null) 'staple': staple,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProductMemoriesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? name,
    Value<String>? departmentId,
    Value<String>? storeCounts,
    Value<int>? usageCount,
    Value<int?>? lastBoughtAt,
    Value<double?>? avgIntervalDays,
    Value<bool>? staple,
    Value<int>? rowid,
  }) {
    return ProductMemoriesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      departmentId: departmentId ?? this.departmentId,
      storeCounts: storeCounts ?? this.storeCounts,
      usageCount: usageCount ?? this.usageCount,
      lastBoughtAt: lastBoughtAt ?? this.lastBoughtAt,
      avgIntervalDays: avgIntervalDays ?? this.avgIntervalDays,
      staple: staple ?? this.staple,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (departmentId.present) {
      map['department_id'] = Variable<String>(departmentId.value);
    }
    if (storeCounts.present) {
      map['store_counts'] = Variable<String>(storeCounts.value);
    }
    if (usageCount.present) {
      map['usage_count'] = Variable<int>(usageCount.value);
    }
    if (lastBoughtAt.present) {
      map['last_bought_at'] = Variable<int>(lastBoughtAt.value);
    }
    if (avgIntervalDays.present) {
      map['avg_interval_days'] = Variable<double>(avgIntervalDays.value);
    }
    if (staple.present) {
      map['staple'] = Variable<bool>(staple.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductMemoriesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('departmentId: $departmentId, ')
          ..write('storeCounts: $storeCounts, ')
          ..write('usageCount: $usageCount, ')
          ..write('lastBoughtAt: $lastBoughtAt, ')
          ..write('avgIntervalDays: $avgIntervalDays, ')
          ..write('staple: $staple, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipesTable extends Recipes with TableInfo<$RecipesTable, Recipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(4),
  );
  static const VerificationMeta _prepMinutesMeta = const VerificationMeta(
    'prepMinutes',
  );
  @override
  late final GeneratedColumn<int> prepMinutes = GeneratedColumn<int>(
    'prep_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cookMinutesMeta = const VerificationMeta(
    'cookMinutes',
  );
  @override
  late final GeneratedColumn<int> cookMinutes = GeneratedColumn<int>(
    'cook_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restMinutesMeta = const VerificationMeta(
    'restMinutes',
  );
  @override
  late final GeneratedColumn<int> restMinutes = GeneratedColumn<int>(
    'rest_minutes',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _ingredientsMeta = const VerificationMeta(
    'ingredients',
  );
  @override
  late final GeneratedColumn<String> ingredients = GeneratedColumn<String>(
    'ingredients',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _stepsMeta = const VerificationMeta('steps');
  @override
  late final GeneratedColumn<String> steps = GeneratedColumn<String>(
    'steps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _tipsMeta = const VerificationMeta('tips');
  @override
  late final GeneratedColumn<String> tips = GeneratedColumn<String>(
    'tips',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storyMeta = const VerificationMeta('story');
  @override
  late final GeneratedColumn<String> story = GeneratedColumn<String>(
    'story',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tagsMeta = const VerificationMeta('tags');
  @override
  late final GeneratedColumn<String> tags = GeneratedColumn<String>(
    'tags',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _allergensMeta = const VerificationMeta(
    'allergens',
  );
  @override
  late final GeneratedColumn<String> allergens = GeneratedColumn<String>(
    'allergens',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _freeOfMeta = const VerificationMeta('freeOf');
  @override
  late final GeneratedColumn<String> freeOf = GeneratedColumn<String>(
    'free_of',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _collectionIdsMeta = const VerificationMeta(
    'collectionIds',
  );
  @override
  late final GeneratedColumn<String> collectionIds = GeneratedColumn<String>(
    'collection_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _favoriteMeta = const VerificationMeta(
    'favorite',
  );
  @override
  late final GeneratedColumn<bool> favorite = GeneratedColumn<bool>(
    'favorite',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("favorite" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastCookedAtMeta = const VerificationMeta(
    'lastCookedAt',
  );
  @override
  late final GeneratedColumn<int> lastCookedAt = GeneratedColumn<int>(
    'last_cooked_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    title,
    servings,
    prepMinutes,
    cookMinutes,
    restMinutes,
    difficulty,
    ingredients,
    steps,
    tips,
    story,
    source,
    tags,
    allergens,
    freeOf,
    collectionIds,
    favorite,
    createdBy,
    createdAt,
    lastCookedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(
    Insertable<Recipe> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('prep_minutes')) {
      context.handle(
        _prepMinutesMeta,
        prepMinutes.isAcceptableOrUnknown(
          data['prep_minutes']!,
          _prepMinutesMeta,
        ),
      );
    }
    if (data.containsKey('cook_minutes')) {
      context.handle(
        _cookMinutesMeta,
        cookMinutes.isAcceptableOrUnknown(
          data['cook_minutes']!,
          _cookMinutesMeta,
        ),
      );
    }
    if (data.containsKey('rest_minutes')) {
      context.handle(
        _restMinutesMeta,
        restMinutes.isAcceptableOrUnknown(
          data['rest_minutes']!,
          _restMinutesMeta,
        ),
      );
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    }
    if (data.containsKey('ingredients')) {
      context.handle(
        _ingredientsMeta,
        ingredients.isAcceptableOrUnknown(
          data['ingredients']!,
          _ingredientsMeta,
        ),
      );
    }
    if (data.containsKey('steps')) {
      context.handle(
        _stepsMeta,
        steps.isAcceptableOrUnknown(data['steps']!, _stepsMeta),
      );
    }
    if (data.containsKey('tips')) {
      context.handle(
        _tipsMeta,
        tips.isAcceptableOrUnknown(data['tips']!, _tipsMeta),
      );
    }
    if (data.containsKey('story')) {
      context.handle(
        _storyMeta,
        story.isAcceptableOrUnknown(data['story']!, _storyMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('tags')) {
      context.handle(
        _tagsMeta,
        tags.isAcceptableOrUnknown(data['tags']!, _tagsMeta),
      );
    }
    if (data.containsKey('allergens')) {
      context.handle(
        _allergensMeta,
        allergens.isAcceptableOrUnknown(data['allergens']!, _allergensMeta),
      );
    }
    if (data.containsKey('free_of')) {
      context.handle(
        _freeOfMeta,
        freeOf.isAcceptableOrUnknown(data['free_of']!, _freeOfMeta),
      );
    }
    if (data.containsKey('collection_ids')) {
      context.handle(
        _collectionIdsMeta,
        collectionIds.isAcceptableOrUnknown(
          data['collection_ids']!,
          _collectionIdsMeta,
        ),
      );
    }
    if (data.containsKey('favorite')) {
      context.handle(
        _favoriteMeta,
        favorite.isAcceptableOrUnknown(data['favorite']!, _favoriteMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_cooked_at')) {
      context.handle(
        _lastCookedAtMeta,
        lastCookedAt.isAcceptableOrUnknown(
          data['last_cooked_at']!,
          _lastCookedAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recipe(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      )!,
      prepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prep_minutes'],
      ),
      cookMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cook_minutes'],
      ),
      restMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_minutes'],
      ),
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}difficulty'],
      )!,
      ingredients: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ingredients'],
      )!,
      steps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}steps'],
      )!,
      tips: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tips'],
      ),
      story: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}story'],
      ),
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      ),
      tags: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tags'],
      )!,
      allergens: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}allergens'],
      )!,
      freeOf: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}free_of'],
      )!,
      collectionIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}collection_ids'],
      )!,
      favorite: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}favorite'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      lastCookedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_cooked_at'],
      ),
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }
}

class Recipe extends DataClass implements Insertable<Recipe> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String title;
  final int servings;
  final int? prepMinutes;
  final int? cookMinutes;
  final int? restMinutes;

  /// 0 = keine Angabe, 1 leicht, 2 mittel, 3 anspruchsvoll.
  final int difficulty;

  /// Eine Zutat pro Zeile („200 g Mehl“), Reihenfolge der Verwendung.
  final String ingredients;

  /// Schritte, durch Leerzeile getrennt.
  final String steps;
  final String? tips;

  /// Anekdote / Familiengeschichte (steht am Ende des Rezepts).
  final String? story;
  final String? source;

  /// Kommagetrennte Schlagworte.
  final String tags;

  /// Zusätzlich angegebene Allergene/Unverträglichkeiten (Codes, kommagetrennt),
  /// die die Erkennung aus den Zutaten nicht findet.
  final String allergens;

  /// Codes, die die Erkennung fälschlich findet (z. B. laktosefreie Milch).
  final String freeOf;

  /// Kommagetrennte Sammlungs-IDs.
  final String collectionIds;
  final bool favorite;
  final String? createdBy;
  final int createdAt;
  final int? lastCookedAt;
  const Recipe({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.title,
    required this.servings,
    this.prepMinutes,
    this.cookMinutes,
    this.restMinutes,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
    this.tips,
    this.story,
    this.source,
    required this.tags,
    required this.allergens,
    required this.freeOf,
    required this.collectionIds,
    required this.favorite,
    this.createdBy,
    required this.createdAt,
    this.lastCookedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['title'] = Variable<String>(title);
    map['servings'] = Variable<int>(servings);
    if (!nullToAbsent || prepMinutes != null) {
      map['prep_minutes'] = Variable<int>(prepMinutes);
    }
    if (!nullToAbsent || cookMinutes != null) {
      map['cook_minutes'] = Variable<int>(cookMinutes);
    }
    if (!nullToAbsent || restMinutes != null) {
      map['rest_minutes'] = Variable<int>(restMinutes);
    }
    map['difficulty'] = Variable<int>(difficulty);
    map['ingredients'] = Variable<String>(ingredients);
    map['steps'] = Variable<String>(steps);
    if (!nullToAbsent || tips != null) {
      map['tips'] = Variable<String>(tips);
    }
    if (!nullToAbsent || story != null) {
      map['story'] = Variable<String>(story);
    }
    if (!nullToAbsent || source != null) {
      map['source'] = Variable<String>(source);
    }
    map['tags'] = Variable<String>(tags);
    map['allergens'] = Variable<String>(allergens);
    map['free_of'] = Variable<String>(freeOf);
    map['collection_ids'] = Variable<String>(collectionIds);
    map['favorite'] = Variable<bool>(favorite);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || lastCookedAt != null) {
      map['last_cooked_at'] = Variable<int>(lastCookedAt);
    }
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      title: Value(title),
      servings: Value(servings),
      prepMinutes: prepMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(prepMinutes),
      cookMinutes: cookMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(cookMinutes),
      restMinutes: restMinutes == null && nullToAbsent
          ? const Value.absent()
          : Value(restMinutes),
      difficulty: Value(difficulty),
      ingredients: Value(ingredients),
      steps: Value(steps),
      tips: tips == null && nullToAbsent ? const Value.absent() : Value(tips),
      story: story == null && nullToAbsent
          ? const Value.absent()
          : Value(story),
      source: source == null && nullToAbsent
          ? const Value.absent()
          : Value(source),
      tags: Value(tags),
      allergens: Value(allergens),
      freeOf: Value(freeOf),
      collectionIds: Value(collectionIds),
      favorite: Value(favorite),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      lastCookedAt: lastCookedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastCookedAt),
    );
  }

  factory Recipe.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recipe(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      title: serializer.fromJson<String>(json['title']),
      servings: serializer.fromJson<int>(json['servings']),
      prepMinutes: serializer.fromJson<int?>(json['prepMinutes']),
      cookMinutes: serializer.fromJson<int?>(json['cookMinutes']),
      restMinutes: serializer.fromJson<int?>(json['restMinutes']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      ingredients: serializer.fromJson<String>(json['ingredients']),
      steps: serializer.fromJson<String>(json['steps']),
      tips: serializer.fromJson<String?>(json['tips']),
      story: serializer.fromJson<String?>(json['story']),
      source: serializer.fromJson<String?>(json['source']),
      tags: serializer.fromJson<String>(json['tags']),
      allergens: serializer.fromJson<String>(json['allergens']),
      freeOf: serializer.fromJson<String>(json['freeOf']),
      collectionIds: serializer.fromJson<String>(json['collectionIds']),
      favorite: serializer.fromJson<bool>(json['favorite']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      lastCookedAt: serializer.fromJson<int?>(json['lastCookedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'title': serializer.toJson<String>(title),
      'servings': serializer.toJson<int>(servings),
      'prepMinutes': serializer.toJson<int?>(prepMinutes),
      'cookMinutes': serializer.toJson<int?>(cookMinutes),
      'restMinutes': serializer.toJson<int?>(restMinutes),
      'difficulty': serializer.toJson<int>(difficulty),
      'ingredients': serializer.toJson<String>(ingredients),
      'steps': serializer.toJson<String>(steps),
      'tips': serializer.toJson<String?>(tips),
      'story': serializer.toJson<String?>(story),
      'source': serializer.toJson<String?>(source),
      'tags': serializer.toJson<String>(tags),
      'allergens': serializer.toJson<String>(allergens),
      'freeOf': serializer.toJson<String>(freeOf),
      'collectionIds': serializer.toJson<String>(collectionIds),
      'favorite': serializer.toJson<bool>(favorite),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<int>(createdAt),
      'lastCookedAt': serializer.toJson<int?>(lastCookedAt),
    };
  }

  Recipe copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? title,
    int? servings,
    Value<int?> prepMinutes = const Value.absent(),
    Value<int?> cookMinutes = const Value.absent(),
    Value<int?> restMinutes = const Value.absent(),
    int? difficulty,
    String? ingredients,
    String? steps,
    Value<String?> tips = const Value.absent(),
    Value<String?> story = const Value.absent(),
    Value<String?> source = const Value.absent(),
    String? tags,
    String? allergens,
    String? freeOf,
    String? collectionIds,
    bool? favorite,
    Value<String?> createdBy = const Value.absent(),
    int? createdAt,
    Value<int?> lastCookedAt = const Value.absent(),
  }) => Recipe(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    title: title ?? this.title,
    servings: servings ?? this.servings,
    prepMinutes: prepMinutes.present ? prepMinutes.value : this.prepMinutes,
    cookMinutes: cookMinutes.present ? cookMinutes.value : this.cookMinutes,
    restMinutes: restMinutes.present ? restMinutes.value : this.restMinutes,
    difficulty: difficulty ?? this.difficulty,
    ingredients: ingredients ?? this.ingredients,
    steps: steps ?? this.steps,
    tips: tips.present ? tips.value : this.tips,
    story: story.present ? story.value : this.story,
    source: source.present ? source.value : this.source,
    tags: tags ?? this.tags,
    allergens: allergens ?? this.allergens,
    freeOf: freeOf ?? this.freeOf,
    collectionIds: collectionIds ?? this.collectionIds,
    favorite: favorite ?? this.favorite,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    lastCookedAt: lastCookedAt.present ? lastCookedAt.value : this.lastCookedAt,
  );
  Recipe copyWithCompanion(RecipesCompanion data) {
    return Recipe(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      title: data.title.present ? data.title.value : this.title,
      servings: data.servings.present ? data.servings.value : this.servings,
      prepMinutes: data.prepMinutes.present
          ? data.prepMinutes.value
          : this.prepMinutes,
      cookMinutes: data.cookMinutes.present
          ? data.cookMinutes.value
          : this.cookMinutes,
      restMinutes: data.restMinutes.present
          ? data.restMinutes.value
          : this.restMinutes,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      ingredients: data.ingredients.present
          ? data.ingredients.value
          : this.ingredients,
      steps: data.steps.present ? data.steps.value : this.steps,
      tips: data.tips.present ? data.tips.value : this.tips,
      story: data.story.present ? data.story.value : this.story,
      source: data.source.present ? data.source.value : this.source,
      tags: data.tags.present ? data.tags.value : this.tags,
      allergens: data.allergens.present ? data.allergens.value : this.allergens,
      freeOf: data.freeOf.present ? data.freeOf.value : this.freeOf,
      collectionIds: data.collectionIds.present
          ? data.collectionIds.value
          : this.collectionIds,
      favorite: data.favorite.present ? data.favorite.value : this.favorite,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastCookedAt: data.lastCookedAt.present
          ? data.lastCookedAt.value
          : this.lastCookedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recipe(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('title: $title, ')
          ..write('servings: $servings, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('restMinutes: $restMinutes, ')
          ..write('difficulty: $difficulty, ')
          ..write('ingredients: $ingredients, ')
          ..write('steps: $steps, ')
          ..write('tips: $tips, ')
          ..write('story: $story, ')
          ..write('source: $source, ')
          ..write('tags: $tags, ')
          ..write('allergens: $allergens, ')
          ..write('freeOf: $freeOf, ')
          ..write('collectionIds: $collectionIds, ')
          ..write('favorite: $favorite, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastCookedAt: $lastCookedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    title,
    servings,
    prepMinutes,
    cookMinutes,
    restMinutes,
    difficulty,
    ingredients,
    steps,
    tips,
    story,
    source,
    tags,
    allergens,
    freeOf,
    collectionIds,
    favorite,
    createdBy,
    createdAt,
    lastCookedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recipe &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.title == this.title &&
          other.servings == this.servings &&
          other.prepMinutes == this.prepMinutes &&
          other.cookMinutes == this.cookMinutes &&
          other.restMinutes == this.restMinutes &&
          other.difficulty == this.difficulty &&
          other.ingredients == this.ingredients &&
          other.steps == this.steps &&
          other.tips == this.tips &&
          other.story == this.story &&
          other.source == this.source &&
          other.tags == this.tags &&
          other.allergens == this.allergens &&
          other.freeOf == this.freeOf &&
          other.collectionIds == this.collectionIds &&
          other.favorite == this.favorite &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.lastCookedAt == this.lastCookedAt);
}

class RecipesCompanion extends UpdateCompanion<Recipe> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> title;
  final Value<int> servings;
  final Value<int?> prepMinutes;
  final Value<int?> cookMinutes;
  final Value<int?> restMinutes;
  final Value<int> difficulty;
  final Value<String> ingredients;
  final Value<String> steps;
  final Value<String?> tips;
  final Value<String?> story;
  final Value<String?> source;
  final Value<String> tags;
  final Value<String> allergens;
  final Value<String> freeOf;
  final Value<String> collectionIds;
  final Value<bool> favorite;
  final Value<String?> createdBy;
  final Value<int> createdAt;
  final Value<int?> lastCookedAt;
  final Value<int> rowid;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.title = const Value.absent(),
    this.servings = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.restMinutes = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.ingredients = const Value.absent(),
    this.steps = const Value.absent(),
    this.tips = const Value.absent(),
    this.story = const Value.absent(),
    this.source = const Value.absent(),
    this.tags = const Value.absent(),
    this.allergens = const Value.absent(),
    this.freeOf = const Value.absent(),
    this.collectionIds = const Value.absent(),
    this.favorite = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastCookedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipesCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String title,
    this.servings = const Value.absent(),
    this.prepMinutes = const Value.absent(),
    this.cookMinutes = const Value.absent(),
    this.restMinutes = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.ingredients = const Value.absent(),
    this.steps = const Value.absent(),
    this.tips = const Value.absent(),
    this.story = const Value.absent(),
    this.source = const Value.absent(),
    this.tags = const Value.absent(),
    this.allergens = const Value.absent(),
    this.freeOf = const Value.absent(),
    this.collectionIds = const Value.absent(),
    this.favorite = const Value.absent(),
    this.createdBy = const Value.absent(),
    required int createdAt,
    this.lastCookedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       title = Value(title),
       createdAt = Value(createdAt);
  static Insertable<Recipe> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? title,
    Expression<int>? servings,
    Expression<int>? prepMinutes,
    Expression<int>? cookMinutes,
    Expression<int>? restMinutes,
    Expression<int>? difficulty,
    Expression<String>? ingredients,
    Expression<String>? steps,
    Expression<String>? tips,
    Expression<String>? story,
    Expression<String>? source,
    Expression<String>? tags,
    Expression<String>? allergens,
    Expression<String>? freeOf,
    Expression<String>? collectionIds,
    Expression<bool>? favorite,
    Expression<String>? createdBy,
    Expression<int>? createdAt,
    Expression<int>? lastCookedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (title != null) 'title': title,
      if (servings != null) 'servings': servings,
      if (prepMinutes != null) 'prep_minutes': prepMinutes,
      if (cookMinutes != null) 'cook_minutes': cookMinutes,
      if (restMinutes != null) 'rest_minutes': restMinutes,
      if (difficulty != null) 'difficulty': difficulty,
      if (ingredients != null) 'ingredients': ingredients,
      if (steps != null) 'steps': steps,
      if (tips != null) 'tips': tips,
      if (story != null) 'story': story,
      if (source != null) 'source': source,
      if (tags != null) 'tags': tags,
      if (allergens != null) 'allergens': allergens,
      if (freeOf != null) 'free_of': freeOf,
      if (collectionIds != null) 'collection_ids': collectionIds,
      if (favorite != null) 'favorite': favorite,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (lastCookedAt != null) 'last_cooked_at': lastCookedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? title,
    Value<int>? servings,
    Value<int?>? prepMinutes,
    Value<int?>? cookMinutes,
    Value<int?>? restMinutes,
    Value<int>? difficulty,
    Value<String>? ingredients,
    Value<String>? steps,
    Value<String?>? tips,
    Value<String?>? story,
    Value<String?>? source,
    Value<String>? tags,
    Value<String>? allergens,
    Value<String>? freeOf,
    Value<String>? collectionIds,
    Value<bool>? favorite,
    Value<String?>? createdBy,
    Value<int>? createdAt,
    Value<int?>? lastCookedAt,
    Value<int>? rowid,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      title: title ?? this.title,
      servings: servings ?? this.servings,
      prepMinutes: prepMinutes ?? this.prepMinutes,
      cookMinutes: cookMinutes ?? this.cookMinutes,
      restMinutes: restMinutes ?? this.restMinutes,
      difficulty: difficulty ?? this.difficulty,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      tips: tips ?? this.tips,
      story: story ?? this.story,
      source: source ?? this.source,
      tags: tags ?? this.tags,
      allergens: allergens ?? this.allergens,
      freeOf: freeOf ?? this.freeOf,
      collectionIds: collectionIds ?? this.collectionIds,
      favorite: favorite ?? this.favorite,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      lastCookedAt: lastCookedAt ?? this.lastCookedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (prepMinutes.present) {
      map['prep_minutes'] = Variable<int>(prepMinutes.value);
    }
    if (cookMinutes.present) {
      map['cook_minutes'] = Variable<int>(cookMinutes.value);
    }
    if (restMinutes.present) {
      map['rest_minutes'] = Variable<int>(restMinutes.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (ingredients.present) {
      map['ingredients'] = Variable<String>(ingredients.value);
    }
    if (steps.present) {
      map['steps'] = Variable<String>(steps.value);
    }
    if (tips.present) {
      map['tips'] = Variable<String>(tips.value);
    }
    if (story.present) {
      map['story'] = Variable<String>(story.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (tags.present) {
      map['tags'] = Variable<String>(tags.value);
    }
    if (allergens.present) {
      map['allergens'] = Variable<String>(allergens.value);
    }
    if (freeOf.present) {
      map['free_of'] = Variable<String>(freeOf.value);
    }
    if (collectionIds.present) {
      map['collection_ids'] = Variable<String>(collectionIds.value);
    }
    if (favorite.present) {
      map['favorite'] = Variable<bool>(favorite.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (lastCookedAt.present) {
      map['last_cooked_at'] = Variable<int>(lastCookedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('title: $title, ')
          ..write('servings: $servings, ')
          ..write('prepMinutes: $prepMinutes, ')
          ..write('cookMinutes: $cookMinutes, ')
          ..write('restMinutes: $restMinutes, ')
          ..write('difficulty: $difficulty, ')
          ..write('ingredients: $ingredients, ')
          ..write('steps: $steps, ')
          ..write('tips: $tips, ')
          ..write('story: $story, ')
          ..write('source: $source, ')
          ..write('tags: $tags, ')
          ..write('allergens: $allergens, ')
          ..write('freeOf: $freeOf, ')
          ..write('collectionIds: $collectionIds, ')
          ..write('favorite: $favorite, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastCookedAt: $lastCookedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RecipeCollectionsTable extends RecipeCollections
    with TableInfo<$RecipeCollectionsTable, RecipeCollection> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeCollectionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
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
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<int> color = GeneratedColumn<int>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    color,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_collections';
  @override
  VerificationContext validateIntegrity(
    Insertable<RecipeCollection> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeCollection map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeCollection(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}color'],
      )!,
    );
  }

  @override
  $RecipeCollectionsTable createAlias(String alias) {
    return $RecipeCollectionsTable(attachedDatabase, alias);
  }
}

class RecipeCollection extends DataClass
    implements Insertable<RecipeCollection> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String name;
  final int color;
  const RecipeCollection({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.name,
    required this.color,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['name'] = Variable<String>(name);
    map['color'] = Variable<int>(color);
    return map;
  }

  RecipeCollectionsCompanion toCompanion(bool nullToAbsent) {
    return RecipeCollectionsCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      name: Value(name),
      color: Value(color),
    );
  }

  factory RecipeCollection.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeCollection(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      name: serializer.fromJson<String>(json['name']),
      color: serializer.fromJson<int>(json['color']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'name': serializer.toJson<String>(name),
      'color': serializer.toJson<int>(color),
    };
  }

  RecipeCollection copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? name,
    int? color,
  }) => RecipeCollection(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    name: name ?? this.name,
    color: color ?? this.color,
  );
  RecipeCollection copyWithCompanion(RecipeCollectionsCompanion data) {
    return RecipeCollection(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      name: data.name.present ? data.name.value : this.name,
      color: data.color.present ? data.color.value : this.color,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeCollection(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('color: $color')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    name,
    color,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeCollection &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.name == this.name &&
          other.color == this.color);
}

class RecipeCollectionsCompanion extends UpdateCompanion<RecipeCollection> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> name;
  final Value<int> color;
  final Value<int> rowid;
  const RecipeCollectionsCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.name = const Value.absent(),
    this.color = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RecipeCollectionsCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String name,
    this.color = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       name = Value(name);
  static Insertable<RecipeCollection> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? name,
    Expression<int>? color,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RecipeCollectionsCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? name,
    Value<int>? color,
    Value<int>? rowid,
  }) {
    return RecipeCollectionsCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      name: name ?? this.name,
      color: color ?? this.color,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (color.present) {
      map['color'] = Variable<int>(color.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeCollectionsCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('name: $name, ')
          ..write('color: $color, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealPlanEntriesTable extends MealPlanEntries
    with TableInfo<$MealPlanEntriesTable, MealPlanEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealPlanEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqMeta = const VerificationMeta('seq');
  @override
  late final GeneratedColumn<int> seq = GeneratedColumn<int>(
    'seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedMeta = const VerificationMeta(
    'deleted',
  );
  @override
  late final GeneratedColumn<bool> deleted = GeneratedColumn<bool>(
    'deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hubPushedMeta = const VerificationMeta(
    'hubPushed',
  );
  @override
  late final GeneratedColumn<int> hubPushed = GeneratedColumn<int>(
    'hub_pushed',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubRevMeta = const VerificationMeta('hubRev');
  @override
  late final GeneratedColumn<int> hubRev = GeneratedColumn<int>(
    'hub_rev',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hubNodeMeta = const VerificationMeta(
    'hubNode',
  );
  @override
  late final GeneratedColumn<String> hubNode = GeneratedColumn<String>(
    'hub_node',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<String> day = GeneratedColumn<String>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta(
    'recipeId',
  );
  @override
  late final GeneratedColumn<String> recipeId = GeneratedColumn<String>(
    'recipe_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _servingsMeta = const VerificationMeta(
    'servings',
  );
  @override
  late final GeneratedColumn<int> servings = GeneratedColumn<int>(
    'servings',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cookIdMeta = const VerificationMeta('cookId');
  @override
  late final GeneratedColumn<String> cookId = GeneratedColumn<String>(
    'cook_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _eaterIdsMeta = const VerificationMeta(
    'eaterIds',
  );
  @override
  late final GeneratedColumn<String> eaterIds = GeneratedColumn<String>(
    'eater_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _slotMeta = const VerificationMeta('slot');
  @override
  late final GeneratedColumn<int> slot = GeneratedColumn<int>(
    'slot',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  @override
  late final GeneratedColumn<int> origin = GeneratedColumn<int>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    day,
    recipeId,
    title,
    servings,
    cookId,
    eaterIds,
    slot,
    origin,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_plan_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealPlanEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('seq')) {
      context.handle(
        _seqMeta,
        seq.isAcceptableOrUnknown(data['seq']!, _seqMeta),
      );
    } else if (isInserting) {
      context.missing(_seqMeta);
    }
    if (data.containsKey('deleted')) {
      context.handle(
        _deletedMeta,
        deleted.isAcceptableOrUnknown(data['deleted']!, _deletedMeta),
      );
    }
    if (data.containsKey('hub_pushed')) {
      context.handle(
        _hubPushedMeta,
        hubPushed.isAcceptableOrUnknown(data['hub_pushed']!, _hubPushedMeta),
      );
    }
    if (data.containsKey('hub_rev')) {
      context.handle(
        _hubRevMeta,
        hubRev.isAcceptableOrUnknown(data['hub_rev']!, _hubRevMeta),
      );
    }
    if (data.containsKey('hub_node')) {
      context.handle(
        _hubNodeMeta,
        hubNode.isAcceptableOrUnknown(data['hub_node']!, _hubNodeMeta),
      );
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(
        _recipeIdMeta,
        recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('servings')) {
      context.handle(
        _servingsMeta,
        servings.isAcceptableOrUnknown(data['servings']!, _servingsMeta),
      );
    }
    if (data.containsKey('cook_id')) {
      context.handle(
        _cookIdMeta,
        cookId.isAcceptableOrUnknown(data['cook_id']!, _cookIdMeta),
      );
    }
    if (data.containsKey('eater_ids')) {
      context.handle(
        _eaterIdsMeta,
        eaterIds.isAcceptableOrUnknown(data['eater_ids']!, _eaterIdsMeta),
      );
    }
    if (data.containsKey('slot')) {
      context.handle(
        _slotMeta,
        slot.isAcceptableOrUnknown(data['slot']!, _slotMeta),
      );
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MealPlanEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealPlanEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
      seq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq'],
      )!,
      deleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted'],
      )!,
      hubPushed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_pushed'],
      )!,
      hubRev: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hub_rev'],
      )!,
      hubNode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hub_node'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}day'],
      )!,
      recipeId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipe_id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      servings: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}servings'],
      ),
      cookId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cook_id'],
      ),
      eaterIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}eater_ids'],
      )!,
      slot: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}origin'],
      )!,
    );
  }

  @override
  $MealPlanEntriesTable createAlias(String alias) {
    return $MealPlanEntriesTable(attachedDatabase, alias);
  }
}

class MealPlanEntry extends DataClass implements Insertable<MealPlanEntry> {
  final String id;
  final int updatedAt;
  final int seq;
  final bool deleted;
  final int hubPushed;
  final int hubRev;
  final String hubNode;
  final String day;
  final String? recipeId;
  final String title;
  final int? servings;
  final String? cookId;

  /// Wer mitisst (Profil-IDs, kommagetrennt); leer = alle, die mitessen.
  final String eaterIds;

  /// `MealSlot`-Index (Abendessen, Mittag, Frühstück, Snack).
  final int slot;

  /// Herkunft: 0 von Hand, 1 Familien-Planer, 2 KI-Vorschlag.
  final int origin;
  const MealPlanEntry({
    required this.id,
    required this.updatedAt,
    required this.seq,
    required this.deleted,
    required this.hubPushed,
    required this.hubRev,
    required this.hubNode,
    required this.day,
    this.recipeId,
    required this.title,
    this.servings,
    this.cookId,
    required this.eaterIds,
    required this.slot,
    required this.origin,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['updated_at'] = Variable<int>(updatedAt);
    map['seq'] = Variable<int>(seq);
    map['deleted'] = Variable<bool>(deleted);
    map['hub_pushed'] = Variable<int>(hubPushed);
    map['hub_rev'] = Variable<int>(hubRev);
    map['hub_node'] = Variable<String>(hubNode);
    map['day'] = Variable<String>(day);
    if (!nullToAbsent || recipeId != null) {
      map['recipe_id'] = Variable<String>(recipeId);
    }
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || servings != null) {
      map['servings'] = Variable<int>(servings);
    }
    if (!nullToAbsent || cookId != null) {
      map['cook_id'] = Variable<String>(cookId);
    }
    map['eater_ids'] = Variable<String>(eaterIds);
    map['slot'] = Variable<int>(slot);
    map['origin'] = Variable<int>(origin);
    return map;
  }

  MealPlanEntriesCompanion toCompanion(bool nullToAbsent) {
    return MealPlanEntriesCompanion(
      id: Value(id),
      updatedAt: Value(updatedAt),
      seq: Value(seq),
      deleted: Value(deleted),
      hubPushed: Value(hubPushed),
      hubRev: Value(hubRev),
      hubNode: Value(hubNode),
      day: Value(day),
      recipeId: recipeId == null && nullToAbsent
          ? const Value.absent()
          : Value(recipeId),
      title: Value(title),
      servings: servings == null && nullToAbsent
          ? const Value.absent()
          : Value(servings),
      cookId: cookId == null && nullToAbsent
          ? const Value.absent()
          : Value(cookId),
      eaterIds: Value(eaterIds),
      slot: Value(slot),
      origin: Value(origin),
    );
  }

  factory MealPlanEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealPlanEntry(
      id: serializer.fromJson<String>(json['id']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
      seq: serializer.fromJson<int>(json['seq']),
      deleted: serializer.fromJson<bool>(json['deleted']),
      hubPushed: serializer.fromJson<int>(json['hubPushed']),
      hubRev: serializer.fromJson<int>(json['hubRev']),
      hubNode: serializer.fromJson<String>(json['hubNode']),
      day: serializer.fromJson<String>(json['day']),
      recipeId: serializer.fromJson<String?>(json['recipeId']),
      title: serializer.fromJson<String>(json['title']),
      servings: serializer.fromJson<int?>(json['servings']),
      cookId: serializer.fromJson<String?>(json['cookId']),
      eaterIds: serializer.fromJson<String>(json['eaterIds']),
      slot: serializer.fromJson<int>(json['slot']),
      origin: serializer.fromJson<int>(json['origin']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'updatedAt': serializer.toJson<int>(updatedAt),
      'seq': serializer.toJson<int>(seq),
      'deleted': serializer.toJson<bool>(deleted),
      'hubPushed': serializer.toJson<int>(hubPushed),
      'hubRev': serializer.toJson<int>(hubRev),
      'hubNode': serializer.toJson<String>(hubNode),
      'day': serializer.toJson<String>(day),
      'recipeId': serializer.toJson<String?>(recipeId),
      'title': serializer.toJson<String>(title),
      'servings': serializer.toJson<int?>(servings),
      'cookId': serializer.toJson<String?>(cookId),
      'eaterIds': serializer.toJson<String>(eaterIds),
      'slot': serializer.toJson<int>(slot),
      'origin': serializer.toJson<int>(origin),
    };
  }

  MealPlanEntry copyWith({
    String? id,
    int? updatedAt,
    int? seq,
    bool? deleted,
    int? hubPushed,
    int? hubRev,
    String? hubNode,
    String? day,
    Value<String?> recipeId = const Value.absent(),
    String? title,
    Value<int?> servings = const Value.absent(),
    Value<String?> cookId = const Value.absent(),
    String? eaterIds,
    int? slot,
    int? origin,
  }) => MealPlanEntry(
    id: id ?? this.id,
    updatedAt: updatedAt ?? this.updatedAt,
    seq: seq ?? this.seq,
    deleted: deleted ?? this.deleted,
    hubPushed: hubPushed ?? this.hubPushed,
    hubRev: hubRev ?? this.hubRev,
    hubNode: hubNode ?? this.hubNode,
    day: day ?? this.day,
    recipeId: recipeId.present ? recipeId.value : this.recipeId,
    title: title ?? this.title,
    servings: servings.present ? servings.value : this.servings,
    cookId: cookId.present ? cookId.value : this.cookId,
    eaterIds: eaterIds ?? this.eaterIds,
    slot: slot ?? this.slot,
    origin: origin ?? this.origin,
  );
  MealPlanEntry copyWithCompanion(MealPlanEntriesCompanion data) {
    return MealPlanEntry(
      id: data.id.present ? data.id.value : this.id,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      seq: data.seq.present ? data.seq.value : this.seq,
      deleted: data.deleted.present ? data.deleted.value : this.deleted,
      hubPushed: data.hubPushed.present ? data.hubPushed.value : this.hubPushed,
      hubRev: data.hubRev.present ? data.hubRev.value : this.hubRev,
      hubNode: data.hubNode.present ? data.hubNode.value : this.hubNode,
      day: data.day.present ? data.day.value : this.day,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      title: data.title.present ? data.title.value : this.title,
      servings: data.servings.present ? data.servings.value : this.servings,
      cookId: data.cookId.present ? data.cookId.value : this.cookId,
      eaterIds: data.eaterIds.present ? data.eaterIds.value : this.eaterIds,
      slot: data.slot.present ? data.slot.value : this.slot,
      origin: data.origin.present ? data.origin.value : this.origin,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntry(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('day: $day, ')
          ..write('recipeId: $recipeId, ')
          ..write('title: $title, ')
          ..write('servings: $servings, ')
          ..write('cookId: $cookId, ')
          ..write('eaterIds: $eaterIds, ')
          ..write('slot: $slot, ')
          ..write('origin: $origin')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    updatedAt,
    seq,
    deleted,
    hubPushed,
    hubRev,
    hubNode,
    day,
    recipeId,
    title,
    servings,
    cookId,
    eaterIds,
    slot,
    origin,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealPlanEntry &&
          other.id == this.id &&
          other.updatedAt == this.updatedAt &&
          other.seq == this.seq &&
          other.deleted == this.deleted &&
          other.hubPushed == this.hubPushed &&
          other.hubRev == this.hubRev &&
          other.hubNode == this.hubNode &&
          other.day == this.day &&
          other.recipeId == this.recipeId &&
          other.title == this.title &&
          other.servings == this.servings &&
          other.cookId == this.cookId &&
          other.eaterIds == this.eaterIds &&
          other.slot == this.slot &&
          other.origin == this.origin);
}

class MealPlanEntriesCompanion extends UpdateCompanion<MealPlanEntry> {
  final Value<String> id;
  final Value<int> updatedAt;
  final Value<int> seq;
  final Value<bool> deleted;
  final Value<int> hubPushed;
  final Value<int> hubRev;
  final Value<String> hubNode;
  final Value<String> day;
  final Value<String?> recipeId;
  final Value<String> title;
  final Value<int?> servings;
  final Value<String?> cookId;
  final Value<String> eaterIds;
  final Value<int> slot;
  final Value<int> origin;
  final Value<int> rowid;
  const MealPlanEntriesCompanion({
    this.id = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.seq = const Value.absent(),
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    this.day = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.title = const Value.absent(),
    this.servings = const Value.absent(),
    this.cookId = const Value.absent(),
    this.eaterIds = const Value.absent(),
    this.slot = const Value.absent(),
    this.origin = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealPlanEntriesCompanion.insert({
    required String id,
    required int updatedAt,
    required int seq,
    this.deleted = const Value.absent(),
    this.hubPushed = const Value.absent(),
    this.hubRev = const Value.absent(),
    this.hubNode = const Value.absent(),
    required String day,
    this.recipeId = const Value.absent(),
    required String title,
    this.servings = const Value.absent(),
    this.cookId = const Value.absent(),
    this.eaterIds = const Value.absent(),
    this.slot = const Value.absent(),
    this.origin = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       updatedAt = Value(updatedAt),
       seq = Value(seq),
       day = Value(day),
       title = Value(title);
  static Insertable<MealPlanEntry> custom({
    Expression<String>? id,
    Expression<int>? updatedAt,
    Expression<int>? seq,
    Expression<bool>? deleted,
    Expression<int>? hubPushed,
    Expression<int>? hubRev,
    Expression<String>? hubNode,
    Expression<String>? day,
    Expression<String>? recipeId,
    Expression<String>? title,
    Expression<int>? servings,
    Expression<String>? cookId,
    Expression<String>? eaterIds,
    Expression<int>? slot,
    Expression<int>? origin,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (seq != null) 'seq': seq,
      if (deleted != null) 'deleted': deleted,
      if (hubPushed != null) 'hub_pushed': hubPushed,
      if (hubRev != null) 'hub_rev': hubRev,
      if (hubNode != null) 'hub_node': hubNode,
      if (day != null) 'day': day,
      if (recipeId != null) 'recipe_id': recipeId,
      if (title != null) 'title': title,
      if (servings != null) 'servings': servings,
      if (cookId != null) 'cook_id': cookId,
      if (eaterIds != null) 'eater_ids': eaterIds,
      if (slot != null) 'slot': slot,
      if (origin != null) 'origin': origin,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealPlanEntriesCompanion copyWith({
    Value<String>? id,
    Value<int>? updatedAt,
    Value<int>? seq,
    Value<bool>? deleted,
    Value<int>? hubPushed,
    Value<int>? hubRev,
    Value<String>? hubNode,
    Value<String>? day,
    Value<String?>? recipeId,
    Value<String>? title,
    Value<int?>? servings,
    Value<String?>? cookId,
    Value<String>? eaterIds,
    Value<int>? slot,
    Value<int>? origin,
    Value<int>? rowid,
  }) {
    return MealPlanEntriesCompanion(
      id: id ?? this.id,
      updatedAt: updatedAt ?? this.updatedAt,
      seq: seq ?? this.seq,
      deleted: deleted ?? this.deleted,
      hubPushed: hubPushed ?? this.hubPushed,
      hubRev: hubRev ?? this.hubRev,
      hubNode: hubNode ?? this.hubNode,
      day: day ?? this.day,
      recipeId: recipeId ?? this.recipeId,
      title: title ?? this.title,
      servings: servings ?? this.servings,
      cookId: cookId ?? this.cookId,
      eaterIds: eaterIds ?? this.eaterIds,
      slot: slot ?? this.slot,
      origin: origin ?? this.origin,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (seq.present) {
      map['seq'] = Variable<int>(seq.value);
    }
    if (deleted.present) {
      map['deleted'] = Variable<bool>(deleted.value);
    }
    if (hubPushed.present) {
      map['hub_pushed'] = Variable<int>(hubPushed.value);
    }
    if (hubRev.present) {
      map['hub_rev'] = Variable<int>(hubRev.value);
    }
    if (hubNode.present) {
      map['hub_node'] = Variable<String>(hubNode.value);
    }
    if (day.present) {
      map['day'] = Variable<String>(day.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<String>(recipeId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (servings.present) {
      map['servings'] = Variable<int>(servings.value);
    }
    if (cookId.present) {
      map['cook_id'] = Variable<String>(cookId.value);
    }
    if (eaterIds.present) {
      map['eater_ids'] = Variable<String>(eaterIds.value);
    }
    if (slot.present) {
      map['slot'] = Variable<int>(slot.value);
    }
    if (origin.present) {
      map['origin'] = Variable<int>(origin.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealPlanEntriesCompanion(')
          ..write('id: $id, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('seq: $seq, ')
          ..write('deleted: $deleted, ')
          ..write('hubPushed: $hubPushed, ')
          ..write('hubRev: $hubRev, ')
          ..write('hubNode: $hubNode, ')
          ..write('day: $day, ')
          ..write('recipeId: $recipeId, ')
          ..write('title: $title, ')
          ..write('servings: $servings, ')
          ..write('cookId: $cookId, ')
          ..write('eaterIds: $eaterIds, ')
          ..write('slot: $slot, ')
          ..write('origin: $origin, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocalSettingsTable extends LocalSettings
    with TableInfo<$LocalSettingsTable, LocalSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  LocalSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalSetting(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $LocalSettingsTable createAlias(String alias) {
    return $LocalSettingsTable(attachedDatabase, alias);
  }
}

class LocalSetting extends DataClass implements Insertable<LocalSetting> {
  final String key;
  final String value;
  const LocalSetting({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  LocalSettingsCompanion toCompanion(bool nullToAbsent) {
    return LocalSettingsCompanion(key: Value(key), value: Value(value));
  }

  factory LocalSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalSetting(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  LocalSetting copyWith({String? key, String? value}) =>
      LocalSetting(key: key ?? this.key, value: value ?? this.value);
  LocalSetting copyWithCompanion(LocalSettingsCompanion data) {
    return LocalSetting(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalSetting(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalSetting &&
          other.key == this.key &&
          other.value == this.value);
}

class LocalSettingsCompanion extends UpdateCompanion<LocalSetting> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const LocalSettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalSettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<LocalSetting> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalSettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return LocalSettingsCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalSettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HubSpacesTable extends HubSpaces
    with TableInfo<$HubSpacesTable, HubSpace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HubSpacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _spaceIdMeta = const VerificationMeta(
    'spaceId',
  );
  @override
  late final GeneratedColumn<String> spaceId = GeneratedColumn<String>(
    'space_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _appMeta = const VerificationMeta('app');
  @override
  late final GeneratedColumn<String> app = GeneratedColumn<String>(
    'app',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _familyIdMeta = const VerificationMeta(
    'familyId',
  );
  @override
  late final GeneratedColumn<String> familyId = GeneratedColumn<String>(
    'family_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cursorMeta = const VerificationMeta('cursor');
  @override
  late final GeneratedColumn<int> cursor = GeneratedColumn<int>(
    'cursor',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [spaceId, app, kind, familyId, cursor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hub_spaces';
  @override
  VerificationContext validateIntegrity(
    Insertable<HubSpace> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('space_id')) {
      context.handle(
        _spaceIdMeta,
        spaceId.isAcceptableOrUnknown(data['space_id']!, _spaceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_spaceIdMeta);
    }
    if (data.containsKey('app')) {
      context.handle(
        _appMeta,
        app.isAcceptableOrUnknown(data['app']!, _appMeta),
      );
    } else if (isInserting) {
      context.missing(_appMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('family_id')) {
      context.handle(
        _familyIdMeta,
        familyId.isAcceptableOrUnknown(data['family_id']!, _familyIdMeta),
      );
    }
    if (data.containsKey('cursor')) {
      context.handle(
        _cursorMeta,
        cursor.isAcceptableOrUnknown(data['cursor']!, _cursorMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {spaceId};
  @override
  HubSpace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HubSpace(
      spaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}space_id'],
      )!,
      app: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}app'],
      )!,
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
      familyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family_id'],
      ),
      cursor: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cursor'],
      )!,
    );
  }

  @override
  $HubSpacesTable createAlias(String alias) {
    return $HubSpacesTable(attachedDatabase, alias);
  }
}

class HubSpace extends DataClass implements Insertable<HubSpace> {
  final String spaceId;

  /// `mealprep` oder `hub` (Profile).
  final String app;

  /// `personal` oder `family`.
  final String kind;
  final String? familyId;
  final int cursor;
  const HubSpace({
    required this.spaceId,
    required this.app,
    required this.kind,
    this.familyId,
    required this.cursor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['space_id'] = Variable<String>(spaceId);
    map['app'] = Variable<String>(app);
    map['kind'] = Variable<String>(kind);
    if (!nullToAbsent || familyId != null) {
      map['family_id'] = Variable<String>(familyId);
    }
    map['cursor'] = Variable<int>(cursor);
    return map;
  }

  HubSpacesCompanion toCompanion(bool nullToAbsent) {
    return HubSpacesCompanion(
      spaceId: Value(spaceId),
      app: Value(app),
      kind: Value(kind),
      familyId: familyId == null && nullToAbsent
          ? const Value.absent()
          : Value(familyId),
      cursor: Value(cursor),
    );
  }

  factory HubSpace.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HubSpace(
      spaceId: serializer.fromJson<String>(json['spaceId']),
      app: serializer.fromJson<String>(json['app']),
      kind: serializer.fromJson<String>(json['kind']),
      familyId: serializer.fromJson<String?>(json['familyId']),
      cursor: serializer.fromJson<int>(json['cursor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'spaceId': serializer.toJson<String>(spaceId),
      'app': serializer.toJson<String>(app),
      'kind': serializer.toJson<String>(kind),
      'familyId': serializer.toJson<String?>(familyId),
      'cursor': serializer.toJson<int>(cursor),
    };
  }

  HubSpace copyWith({
    String? spaceId,
    String? app,
    String? kind,
    Value<String?> familyId = const Value.absent(),
    int? cursor,
  }) => HubSpace(
    spaceId: spaceId ?? this.spaceId,
    app: app ?? this.app,
    kind: kind ?? this.kind,
    familyId: familyId.present ? familyId.value : this.familyId,
    cursor: cursor ?? this.cursor,
  );
  HubSpace copyWithCompanion(HubSpacesCompanion data) {
    return HubSpace(
      spaceId: data.spaceId.present ? data.spaceId.value : this.spaceId,
      app: data.app.present ? data.app.value : this.app,
      kind: data.kind.present ? data.kind.value : this.kind,
      familyId: data.familyId.present ? data.familyId.value : this.familyId,
      cursor: data.cursor.present ? data.cursor.value : this.cursor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HubSpace(')
          ..write('spaceId: $spaceId, ')
          ..write('app: $app, ')
          ..write('kind: $kind, ')
          ..write('familyId: $familyId, ')
          ..write('cursor: $cursor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(spaceId, app, kind, familyId, cursor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HubSpace &&
          other.spaceId == this.spaceId &&
          other.app == this.app &&
          other.kind == this.kind &&
          other.familyId == this.familyId &&
          other.cursor == this.cursor);
}

class HubSpacesCompanion extends UpdateCompanion<HubSpace> {
  final Value<String> spaceId;
  final Value<String> app;
  final Value<String> kind;
  final Value<String?> familyId;
  final Value<int> cursor;
  final Value<int> rowid;
  const HubSpacesCompanion({
    this.spaceId = const Value.absent(),
    this.app = const Value.absent(),
    this.kind = const Value.absent(),
    this.familyId = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HubSpacesCompanion.insert({
    required String spaceId,
    required String app,
    required String kind,
    this.familyId = const Value.absent(),
    this.cursor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : spaceId = Value(spaceId),
       app = Value(app),
       kind = Value(kind);
  static Insertable<HubSpace> custom({
    Expression<String>? spaceId,
    Expression<String>? app,
    Expression<String>? kind,
    Expression<String>? familyId,
    Expression<int>? cursor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (spaceId != null) 'space_id': spaceId,
      if (app != null) 'app': app,
      if (kind != null) 'kind': kind,
      if (familyId != null) 'family_id': familyId,
      if (cursor != null) 'cursor': cursor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HubSpacesCompanion copyWith({
    Value<String>? spaceId,
    Value<String>? app,
    Value<String>? kind,
    Value<String?>? familyId,
    Value<int>? cursor,
    Value<int>? rowid,
  }) {
    return HubSpacesCompanion(
      spaceId: spaceId ?? this.spaceId,
      app: app ?? this.app,
      kind: kind ?? this.kind,
      familyId: familyId ?? this.familyId,
      cursor: cursor ?? this.cursor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (spaceId.present) {
      map['space_id'] = Variable<String>(spaceId.value);
    }
    if (app.present) {
      map['app'] = Variable<String>(app.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (familyId.present) {
      map['family_id'] = Variable<String>(familyId.value);
    }
    if (cursor.present) {
      map['cursor'] = Variable<int>(cursor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HubSpacesCompanion(')
          ..write('spaceId: $spaceId, ')
          ..write('app: $app, ')
          ..write('kind: $kind, ')
          ..write('familyId: $familyId, ')
          ..write('cursor: $cursor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $DietsTable diets = $DietsTable(this);
  late final $StoresTable stores = $StoresTable(this);
  late final $DepartmentsTable departments = $DepartmentsTable(this);
  late final $StoreDepartmentOrdersTable storeDepartmentOrders =
      $StoreDepartmentOrdersTable(this);
  late final $ShoppingItemsTable shoppingItems = $ShoppingItemsTable(this);
  late final $ProductMemoriesTable productMemories = $ProductMemoriesTable(
    this,
  );
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $RecipeCollectionsTable recipeCollections =
      $RecipeCollectionsTable(this);
  late final $MealPlanEntriesTable mealPlanEntries = $MealPlanEntriesTable(
    this,
  );
  late final $LocalSettingsTable localSettings = $LocalSettingsTable(this);
  late final $HubSpacesTable hubSpaces = $HubSpacesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    diets,
    stores,
    departments,
    storeDepartmentOrders,
    shoppingItems,
    productMemories,
    recipes,
    recipeCollections,
    mealPlanEntries,
    localSettings,
    hubSpaces,
  ];
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  required String name,
  Value<String?> short,
  required int color,
  Value<String> kind,
  Value<int?> birthYear,
  Value<String?> userId,
  Value<String> managedBy,
  Value<bool> eatsWithFamily,
  Value<int> sortOrder,
  Value<String> extra,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  Value<String> name,
  Value<String?> short,
  Value<int> color,
  Value<String> kind,
  Value<int?> birthYear,
  Value<String?> userId,
  Value<String> managedBy,
  Value<bool> eatsWithFamily,
  Value<int> sortOrder,
  Value<String> extra,
  Value<int> rowid,
});

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get managedBy => $composableBuilder(
    column: $table.managedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get eatsWithFamily => $composableBuilder(
    column: $table.eatsWithFamily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get short => $composableBuilder(
    column: $table.short,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get birthYear => $composableBuilder(
    column: $table.birthYear,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get managedBy => $composableBuilder(
    column: $table.managedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get eatsWithFamily => $composableBuilder(
    column: $table.eatsWithFamily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get short =>
      $composableBuilder(column: $table.short, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<int> get birthYear =>
      $composableBuilder(column: $table.birthYear, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get managedBy =>
      $composableBuilder(column: $table.managedBy, builder: (column) => column);

  GeneratedColumn<bool> get eatsWithFamily => $composableBuilder(
    column: $table.eatsWithFamily,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<String> get extra =>
      $composableBuilder(column: $table.extra, builder: (column) => column);
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
          Profile,
          PrefetchHooks Function()
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> short = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> managedBy = const Value.absent(),
                Value<bool> eatsWithFamily = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                short: short,
                color: color,
                kind: kind,
                birthYear: birthYear,
                userId: userId,
                managedBy: managedBy,
                eatsWithFamily: eatsWithFamily,
                sortOrder: sortOrder,
                extra: extra,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                Value<String?> short = const Value.absent(),
                required int color,
                Value<String> kind = const Value.absent(),
                Value<int?> birthYear = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String> managedBy = const Value.absent(),
                Value<bool> eatsWithFamily = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                short: short,
                color: color,
                kind: kind,
                birthYear: birthYear,
                userId: userId,
                managedBy: managedBy,
                eatsWithFamily: eatsWithFamily,
                sortOrder: sortOrder,
                extra: extra,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  BaseReferences<_$AppDatabase, $ProfilesTable, Profile>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, BaseReferences<_$AppDatabase, $ProfilesTable, Profile>),
      Profile,
      PrefetchHooks Function()
    >;
typedef $$DietsTableCreateCompanionBuilder = DietsCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  Value<String> intolerances,
  Value<String> allergies,
  Value<String> diet,
  Value<String> dislikes,
  Value<String> notes,
  Value<String> extra,
  Value<int> rowid,
});
typedef $$DietsTableUpdateCompanionBuilder = DietsCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  Value<String> intolerances,
  Value<String> allergies,
  Value<String> diet,
  Value<String> dislikes,
  Value<String> notes,
  Value<String> extra,
  Value<int> rowid,
});

class $$DietsTableFilterComposer extends Composer<_$AppDatabase, $DietsTable> {
  $$DietsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get intolerances => $composableBuilder(
    column: $table.intolerances,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diet => $composableBuilder(
    column: $table.diet,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dislikes => $composableBuilder(
    column: $table.dislikes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DietsTableOrderingComposer
    extends Composer<_$AppDatabase, $DietsTable> {
  $$DietsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get intolerances => $composableBuilder(
    column: $table.intolerances,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergies => $composableBuilder(
    column: $table.allergies,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diet => $composableBuilder(
    column: $table.diet,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dislikes => $composableBuilder(
    column: $table.dislikes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get extra => $composableBuilder(
    column: $table.extra,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DietsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DietsTable> {
  $$DietsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get intolerances => $composableBuilder(
    column: $table.intolerances,
    builder: (column) => column,
  );

  GeneratedColumn<String> get allergies =>
      $composableBuilder(column: $table.allergies, builder: (column) => column);

  GeneratedColumn<String> get diet =>
      $composableBuilder(column: $table.diet, builder: (column) => column);

  GeneratedColumn<String> get dislikes =>
      $composableBuilder(column: $table.dislikes, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get extra =>
      $composableBuilder(column: $table.extra, builder: (column) => column);
}

class $$DietsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DietsTable,
          Diet,
          $$DietsTableFilterComposer,
          $$DietsTableOrderingComposer,
          $$DietsTableAnnotationComposer,
          $$DietsTableCreateCompanionBuilder,
          $$DietsTableUpdateCompanionBuilder,
          (Diet, BaseReferences<_$AppDatabase, $DietsTable, Diet>),
          Diet,
          PrefetchHooks Function()
        > {
  $$DietsTableTableManager(_$AppDatabase db, $DietsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DietsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DietsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DietsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> intolerances = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> diet = const Value.absent(),
                Value<String> dislikes = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DietsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                intolerances: intolerances,
                allergies: allergies,
                diet: diet,
                dislikes: dislikes,
                notes: notes,
                extra: extra,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> intolerances = const Value.absent(),
                Value<String> allergies = const Value.absent(),
                Value<String> diet = const Value.absent(),
                Value<String> dislikes = const Value.absent(),
                Value<String> notes = const Value.absent(),
                Value<String> extra = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DietsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                intolerances: intolerances,
                allergies: allergies,
                diet: diet,
                dislikes: dislikes,
                notes: notes,
                extra: extra,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DietsTable, Diet>(table),
                  BaseReferences<_$AppDatabase, $DietsTable, Diet>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DietsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DietsTable,
      Diet,
      $$DietsTableFilterComposer,
      $$DietsTableOrderingComposer,
      $$DietsTableAnnotationComposer,
      $$DietsTableCreateCompanionBuilder,
      $$DietsTableUpdateCompanionBuilder,
      (Diet, BaseReferences<_$AppDatabase, $DietsTable, Diet>),
      Diet,
      PrefetchHooks Function()
    >;
typedef $$StoresTableCreateCompanionBuilder = StoresCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  required String name,
  required int color,
  Value<int> sortOrder,
  Value<int> rowid,
});
typedef $$StoresTableUpdateCompanionBuilder = StoresCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  Value<String> name,
  Value<int> color,
  Value<int> sortOrder,
  Value<int> rowid,
});

class $$StoresTableFilterComposer
    extends Composer<_$AppDatabase, $StoresTable> {
  $$StoresTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StoresTableOrderingComposer
    extends Composer<_$AppDatabase, $StoresTable> {
  $$StoresTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StoresTableAnnotationComposer
    extends Composer<_$AppDatabase, $StoresTable> {
  $$StoresTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$StoresTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StoresTable,
          Store,
          $$StoresTableFilterComposer,
          $$StoresTableOrderingComposer,
          $$StoresTableAnnotationComposer,
          $$StoresTableCreateCompanionBuilder,
          $$StoresTableUpdateCompanionBuilder,
          (Store, BaseReferences<_$AppDatabase, $StoresTable, Store>),
          Store,
          PrefetchHooks Function()
        > {
  $$StoresTableTableManager(_$AppDatabase db, $StoresTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StoresTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StoresTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StoresTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StoresCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                color: color,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                required int color,
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StoresCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                color: color,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StoresTable, Store>(table),
                  BaseReferences<_$AppDatabase, $StoresTable, Store>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StoresTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StoresTable,
      Store,
      $$StoresTableFilterComposer,
      $$StoresTableOrderingComposer,
      $$StoresTableAnnotationComposer,
      $$StoresTableCreateCompanionBuilder,
      $$StoresTableUpdateCompanionBuilder,
      (Store, BaseReferences<_$AppDatabase, $StoresTable, Store>),
      Store,
      PrefetchHooks Function()
    >;
typedef $$DepartmentsTableCreateCompanionBuilder =
    DepartmentsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String?> name,
      Value<int> sortOrder,
      Value<int> rowid,
    });
typedef $$DepartmentsTableUpdateCompanionBuilder =
    DepartmentsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String?> name,
      Value<int> sortOrder,
      Value<int> rowid,
    });

class $$DepartmentsTableFilterComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DepartmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DepartmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepartmentsTable> {
  $$DepartmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);
}

class $$DepartmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DepartmentsTable,
          Department,
          $$DepartmentsTableFilterComposer,
          $$DepartmentsTableOrderingComposer,
          $$DepartmentsTableAnnotationComposer,
          $$DepartmentsTableCreateCompanionBuilder,
          $$DepartmentsTableUpdateCompanionBuilder,
          (
            Department,
            BaseReferences<_$AppDatabase, $DepartmentsTable, Department>,
          ),
          Department,
          PrefetchHooks Function()
        > {
  $$DepartmentsTableTableManager(_$AppDatabase db, $DepartmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepartmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepartmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepartmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DepartmentsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DepartmentsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                sortOrder: sortOrder,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DepartmentsTable, Department>(table),
                  BaseReferences<_$AppDatabase, $DepartmentsTable, Department>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DepartmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DepartmentsTable,
      Department,
      $$DepartmentsTableFilterComposer,
      $$DepartmentsTableOrderingComposer,
      $$DepartmentsTableAnnotationComposer,
      $$DepartmentsTableCreateCompanionBuilder,
      $$DepartmentsTableUpdateCompanionBuilder,
      (
        Department,
        BaseReferences<_$AppDatabase, $DepartmentsTable, Department>,
      ),
      Department,
      PrefetchHooks Function()
    >;
typedef $$StoreDepartmentOrdersTableCreateCompanionBuilder =
    StoreDepartmentOrdersCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      required String storeId,
      required String departmentId,
      required double position,
      Value<int> rowid,
    });
typedef $$StoreDepartmentOrdersTableUpdateCompanionBuilder =
    StoreDepartmentOrdersCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String> storeId,
      Value<String> departmentId,
      Value<double> position,
      Value<int> rowid,
    });

class $$StoreDepartmentOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $StoreDepartmentOrdersTable> {
  $$StoreDepartmentOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeId => $composableBuilder(
    column: $table.storeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StoreDepartmentOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $StoreDepartmentOrdersTable> {
  $$StoreDepartmentOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeId => $composableBuilder(
    column: $table.storeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StoreDepartmentOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $StoreDepartmentOrdersTable> {
  $$StoreDepartmentOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get storeId =>
      $composableBuilder(column: $table.storeId, builder: (column) => column);

  GeneratedColumn<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => column,
  );

  GeneratedColumn<double> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);
}

class $$StoreDepartmentOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StoreDepartmentOrdersTable,
          StoreDepartmentOrder,
          $$StoreDepartmentOrdersTableFilterComposer,
          $$StoreDepartmentOrdersTableOrderingComposer,
          $$StoreDepartmentOrdersTableAnnotationComposer,
          $$StoreDepartmentOrdersTableCreateCompanionBuilder,
          $$StoreDepartmentOrdersTableUpdateCompanionBuilder,
          (
            StoreDepartmentOrder,
            BaseReferences<
              _$AppDatabase,
              $StoreDepartmentOrdersTable,
              StoreDepartmentOrder
            >,
          ),
          StoreDepartmentOrder,
          PrefetchHooks Function()
        > {
  $$StoreDepartmentOrdersTableTableManager(
    _$AppDatabase db,
    $StoreDepartmentOrdersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StoreDepartmentOrdersTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$StoreDepartmentOrdersTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$StoreDepartmentOrdersTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> storeId = const Value.absent(),
                Value<String> departmentId = const Value.absent(),
                Value<double> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StoreDepartmentOrdersCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                storeId: storeId,
                departmentId: departmentId,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String storeId,
                required String departmentId,
                required double position,
                Value<int> rowid = const Value.absent(),
              }) => StoreDepartmentOrdersCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                storeId: storeId,
                departmentId: departmentId,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $StoreDepartmentOrdersTable,
                    StoreDepartmentOrder
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $StoreDepartmentOrdersTable,
                    StoreDepartmentOrder
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StoreDepartmentOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StoreDepartmentOrdersTable,
      StoreDepartmentOrder,
      $$StoreDepartmentOrdersTableFilterComposer,
      $$StoreDepartmentOrdersTableOrderingComposer,
      $$StoreDepartmentOrdersTableAnnotationComposer,
      $$StoreDepartmentOrdersTableCreateCompanionBuilder,
      $$StoreDepartmentOrdersTableUpdateCompanionBuilder,
      (
        StoreDepartmentOrder,
        BaseReferences<
          _$AppDatabase,
          $StoreDepartmentOrdersTable,
          StoreDepartmentOrder
        >,
      ),
      StoreDepartmentOrder,
      PrefetchHooks Function()
    >;
typedef $$ShoppingItemsTableCreateCompanionBuilder =
    ShoppingItemsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      required String name,
      required String normalized,
      Value<double?> amount,
      Value<String?> unit,
      Value<String?> note,
      required String departmentId,
      Value<String> storeIds,
      Value<int> status,
      Value<String?> addedBy,
      Value<String?> source,
      required int createdAt,
      Value<int?> doneAt,
      Value<String?> doneStoreId,
      Value<int> rowid,
    });
typedef $$ShoppingItemsTableUpdateCompanionBuilder =
    ShoppingItemsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String> name,
      Value<String> normalized,
      Value<double?> amount,
      Value<String?> unit,
      Value<String?> note,
      Value<String> departmentId,
      Value<String> storeIds,
      Value<int> status,
      Value<String?> addedBy,
      Value<String?> source,
      Value<int> createdAt,
      Value<int?> doneAt,
      Value<String?> doneStoreId,
      Value<int> rowid,
    });

class $$ShoppingItemsTableFilterComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeIds => $composableBuilder(
    column: $table.storeIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get addedBy => $composableBuilder(
    column: $table.addedBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get doneStoreId => $composableBuilder(
    column: $table.doneStoreId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ShoppingItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amount => $composableBuilder(
    column: $table.amount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeIds => $composableBuilder(
    column: $table.storeIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get addedBy => $composableBuilder(
    column: $table.addedBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get doneAt => $composableBuilder(
    column: $table.doneAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get doneStoreId => $composableBuilder(
    column: $table.doneStoreId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShoppingItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShoppingItemsTable> {
  $$ShoppingItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get normalized => $composableBuilder(
    column: $table.normalized,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storeIds =>
      $composableBuilder(column: $table.storeIds, builder: (column) => column);

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get addedBy =>
      $composableBuilder(column: $table.addedBy, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get doneAt =>
      $composableBuilder(column: $table.doneAt, builder: (column) => column);

  GeneratedColumn<String> get doneStoreId => $composableBuilder(
    column: $table.doneStoreId,
    builder: (column) => column,
  );
}

class $$ShoppingItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShoppingItemsTable,
          ShoppingItem,
          $$ShoppingItemsTableFilterComposer,
          $$ShoppingItemsTableOrderingComposer,
          $$ShoppingItemsTableAnnotationComposer,
          $$ShoppingItemsTableCreateCompanionBuilder,
          $$ShoppingItemsTableUpdateCompanionBuilder,
          (
            ShoppingItem,
            BaseReferences<_$AppDatabase, $ShoppingItemsTable, ShoppingItem>,
          ),
          ShoppingItem,
          PrefetchHooks Function()
        > {
  $$ShoppingItemsTableTableManager(_$AppDatabase db, $ShoppingItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShoppingItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShoppingItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShoppingItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> normalized = const Value.absent(),
                Value<double?> amount = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String> departmentId = const Value.absent(),
                Value<String> storeIds = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> addedBy = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> doneAt = const Value.absent(),
                Value<String?> doneStoreId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                normalized: normalized,
                amount: amount,
                unit: unit,
                note: note,
                departmentId: departmentId,
                storeIds: storeIds,
                status: status,
                addedBy: addedBy,
                source: source,
                createdAt: createdAt,
                doneAt: doneAt,
                doneStoreId: doneStoreId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                required String normalized,
                Value<double?> amount = const Value.absent(),
                Value<String?> unit = const Value.absent(),
                Value<String?> note = const Value.absent(),
                required String departmentId,
                Value<String> storeIds = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> addedBy = const Value.absent(),
                Value<String?> source = const Value.absent(),
                required int createdAt,
                Value<int?> doneAt = const Value.absent(),
                Value<String?> doneStoreId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShoppingItemsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                normalized: normalized,
                amount: amount,
                unit: unit,
                note: note,
                departmentId: departmentId,
                storeIds: storeIds,
                status: status,
                addedBy: addedBy,
                source: source,
                createdAt: createdAt,
                doneAt: doneAt,
                doneStoreId: doneStoreId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ShoppingItemsTable, ShoppingItem>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ShoppingItemsTable,
                    ShoppingItem
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ShoppingItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShoppingItemsTable,
      ShoppingItem,
      $$ShoppingItemsTableFilterComposer,
      $$ShoppingItemsTableOrderingComposer,
      $$ShoppingItemsTableAnnotationComposer,
      $$ShoppingItemsTableCreateCompanionBuilder,
      $$ShoppingItemsTableUpdateCompanionBuilder,
      (
        ShoppingItem,
        BaseReferences<_$AppDatabase, $ShoppingItemsTable, ShoppingItem>,
      ),
      ShoppingItem,
      PrefetchHooks Function()
    >;
typedef $$ProductMemoriesTableCreateCompanionBuilder =
    ProductMemoriesCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      required String name,
      required String departmentId,
      Value<String> storeCounts,
      Value<int> usageCount,
      Value<int?> lastBoughtAt,
      Value<double?> avgIntervalDays,
      Value<bool> staple,
      Value<int> rowid,
    });
typedef $$ProductMemoriesTableUpdateCompanionBuilder =
    ProductMemoriesCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String> name,
      Value<String> departmentId,
      Value<String> storeCounts,
      Value<int> usageCount,
      Value<int?> lastBoughtAt,
      Value<double?> avgIntervalDays,
      Value<bool> staple,
      Value<int> rowid,
    });

class $$ProductMemoriesTableFilterComposer
    extends Composer<_$AppDatabase, $ProductMemoriesTable> {
  $$ProductMemoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get storeCounts => $composableBuilder(
    column: $table.storeCounts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get usageCount => $composableBuilder(
    column: $table.usageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastBoughtAt => $composableBuilder(
    column: $table.lastBoughtAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get avgIntervalDays => $composableBuilder(
    column: $table.avgIntervalDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get staple => $composableBuilder(
    column: $table.staple,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProductMemoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductMemoriesTable> {
  $$ProductMemoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get storeCounts => $composableBuilder(
    column: $table.storeCounts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get usageCount => $composableBuilder(
    column: $table.usageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastBoughtAt => $composableBuilder(
    column: $table.lastBoughtAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get avgIntervalDays => $composableBuilder(
    column: $table.avgIntervalDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get staple => $composableBuilder(
    column: $table.staple,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProductMemoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductMemoriesTable> {
  $$ProductMemoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get departmentId => $composableBuilder(
    column: $table.departmentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get storeCounts => $composableBuilder(
    column: $table.storeCounts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get usageCount => $composableBuilder(
    column: $table.usageCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastBoughtAt => $composableBuilder(
    column: $table.lastBoughtAt,
    builder: (column) => column,
  );

  GeneratedColumn<double> get avgIntervalDays => $composableBuilder(
    column: $table.avgIntervalDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get staple =>
      $composableBuilder(column: $table.staple, builder: (column) => column);
}

class $$ProductMemoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductMemoriesTable,
          ProductMemory,
          $$ProductMemoriesTableFilterComposer,
          $$ProductMemoriesTableOrderingComposer,
          $$ProductMemoriesTableAnnotationComposer,
          $$ProductMemoriesTableCreateCompanionBuilder,
          $$ProductMemoriesTableUpdateCompanionBuilder,
          (
            ProductMemory,
            BaseReferences<_$AppDatabase, $ProductMemoriesTable, ProductMemory>,
          ),
          ProductMemory,
          PrefetchHooks Function()
        > {
  $$ProductMemoriesTableTableManager(
    _$AppDatabase db,
    $ProductMemoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductMemoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductMemoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductMemoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> departmentId = const Value.absent(),
                Value<String> storeCounts = const Value.absent(),
                Value<int> usageCount = const Value.absent(),
                Value<int?> lastBoughtAt = const Value.absent(),
                Value<double?> avgIntervalDays = const Value.absent(),
                Value<bool> staple = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductMemoriesCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                departmentId: departmentId,
                storeCounts: storeCounts,
                usageCount: usageCount,
                lastBoughtAt: lastBoughtAt,
                avgIntervalDays: avgIntervalDays,
                staple: staple,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                required String departmentId,
                Value<String> storeCounts = const Value.absent(),
                Value<int> usageCount = const Value.absent(),
                Value<int?> lastBoughtAt = const Value.absent(),
                Value<double?> avgIntervalDays = const Value.absent(),
                Value<bool> staple = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProductMemoriesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                departmentId: departmentId,
                storeCounts: storeCounts,
                usageCount: usageCount,
                lastBoughtAt: lastBoughtAt,
                avgIntervalDays: avgIntervalDays,
                staple: staple,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductMemoriesTable, ProductMemory>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProductMemoriesTable,
                    ProductMemory
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProductMemoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductMemoriesTable,
      ProductMemory,
      $$ProductMemoriesTableFilterComposer,
      $$ProductMemoriesTableOrderingComposer,
      $$ProductMemoriesTableAnnotationComposer,
      $$ProductMemoriesTableCreateCompanionBuilder,
      $$ProductMemoriesTableUpdateCompanionBuilder,
      (
        ProductMemory,
        BaseReferences<_$AppDatabase, $ProductMemoriesTable, ProductMemory>,
      ),
      ProductMemory,
      PrefetchHooks Function()
    >;
typedef $$RecipesTableCreateCompanionBuilder = RecipesCompanion Function({
  required String id,
  required int updatedAt,
  required int seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  required String title,
  Value<int> servings,
  Value<int?> prepMinutes,
  Value<int?> cookMinutes,
  Value<int?> restMinutes,
  Value<int> difficulty,
  Value<String> ingredients,
  Value<String> steps,
  Value<String?> tips,
  Value<String?> story,
  Value<String?> source,
  Value<String> tags,
  Value<String> allergens,
  Value<String> freeOf,
  Value<String> collectionIds,
  Value<bool> favorite,
  Value<String?> createdBy,
  required int createdAt,
  Value<int?> lastCookedAt,
  Value<int> rowid,
});
typedef $$RecipesTableUpdateCompanionBuilder = RecipesCompanion Function({
  Value<String> id,
  Value<int> updatedAt,
  Value<int> seq,
  Value<bool> deleted,
  Value<int> hubPushed,
  Value<int> hubRev,
  Value<String> hubNode,
  Value<String> title,
  Value<int> servings,
  Value<int?> prepMinutes,
  Value<int?> cookMinutes,
  Value<int?> restMinutes,
  Value<int> difficulty,
  Value<String> ingredients,
  Value<String> steps,
  Value<String?> tips,
  Value<String?> story,
  Value<String?> source,
  Value<String> tags,
  Value<String> allergens,
  Value<String> freeOf,
  Value<String> collectionIds,
  Value<bool> favorite,
  Value<String?> createdBy,
  Value<int> createdAt,
  Value<int?> lastCookedAt,
  Value<int> rowid,
});

class $$RecipesTableFilterComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restMinutes => $composableBuilder(
    column: $table.restMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get ingredients => $composableBuilder(
    column: $table.ingredients,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tips => $composableBuilder(
    column: $table.tips,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get freeOf => $composableBuilder(
    column: $table.freeOf,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get collectionIds => $composableBuilder(
    column: $table.collectionIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get favorite => $composableBuilder(
    column: $table.favorite,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecipesTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restMinutes => $composableBuilder(
    column: $table.restMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ingredients => $composableBuilder(
    column: $table.ingredients,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get steps => $composableBuilder(
    column: $table.steps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tips => $composableBuilder(
    column: $table.tips,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get story => $composableBuilder(
    column: $table.story,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tags => $composableBuilder(
    column: $table.tags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get allergens => $composableBuilder(
    column: $table.allergens,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get freeOf => $composableBuilder(
    column: $table.freeOf,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get collectionIds => $composableBuilder(
    column: $table.collectionIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get favorite => $composableBuilder(
    column: $table.favorite,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipesTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<int> get prepMinutes => $composableBuilder(
    column: $table.prepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cookMinutes => $composableBuilder(
    column: $table.cookMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restMinutes => $composableBuilder(
    column: $table.restMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get ingredients => $composableBuilder(
    column: $table.ingredients,
    builder: (column) => column,
  );

  GeneratedColumn<String> get steps =>
      $composableBuilder(column: $table.steps, builder: (column) => column);

  GeneratedColumn<String> get tips =>
      $composableBuilder(column: $table.tips, builder: (column) => column);

  GeneratedColumn<String> get story =>
      $composableBuilder(column: $table.story, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get tags =>
      $composableBuilder(column: $table.tags, builder: (column) => column);

  GeneratedColumn<String> get allergens =>
      $composableBuilder(column: $table.allergens, builder: (column) => column);

  GeneratedColumn<String> get freeOf =>
      $composableBuilder(column: $table.freeOf, builder: (column) => column);

  GeneratedColumn<String> get collectionIds => $composableBuilder(
    column: $table.collectionIds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get favorite =>
      $composableBuilder(column: $table.favorite, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get lastCookedAt => $composableBuilder(
    column: $table.lastCookedAt,
    builder: (column) => column,
  );
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          Recipe,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (Recipe, BaseReferences<_$AppDatabase, $RecipesTable, Recipe>),
          Recipe,
          PrefetchHooks Function()
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> servings = const Value.absent(),
                Value<int?> prepMinutes = const Value.absent(),
                Value<int?> cookMinutes = const Value.absent(),
                Value<int?> restMinutes = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<String> ingredients = const Value.absent(),
                Value<String> steps = const Value.absent(),
                Value<String?> tips = const Value.absent(),
                Value<String?> story = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<String> freeOf = const Value.absent(),
                Value<String> collectionIds = const Value.absent(),
                Value<bool> favorite = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int?> lastCookedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                title: title,
                servings: servings,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                restMinutes: restMinutes,
                difficulty: difficulty,
                ingredients: ingredients,
                steps: steps,
                tips: tips,
                story: story,
                source: source,
                tags: tags,
                allergens: allergens,
                freeOf: freeOf,
                collectionIds: collectionIds,
                favorite: favorite,
                createdBy: createdBy,
                createdAt: createdAt,
                lastCookedAt: lastCookedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String title,
                Value<int> servings = const Value.absent(),
                Value<int?> prepMinutes = const Value.absent(),
                Value<int?> cookMinutes = const Value.absent(),
                Value<int?> restMinutes = const Value.absent(),
                Value<int> difficulty = const Value.absent(),
                Value<String> ingredients = const Value.absent(),
                Value<String> steps = const Value.absent(),
                Value<String?> tips = const Value.absent(),
                Value<String?> story = const Value.absent(),
                Value<String?> source = const Value.absent(),
                Value<String> tags = const Value.absent(),
                Value<String> allergens = const Value.absent(),
                Value<String> freeOf = const Value.absent(),
                Value<String> collectionIds = const Value.absent(),
                Value<bool> favorite = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required int createdAt,
                Value<int?> lastCookedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                title: title,
                servings: servings,
                prepMinutes: prepMinutes,
                cookMinutes: cookMinutes,
                restMinutes: restMinutes,
                difficulty: difficulty,
                ingredients: ingredients,
                steps: steps,
                tips: tips,
                story: story,
                source: source,
                tags: tags,
                allergens: allergens,
                freeOf: freeOf,
                collectionIds: collectionIds,
                favorite: favorite,
                createdBy: createdBy,
                createdAt: createdAt,
                lastCookedAt: lastCookedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipesTable, Recipe>(table),
                  BaseReferences<_$AppDatabase, $RecipesTable, Recipe>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      Recipe,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (Recipe, BaseReferences<_$AppDatabase, $RecipesTable, Recipe>),
      Recipe,
      PrefetchHooks Function()
    >;
typedef $$RecipeCollectionsTableCreateCompanionBuilder =
    RecipeCollectionsCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      required String name,
      Value<int> color,
      Value<int> rowid,
    });
typedef $$RecipeCollectionsTableUpdateCompanionBuilder =
    RecipeCollectionsCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String> name,
      Value<int> color,
      Value<int> rowid,
    });

class $$RecipeCollectionsTableFilterComposer
    extends Composer<_$AppDatabase, $RecipeCollectionsTable> {
  $$RecipeCollectionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RecipeCollectionsTableOrderingComposer
    extends Composer<_$AppDatabase, $RecipeCollectionsTable> {
  $$RecipeCollectionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RecipeCollectionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RecipeCollectionsTable> {
  $$RecipeCollectionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);
}

class $$RecipeCollectionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeCollectionsTable,
          RecipeCollection,
          $$RecipeCollectionsTableFilterComposer,
          $$RecipeCollectionsTableOrderingComposer,
          $$RecipeCollectionsTableAnnotationComposer,
          $$RecipeCollectionsTableCreateCompanionBuilder,
          $$RecipeCollectionsTableUpdateCompanionBuilder,
          (
            RecipeCollection,
            BaseReferences<
              _$AppDatabase,
              $RecipeCollectionsTable,
              RecipeCollection
            >,
          ),
          RecipeCollection,
          PrefetchHooks Function()
        > {
  $$RecipeCollectionsTableTableManager(
    _$AppDatabase db,
    $RecipeCollectionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RecipeCollectionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RecipeCollectionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RecipeCollectionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> color = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeCollectionsCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                color: color,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String name,
                Value<int> color = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RecipeCollectionsCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                name: name,
                color: color,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RecipeCollectionsTable, RecipeCollection>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $RecipeCollectionsTable,
                    RecipeCollection
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RecipeCollectionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeCollectionsTable,
      RecipeCollection,
      $$RecipeCollectionsTableFilterComposer,
      $$RecipeCollectionsTableOrderingComposer,
      $$RecipeCollectionsTableAnnotationComposer,
      $$RecipeCollectionsTableCreateCompanionBuilder,
      $$RecipeCollectionsTableUpdateCompanionBuilder,
      (
        RecipeCollection,
        BaseReferences<
          _$AppDatabase,
          $RecipeCollectionsTable,
          RecipeCollection
        >,
      ),
      RecipeCollection,
      PrefetchHooks Function()
    >;
typedef $$MealPlanEntriesTableCreateCompanionBuilder =
    MealPlanEntriesCompanion Function({
      required String id,
      required int updatedAt,
      required int seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      required String day,
      Value<String?> recipeId,
      required String title,
      Value<int?> servings,
      Value<String?> cookId,
      Value<String> eaterIds,
      Value<int> slot,
      Value<int> origin,
      Value<int> rowid,
    });
typedef $$MealPlanEntriesTableUpdateCompanionBuilder =
    MealPlanEntriesCompanion Function({
      Value<String> id,
      Value<int> updatedAt,
      Value<int> seq,
      Value<bool> deleted,
      Value<int> hubPushed,
      Value<int> hubRev,
      Value<String> hubNode,
      Value<String> day,
      Value<String?> recipeId,
      Value<String> title,
      Value<int?> servings,
      Value<String?> cookId,
      Value<String> eaterIds,
      Value<int> slot,
      Value<int> origin,
      Value<int> rowid,
    });

class $$MealPlanEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cookId => $composableBuilder(
    column: $table.cookId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get eaterIds => $composableBuilder(
    column: $table.eaterIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MealPlanEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seq => $composableBuilder(
    column: $table.seq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleted => $composableBuilder(
    column: $table.deleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubPushed => $composableBuilder(
    column: $table.hubPushed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hubRev => $composableBuilder(
    column: $table.hubRev,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hubNode => $composableBuilder(
    column: $table.hubNode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipeId => $composableBuilder(
    column: $table.recipeId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get servings => $composableBuilder(
    column: $table.servings,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cookId => $composableBuilder(
    column: $table.cookId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get eaterIds => $composableBuilder(
    column: $table.eaterIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slot => $composableBuilder(
    column: $table.slot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MealPlanEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealPlanEntriesTable> {
  $$MealPlanEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get seq =>
      $composableBuilder(column: $table.seq, builder: (column) => column);

  GeneratedColumn<bool> get deleted =>
      $composableBuilder(column: $table.deleted, builder: (column) => column);

  GeneratedColumn<int> get hubPushed =>
      $composableBuilder(column: $table.hubPushed, builder: (column) => column);

  GeneratedColumn<int> get hubRev =>
      $composableBuilder(column: $table.hubRev, builder: (column) => column);

  GeneratedColumn<String> get hubNode =>
      $composableBuilder(column: $table.hubNode, builder: (column) => column);

  GeneratedColumn<String> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);

  GeneratedColumn<String> get recipeId =>
      $composableBuilder(column: $table.recipeId, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get servings =>
      $composableBuilder(column: $table.servings, builder: (column) => column);

  GeneratedColumn<String> get cookId =>
      $composableBuilder(column: $table.cookId, builder: (column) => column);

  GeneratedColumn<String> get eaterIds =>
      $composableBuilder(column: $table.eaterIds, builder: (column) => column);

  GeneratedColumn<int> get slot =>
      $composableBuilder(column: $table.slot, builder: (column) => column);

  GeneratedColumn<int> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);
}

class $$MealPlanEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealPlanEntriesTable,
          MealPlanEntry,
          $$MealPlanEntriesTableFilterComposer,
          $$MealPlanEntriesTableOrderingComposer,
          $$MealPlanEntriesTableAnnotationComposer,
          $$MealPlanEntriesTableCreateCompanionBuilder,
          $$MealPlanEntriesTableUpdateCompanionBuilder,
          (
            MealPlanEntry,
            BaseReferences<_$AppDatabase, $MealPlanEntriesTable, MealPlanEntry>,
          ),
          MealPlanEntry,
          PrefetchHooks Function()
        > {
  $$MealPlanEntriesTableTableManager(
    _$AppDatabase db,
    $MealPlanEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealPlanEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealPlanEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealPlanEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> seq = const Value.absent(),
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                Value<String> day = const Value.absent(),
                Value<String?> recipeId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int?> servings = const Value.absent(),
                Value<String?> cookId = const Value.absent(),
                Value<String> eaterIds = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> origin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlanEntriesCompanion(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                day: day,
                recipeId: recipeId,
                title: title,
                servings: servings,
                cookId: cookId,
                eaterIds: eaterIds,
                slot: slot,
                origin: origin,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int updatedAt,
                required int seq,
                Value<bool> deleted = const Value.absent(),
                Value<int> hubPushed = const Value.absent(),
                Value<int> hubRev = const Value.absent(),
                Value<String> hubNode = const Value.absent(),
                required String day,
                Value<String?> recipeId = const Value.absent(),
                required String title,
                Value<int?> servings = const Value.absent(),
                Value<String?> cookId = const Value.absent(),
                Value<String> eaterIds = const Value.absent(),
                Value<int> slot = const Value.absent(),
                Value<int> origin = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealPlanEntriesCompanion.insert(
                id: id,
                updatedAt: updatedAt,
                seq: seq,
                deleted: deleted,
                hubPushed: hubPushed,
                hubRev: hubRev,
                hubNode: hubNode,
                day: day,
                recipeId: recipeId,
                title: title,
                servings: servings,
                cookId: cookId,
                eaterIds: eaterIds,
                slot: slot,
                origin: origin,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealPlanEntriesTable, MealPlanEntry>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $MealPlanEntriesTable,
                    MealPlanEntry
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MealPlanEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealPlanEntriesTable,
      MealPlanEntry,
      $$MealPlanEntriesTableFilterComposer,
      $$MealPlanEntriesTableOrderingComposer,
      $$MealPlanEntriesTableAnnotationComposer,
      $$MealPlanEntriesTableCreateCompanionBuilder,
      $$MealPlanEntriesTableUpdateCompanionBuilder,
      (
        MealPlanEntry,
        BaseReferences<_$AppDatabase, $MealPlanEntriesTable, MealPlanEntry>,
      ),
      MealPlanEntry,
      PrefetchHooks Function()
    >;
typedef $$LocalSettingsTableCreateCompanionBuilder =
    LocalSettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$LocalSettingsTableUpdateCompanionBuilder =
    LocalSettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$LocalSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalSettingsTable> {
  $$LocalSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$LocalSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalSettingsTable,
          LocalSetting,
          $$LocalSettingsTableFilterComposer,
          $$LocalSettingsTableOrderingComposer,
          $$LocalSettingsTableAnnotationComposer,
          $$LocalSettingsTableCreateCompanionBuilder,
          $$LocalSettingsTableUpdateCompanionBuilder,
          (
            LocalSetting,
            BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
          ),
          LocalSetting,
          PrefetchHooks Function()
        > {
  $$LocalSettingsTableTableManager(_$AppDatabase db, $LocalSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LocalSettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => LocalSettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalSettingsTable, LocalSetting>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalSettingsTable,
                    LocalSetting
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalSettingsTable,
      LocalSetting,
      $$LocalSettingsTableFilterComposer,
      $$LocalSettingsTableOrderingComposer,
      $$LocalSettingsTableAnnotationComposer,
      $$LocalSettingsTableCreateCompanionBuilder,
      $$LocalSettingsTableUpdateCompanionBuilder,
      (
        LocalSetting,
        BaseReferences<_$AppDatabase, $LocalSettingsTable, LocalSetting>,
      ),
      LocalSetting,
      PrefetchHooks Function()
    >;
typedef $$HubSpacesTableCreateCompanionBuilder = HubSpacesCompanion Function({
  required String spaceId,
  required String app,
  required String kind,
  Value<String?> familyId,
  Value<int> cursor,
  Value<int> rowid,
});
typedef $$HubSpacesTableUpdateCompanionBuilder = HubSpacesCompanion Function({
  Value<String> spaceId,
  Value<String> app,
  Value<String> kind,
  Value<String?> familyId,
  Value<int> cursor,
  Value<int> rowid,
});

class $$HubSpacesTableFilterComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get app => $composableBuilder(
    column: $table.app,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get familyId => $composableBuilder(
    column: $table.familyId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$HubSpacesTableOrderingComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spaceId => $composableBuilder(
    column: $table.spaceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get app => $composableBuilder(
    column: $table.app,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get familyId => $composableBuilder(
    column: $table.familyId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cursor => $composableBuilder(
    column: $table.cursor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$HubSpacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $HubSpacesTable> {
  $$HubSpacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spaceId =>
      $composableBuilder(column: $table.spaceId, builder: (column) => column);

  GeneratedColumn<String> get app =>
      $composableBuilder(column: $table.app, builder: (column) => column);

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get familyId =>
      $composableBuilder(column: $table.familyId, builder: (column) => column);

  GeneratedColumn<int> get cursor =>
      $composableBuilder(column: $table.cursor, builder: (column) => column);
}

class $$HubSpacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HubSpacesTable,
          HubSpace,
          $$HubSpacesTableFilterComposer,
          $$HubSpacesTableOrderingComposer,
          $$HubSpacesTableAnnotationComposer,
          $$HubSpacesTableCreateCompanionBuilder,
          $$HubSpacesTableUpdateCompanionBuilder,
          (HubSpace, BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpace>),
          HubSpace,
          PrefetchHooks Function()
        > {
  $$HubSpacesTableTableManager(_$AppDatabase db, $HubSpacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HubSpacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HubSpacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HubSpacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> spaceId = const Value.absent(),
                Value<String> app = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String?> familyId = const Value.absent(),
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubSpacesCompanion(
                spaceId: spaceId,
                app: app,
                kind: kind,
                familyId: familyId,
                cursor: cursor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String spaceId,
                required String app,
                required String kind,
                Value<String?> familyId = const Value.absent(),
                Value<int> cursor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HubSpacesCompanion.insert(
                spaceId: spaceId,
                app: app,
                kind: kind,
                familyId: familyId,
                cursor: cursor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HubSpacesTable, HubSpace>(table),
                  BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpace>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$HubSpacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HubSpacesTable,
      HubSpace,
      $$HubSpacesTableFilterComposer,
      $$HubSpacesTableOrderingComposer,
      $$HubSpacesTableAnnotationComposer,
      $$HubSpacesTableCreateCompanionBuilder,
      $$HubSpacesTableUpdateCompanionBuilder,
      (HubSpace, BaseReferences<_$AppDatabase, $HubSpacesTable, HubSpace>),
      HubSpace,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$DietsTableTableManager get diets =>
      $$DietsTableTableManager(_db, _db.diets);
  $$StoresTableTableManager get stores =>
      $$StoresTableTableManager(_db, _db.stores);
  $$DepartmentsTableTableManager get departments =>
      $$DepartmentsTableTableManager(_db, _db.departments);
  $$StoreDepartmentOrdersTableTableManager get storeDepartmentOrders =>
      $$StoreDepartmentOrdersTableTableManager(_db, _db.storeDepartmentOrders);
  $$ShoppingItemsTableTableManager get shoppingItems =>
      $$ShoppingItemsTableTableManager(_db, _db.shoppingItems);
  $$ProductMemoriesTableTableManager get productMemories =>
      $$ProductMemoriesTableTableManager(_db, _db.productMemories);
  $$RecipesTableTableManager get recipes =>
      $$RecipesTableTableManager(_db, _db.recipes);
  $$RecipeCollectionsTableTableManager get recipeCollections =>
      $$RecipeCollectionsTableTableManager(_db, _db.recipeCollections);
  $$MealPlanEntriesTableTableManager get mealPlanEntries =>
      $$MealPlanEntriesTableTableManager(_db, _db.mealPlanEntries);
  $$LocalSettingsTableTableManager get localSettings =>
      $$LocalSettingsTableTableManager(_db, _db.localSettings);
  $$HubSpacesTableTableManager get hubSpaces =>
      $$HubSpacesTableTableManager(_db, _db.hubSpaces);
}
