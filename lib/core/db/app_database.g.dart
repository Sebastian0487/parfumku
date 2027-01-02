// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PerfumesTable extends Perfumes
    with TableInfo<$PerfumesTable, PerfumeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfumesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catalogIdMeta = const VerificationMeta(
    'catalogId',
  );
  @override
  late final GeneratedColumn<int> catalogId = GeneratedColumn<int>(
    'catalog_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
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
  static const VerificationMeta _brandGroupMeta = const VerificationMeta(
    'brandGroup',
  );
  @override
  late final GeneratedColumn<String> brandGroup = GeneratedColumn<String>(
    'brand_group',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    brand,
    catalogId,
    gender,
    brandGroup,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfumes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfumeRow> instance, {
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
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    } else if (isInserting) {
      context.missing(_brandMeta);
    }
    if (data.containsKey('catalog_id')) {
      context.handle(
        _catalogIdMeta,
        catalogId.isAcceptableOrUnknown(data['catalog_id']!, _catalogIdMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('brand_group')) {
      context.handle(
        _brandGroupMeta,
        brandGroup.isAcceptableOrUnknown(data['brand_group']!, _brandGroupMeta),
      );
    } else if (isInserting) {
      context.missing(_brandGroupMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PerfumeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfumeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      )!,
      catalogId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}catalog_id'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      brandGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_group'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $PerfumesTable createAlias(String alias) {
    return $PerfumesTable(attachedDatabase, alias);
  }
}

class PerfumeRow extends DataClass implements Insertable<PerfumeRow> {
  final int id;
  final String name;
  final String brand;
  final int? catalogId;
  final String? gender;
  final String brandGroup;
  final DateTime createdAt;
  const PerfumeRow({
    required this.id,
    required this.name,
    required this.brand,
    this.catalogId,
    this.gender,
    required this.brandGroup,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['brand'] = Variable<String>(brand);
    if (!nullToAbsent || catalogId != null) {
      map['catalog_id'] = Variable<int>(catalogId);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    map['brand_group'] = Variable<String>(brandGroup);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PerfumesCompanion toCompanion(bool nullToAbsent) {
    return PerfumesCompanion(
      id: Value(id),
      name: Value(name),
      brand: Value(brand),
      catalogId: catalogId == null && nullToAbsent
          ? const Value.absent()
          : Value(catalogId),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      brandGroup: Value(brandGroup),
      createdAt: Value(createdAt),
    );
  }

  factory PerfumeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfumeRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      brand: serializer.fromJson<String>(json['brand']),
      catalogId: serializer.fromJson<int?>(json['catalogId']),
      gender: serializer.fromJson<String?>(json['gender']),
      brandGroup: serializer.fromJson<String>(json['brandGroup']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'brand': serializer.toJson<String>(brand),
      'catalogId': serializer.toJson<int?>(catalogId),
      'gender': serializer.toJson<String?>(gender),
      'brandGroup': serializer.toJson<String>(brandGroup),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PerfumeRow copyWith({
    int? id,
    String? name,
    String? brand,
    Value<int?> catalogId = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    String? brandGroup,
    DateTime? createdAt,
  }) => PerfumeRow(
    id: id ?? this.id,
    name: name ?? this.name,
    brand: brand ?? this.brand,
    catalogId: catalogId.present ? catalogId.value : this.catalogId,
    gender: gender.present ? gender.value : this.gender,
    brandGroup: brandGroup ?? this.brandGroup,
    createdAt: createdAt ?? this.createdAt,
  );
  PerfumeRow copyWithCompanion(PerfumesCompanion data) {
    return PerfumeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      brand: data.brand.present ? data.brand.value : this.brand,
      catalogId: data.catalogId.present ? data.catalogId.value : this.catalogId,
      gender: data.gender.present ? data.gender.value : this.gender,
      brandGroup: data.brandGroup.present
          ? data.brandGroup.value
          : this.brandGroup,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('catalogId: $catalogId, ')
          ..write('gender: $gender, ')
          ..write('brandGroup: $brandGroup, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, brand, catalogId, gender, brandGroup, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfumeRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.brand == this.brand &&
          other.catalogId == this.catalogId &&
          other.gender == this.gender &&
          other.brandGroup == this.brandGroup &&
          other.createdAt == this.createdAt);
}

class PerfumesCompanion extends UpdateCompanion<PerfumeRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> brand;
  final Value<int?> catalogId;
  final Value<String?> gender;
  final Value<String> brandGroup;
  final Value<DateTime> createdAt;
  const PerfumesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.brand = const Value.absent(),
    this.catalogId = const Value.absent(),
    this.gender = const Value.absent(),
    this.brandGroup = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  PerfumesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String brand,
    this.catalogId = const Value.absent(),
    this.gender = const Value.absent(),
    required String brandGroup,
    required DateTime createdAt,
  }) : name = Value(name),
       brand = Value(brand),
       brandGroup = Value(brandGroup),
       createdAt = Value(createdAt);
  static Insertable<PerfumeRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? brand,
    Expression<int>? catalogId,
    Expression<String>? gender,
    Expression<String>? brandGroup,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (brand != null) 'brand': brand,
      if (catalogId != null) 'catalog_id': catalogId,
      if (gender != null) 'gender': gender,
      if (brandGroup != null) 'brand_group': brandGroup,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  PerfumesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? brand,
    Value<int?>? catalogId,
    Value<String?>? gender,
    Value<String>? brandGroup,
    Value<DateTime>? createdAt,
  }) {
    return PerfumesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      catalogId: catalogId ?? this.catalogId,
      gender: gender ?? this.gender,
      brandGroup: brandGroup ?? this.brandGroup,
      createdAt: createdAt ?? this.createdAt,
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
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (catalogId.present) {
      map['catalog_id'] = Variable<int>(catalogId.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (brandGroup.present) {
      map['brand_group'] = Variable<String>(brandGroup.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfumesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('catalogId: $catalogId, ')
          ..write('gender: $gender, ')
          ..write('brandGroup: $brandGroup, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PerfumeOccasionsTable extends PerfumeOccasions
    with TableInfo<$PerfumeOccasionsTable, PerfumeOccasionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfumeOccasionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _perfumeIdMeta = const VerificationMeta(
    'perfumeId',
  );
  @override
  late final GeneratedColumn<int> perfumeId = GeneratedColumn<int>(
    'perfume_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES perfumes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _occasionMeta = const VerificationMeta(
    'occasion',
  );
  @override
  late final GeneratedColumn<String> occasion = GeneratedColumn<String>(
    'occasion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [perfumeId, occasion];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfume_occasions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfumeOccasionRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('perfume_id')) {
      context.handle(
        _perfumeIdMeta,
        perfumeId.isAcceptableOrUnknown(data['perfume_id']!, _perfumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_perfumeIdMeta);
    }
    if (data.containsKey('occasion')) {
      context.handle(
        _occasionMeta,
        occasion.isAcceptableOrUnknown(data['occasion']!, _occasionMeta),
      );
    } else if (isInserting) {
      context.missing(_occasionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {perfumeId, occasion};
  @override
  PerfumeOccasionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfumeOccasionRow(
      perfumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perfume_id'],
      )!,
      occasion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}occasion'],
      )!,
    );
  }

  @override
  $PerfumeOccasionsTable createAlias(String alias) {
    return $PerfumeOccasionsTable(attachedDatabase, alias);
  }
}

class PerfumeOccasionRow extends DataClass
    implements Insertable<PerfumeOccasionRow> {
  final int perfumeId;
  final String occasion;
  const PerfumeOccasionRow({required this.perfumeId, required this.occasion});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['perfume_id'] = Variable<int>(perfumeId);
    map['occasion'] = Variable<String>(occasion);
    return map;
  }

  PerfumeOccasionsCompanion toCompanion(bool nullToAbsent) {
    return PerfumeOccasionsCompanion(
      perfumeId: Value(perfumeId),
      occasion: Value(occasion),
    );
  }

  factory PerfumeOccasionRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfumeOccasionRow(
      perfumeId: serializer.fromJson<int>(json['perfumeId']),
      occasion: serializer.fromJson<String>(json['occasion']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'perfumeId': serializer.toJson<int>(perfumeId),
      'occasion': serializer.toJson<String>(occasion),
    };
  }

  PerfumeOccasionRow copyWith({int? perfumeId, String? occasion}) =>
      PerfumeOccasionRow(
        perfumeId: perfumeId ?? this.perfumeId,
        occasion: occasion ?? this.occasion,
      );
  PerfumeOccasionRow copyWithCompanion(PerfumeOccasionsCompanion data) {
    return PerfumeOccasionRow(
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      occasion: data.occasion.present ? data.occasion.value : this.occasion,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeOccasionRow(')
          ..write('perfumeId: $perfumeId, ')
          ..write('occasion: $occasion')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(perfumeId, occasion);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfumeOccasionRow &&
          other.perfumeId == this.perfumeId &&
          other.occasion == this.occasion);
}

class PerfumeOccasionsCompanion extends UpdateCompanion<PerfumeOccasionRow> {
  final Value<int> perfumeId;
  final Value<String> occasion;
  final Value<int> rowid;
  const PerfumeOccasionsCompanion({
    this.perfumeId = const Value.absent(),
    this.occasion = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PerfumeOccasionsCompanion.insert({
    required int perfumeId,
    required String occasion,
    this.rowid = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       occasion = Value(occasion);
  static Insertable<PerfumeOccasionRow> custom({
    Expression<int>? perfumeId,
    Expression<String>? occasion,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (perfumeId != null) 'perfume_id': perfumeId,
      if (occasion != null) 'occasion': occasion,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PerfumeOccasionsCompanion copyWith({
    Value<int>? perfumeId,
    Value<String>? occasion,
    Value<int>? rowid,
  }) {
    return PerfumeOccasionsCompanion(
      perfumeId: perfumeId ?? this.perfumeId,
      occasion: occasion ?? this.occasion,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (perfumeId.present) {
      map['perfume_id'] = Variable<int>(perfumeId.value);
    }
    if (occasion.present) {
      map['occasion'] = Variable<String>(occasion.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeOccasionsCompanion(')
          ..write('perfumeId: $perfumeId, ')
          ..write('occasion: $occasion, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TryItemsTable extends TryItems
    with TableInfo<$TryItemsTable, TryItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TryItemsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _catalogIdMeta = const VerificationMeta(
    'catalogId',
  );
  @override
  late final GeneratedColumn<int> catalogId = GeneratedColumn<int>(
    'catalog_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _addedAtMeta = const VerificationMeta(
    'addedAt',
  );
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
    'added_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _verdictMeta = const VerificationMeta(
    'verdict',
  );
  @override
  late final GeneratedColumn<String> verdict = GeneratedColumn<String>(
    'verdict',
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
  static const VerificationMeta _triedAtMeta = const VerificationMeta(
    'triedAt',
  );
  @override
  late final GeneratedColumn<DateTime> triedAt = GeneratedColumn<DateTime>(
    'tried_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _boughtAtMeta = const VerificationMeta(
    'boughtAt',
  );
  @override
  late final GeneratedColumn<DateTime> boughtAt = GeneratedColumn<DateTime>(
    'bought_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    catalogId,
    addedAt,
    verdict,
    note,
    triedAt,
    boughtAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'try_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<TryItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('catalog_id')) {
      context.handle(
        _catalogIdMeta,
        catalogId.isAcceptableOrUnknown(data['catalog_id']!, _catalogIdMeta),
      );
    } else if (isInserting) {
      context.missing(_catalogIdMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(
        _addedAtMeta,
        addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('verdict')) {
      context.handle(
        _verdictMeta,
        verdict.isAcceptableOrUnknown(data['verdict']!, _verdictMeta),
      );
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    if (data.containsKey('tried_at')) {
      context.handle(
        _triedAtMeta,
        triedAt.isAcceptableOrUnknown(data['tried_at']!, _triedAtMeta),
      );
    }
    if (data.containsKey('bought_at')) {
      context.handle(
        _boughtAtMeta,
        boughtAt.isAcceptableOrUnknown(data['bought_at']!, _boughtAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TryItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TryItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      catalogId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}catalog_id'],
      )!,
      addedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}added_at'],
      )!,
      verdict: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verdict'],
      ),
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      triedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tried_at'],
      ),
      boughtAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}bought_at'],
      ),
    );
  }

  @override
  $TryItemsTable createAlias(String alias) {
    return $TryItemsTable(attachedDatabase, alias);
  }
}

class TryItemRow extends DataClass implements Insertable<TryItemRow> {
  final int id;
  final int catalogId;
  final DateTime addedAt;
  final String? verdict;
  final String? note;
  final DateTime? triedAt;
  final DateTime? boughtAt;
  const TryItemRow({
    required this.id,
    required this.catalogId,
    required this.addedAt,
    this.verdict,
    this.note,
    this.triedAt,
    this.boughtAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['catalog_id'] = Variable<int>(catalogId);
    map['added_at'] = Variable<DateTime>(addedAt);
    if (!nullToAbsent || verdict != null) {
      map['verdict'] = Variable<String>(verdict);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || triedAt != null) {
      map['tried_at'] = Variable<DateTime>(triedAt);
    }
    if (!nullToAbsent || boughtAt != null) {
      map['bought_at'] = Variable<DateTime>(boughtAt);
    }
    return map;
  }

  TryItemsCompanion toCompanion(bool nullToAbsent) {
    return TryItemsCompanion(
      id: Value(id),
      catalogId: Value(catalogId),
      addedAt: Value(addedAt),
      verdict: verdict == null && nullToAbsent
          ? const Value.absent()
          : Value(verdict),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      triedAt: triedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(triedAt),
      boughtAt: boughtAt == null && nullToAbsent
          ? const Value.absent()
          : Value(boughtAt),
    );
  }

  factory TryItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TryItemRow(
      id: serializer.fromJson<int>(json['id']),
      catalogId: serializer.fromJson<int>(json['catalogId']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      verdict: serializer.fromJson<String?>(json['verdict']),
      note: serializer.fromJson<String?>(json['note']),
      triedAt: serializer.fromJson<DateTime?>(json['triedAt']),
      boughtAt: serializer.fromJson<DateTime?>(json['boughtAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'catalogId': serializer.toJson<int>(catalogId),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'verdict': serializer.toJson<String?>(verdict),
      'note': serializer.toJson<String?>(note),
      'triedAt': serializer.toJson<DateTime?>(triedAt),
      'boughtAt': serializer.toJson<DateTime?>(boughtAt),
    };
  }

  TryItemRow copyWith({
    int? id,
    int? catalogId,
    DateTime? addedAt,
    Value<String?> verdict = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<DateTime?> triedAt = const Value.absent(),
    Value<DateTime?> boughtAt = const Value.absent(),
  }) => TryItemRow(
    id: id ?? this.id,
    catalogId: catalogId ?? this.catalogId,
    addedAt: addedAt ?? this.addedAt,
    verdict: verdict.present ? verdict.value : this.verdict,
    note: note.present ? note.value : this.note,
    triedAt: triedAt.present ? triedAt.value : this.triedAt,
    boughtAt: boughtAt.present ? boughtAt.value : this.boughtAt,
  );
  TryItemRow copyWithCompanion(TryItemsCompanion data) {
    return TryItemRow(
      id: data.id.present ? data.id.value : this.id,
      catalogId: data.catalogId.present ? data.catalogId.value : this.catalogId,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      verdict: data.verdict.present ? data.verdict.value : this.verdict,
      note: data.note.present ? data.note.value : this.note,
      triedAt: data.triedAt.present ? data.triedAt.value : this.triedAt,
      boughtAt: data.boughtAt.present ? data.boughtAt.value : this.boughtAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TryItemRow(')
          ..write('id: $id, ')
          ..write('catalogId: $catalogId, ')
          ..write('addedAt: $addedAt, ')
          ..write('verdict: $verdict, ')
          ..write('note: $note, ')
          ..write('triedAt: $triedAt, ')
          ..write('boughtAt: $boughtAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, catalogId, addedAt, verdict, note, triedAt, boughtAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TryItemRow &&
          other.id == this.id &&
          other.catalogId == this.catalogId &&
          other.addedAt == this.addedAt &&
          other.verdict == this.verdict &&
          other.note == this.note &&
          other.triedAt == this.triedAt &&
          other.boughtAt == this.boughtAt);
}

class TryItemsCompanion extends UpdateCompanion<TryItemRow> {
  final Value<int> id;
  final Value<int> catalogId;
  final Value<DateTime> addedAt;
  final Value<String?> verdict;
  final Value<String?> note;
  final Value<DateTime?> triedAt;
  final Value<DateTime?> boughtAt;
  const TryItemsCompanion({
    this.id = const Value.absent(),
    this.catalogId = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.verdict = const Value.absent(),
    this.note = const Value.absent(),
    this.triedAt = const Value.absent(),
    this.boughtAt = const Value.absent(),
  });
  TryItemsCompanion.insert({
    this.id = const Value.absent(),
    required int catalogId,
    required DateTime addedAt,
    this.verdict = const Value.absent(),
    this.note = const Value.absent(),
    this.triedAt = const Value.absent(),
    this.boughtAt = const Value.absent(),
  }) : catalogId = Value(catalogId),
       addedAt = Value(addedAt);
  static Insertable<TryItemRow> custom({
    Expression<int>? id,
    Expression<int>? catalogId,
    Expression<DateTime>? addedAt,
    Expression<String>? verdict,
    Expression<String>? note,
    Expression<DateTime>? triedAt,
    Expression<DateTime>? boughtAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (catalogId != null) 'catalog_id': catalogId,
      if (addedAt != null) 'added_at': addedAt,
      if (verdict != null) 'verdict': verdict,
      if (note != null) 'note': note,
      if (triedAt != null) 'tried_at': triedAt,
      if (boughtAt != null) 'bought_at': boughtAt,
    });
  }

  TryItemsCompanion copyWith({
    Value<int>? id,
    Value<int>? catalogId,
    Value<DateTime>? addedAt,
    Value<String?>? verdict,
    Value<String?>? note,
    Value<DateTime?>? triedAt,
    Value<DateTime?>? boughtAt,
  }) {
    return TryItemsCompanion(
      id: id ?? this.id,
      catalogId: catalogId ?? this.catalogId,
      addedAt: addedAt ?? this.addedAt,
      verdict: verdict ?? this.verdict,
      note: note ?? this.note,
      triedAt: triedAt ?? this.triedAt,
      boughtAt: boughtAt ?? this.boughtAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (catalogId.present) {
      map['catalog_id'] = Variable<int>(catalogId.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (verdict.present) {
      map['verdict'] = Variable<String>(verdict.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (triedAt.present) {
      map['tried_at'] = Variable<DateTime>(triedAt.value);
    }
    if (boughtAt.present) {
      map['bought_at'] = Variable<DateTime>(boughtAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TryItemsCompanion(')
          ..write('id: $id, ')
          ..write('catalogId: $catalogId, ')
          ..write('addedAt: $addedAt, ')
          ..write('verdict: $verdict, ')
          ..write('note: $note, ')
          ..write('triedAt: $triedAt, ')
          ..write('boughtAt: $boughtAt')
          ..write(')'))
        .toString();
  }
}

class $PerfumeAccordsTable extends PerfumeAccords
    with TableInfo<$PerfumeAccordsTable, PerfumeAccordRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfumeAccordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _perfumeIdMeta = const VerificationMeta(
    'perfumeId',
  );
  @override
  late final GeneratedColumn<int> perfumeId = GeneratedColumn<int>(
    'perfume_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES perfumes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _accordMeta = const VerificationMeta('accord');
  @override
  late final GeneratedColumn<String> accord = GeneratedColumn<String>(
    'accord',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightMeta = const VerificationMeta('weight');
  @override
  late final GeneratedColumn<double> weight = GeneratedColumn<double>(
    'weight',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [perfumeId, accord, weight];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfume_accords';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfumeAccordRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('perfume_id')) {
      context.handle(
        _perfumeIdMeta,
        perfumeId.isAcceptableOrUnknown(data['perfume_id']!, _perfumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_perfumeIdMeta);
    }
    if (data.containsKey('accord')) {
      context.handle(
        _accordMeta,
        accord.isAcceptableOrUnknown(data['accord']!, _accordMeta),
      );
    } else if (isInserting) {
      context.missing(_accordMeta);
    }
    if (data.containsKey('weight')) {
      context.handle(
        _weightMeta,
        weight.isAcceptableOrUnknown(data['weight']!, _weightMeta),
      );
    } else if (isInserting) {
      context.missing(_weightMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PerfumeAccordRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfumeAccordRow(
      perfumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perfume_id'],
      )!,
      accord: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accord'],
      )!,
      weight: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight'],
      )!,
    );
  }

  @override
  $PerfumeAccordsTable createAlias(String alias) {
    return $PerfumeAccordsTable(attachedDatabase, alias);
  }
}

class PerfumeAccordRow extends DataClass
    implements Insertable<PerfumeAccordRow> {
  final int perfumeId;
  final String accord;
  final double weight;
  const PerfumeAccordRow({
    required this.perfumeId,
    required this.accord,
    required this.weight,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['perfume_id'] = Variable<int>(perfumeId);
    map['accord'] = Variable<String>(accord);
    map['weight'] = Variable<double>(weight);
    return map;
  }

  PerfumeAccordsCompanion toCompanion(bool nullToAbsent) {
    return PerfumeAccordsCompanion(
      perfumeId: Value(perfumeId),
      accord: Value(accord),
      weight: Value(weight),
    );
  }

  factory PerfumeAccordRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfumeAccordRow(
      perfumeId: serializer.fromJson<int>(json['perfumeId']),
      accord: serializer.fromJson<String>(json['accord']),
      weight: serializer.fromJson<double>(json['weight']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'perfumeId': serializer.toJson<int>(perfumeId),
      'accord': serializer.toJson<String>(accord),
      'weight': serializer.toJson<double>(weight),
    };
  }

  PerfumeAccordRow copyWith({int? perfumeId, String? accord, double? weight}) =>
      PerfumeAccordRow(
        perfumeId: perfumeId ?? this.perfumeId,
        accord: accord ?? this.accord,
        weight: weight ?? this.weight,
      );
  PerfumeAccordRow copyWithCompanion(PerfumeAccordsCompanion data) {
    return PerfumeAccordRow(
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      accord: data.accord.present ? data.accord.value : this.accord,
      weight: data.weight.present ? data.weight.value : this.weight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeAccordRow(')
          ..write('perfumeId: $perfumeId, ')
          ..write('accord: $accord, ')
          ..write('weight: $weight')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(perfumeId, accord, weight);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfumeAccordRow &&
          other.perfumeId == this.perfumeId &&
          other.accord == this.accord &&
          other.weight == this.weight);
}

class PerfumeAccordsCompanion extends UpdateCompanion<PerfumeAccordRow> {
  final Value<int> perfumeId;
  final Value<String> accord;
  final Value<double> weight;
  final Value<int> rowid;
  const PerfumeAccordsCompanion({
    this.perfumeId = const Value.absent(),
    this.accord = const Value.absent(),
    this.weight = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PerfumeAccordsCompanion.insert({
    required int perfumeId,
    required String accord,
    required double weight,
    this.rowid = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       accord = Value(accord),
       weight = Value(weight);
  static Insertable<PerfumeAccordRow> custom({
    Expression<int>? perfumeId,
    Expression<String>? accord,
    Expression<double>? weight,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (perfumeId != null) 'perfume_id': perfumeId,
      if (accord != null) 'accord': accord,
      if (weight != null) 'weight': weight,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PerfumeAccordsCompanion copyWith({
    Value<int>? perfumeId,
    Value<String>? accord,
    Value<double>? weight,
    Value<int>? rowid,
  }) {
    return PerfumeAccordsCompanion(
      perfumeId: perfumeId ?? this.perfumeId,
      accord: accord ?? this.accord,
      weight: weight ?? this.weight,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (perfumeId.present) {
      map['perfume_id'] = Variable<int>(perfumeId.value);
    }
    if (accord.present) {
      map['accord'] = Variable<String>(accord.value);
    }
    if (weight.present) {
      map['weight'] = Variable<double>(weight.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeAccordsCompanion(')
          ..write('perfumeId: $perfumeId, ')
          ..write('accord: $accord, ')
          ..write('weight: $weight, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PerfumeNotesTable extends PerfumeNotes
    with TableInfo<$PerfumeNotesTable, PerfumeNoteRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PerfumeNotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _perfumeIdMeta = const VerificationMeta(
    'perfumeId',
  );
  @override
  late final GeneratedColumn<int> perfumeId = GeneratedColumn<int>(
    'perfume_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES perfumes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _layerMeta = const VerificationMeta('layer');
  @override
  late final GeneratedColumn<String> layer = GeneratedColumn<String>(
    'layer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [perfumeId, note, layer];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'perfume_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PerfumeNoteRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('perfume_id')) {
      context.handle(
        _perfumeIdMeta,
        perfumeId.isAcceptableOrUnknown(data['perfume_id']!, _perfumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_perfumeIdMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('layer')) {
      context.handle(
        _layerMeta,
        layer.isAcceptableOrUnknown(data['layer']!, _layerMeta),
      );
    } else if (isInserting) {
      context.missing(_layerMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  PerfumeNoteRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PerfumeNoteRow(
      perfumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perfume_id'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      layer: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}layer'],
      )!,
    );
  }

  @override
  $PerfumeNotesTable createAlias(String alias) {
    return $PerfumeNotesTable(attachedDatabase, alias);
  }
}

class PerfumeNoteRow extends DataClass implements Insertable<PerfumeNoteRow> {
  final int perfumeId;
  final String note;
  final String layer;
  const PerfumeNoteRow({
    required this.perfumeId,
    required this.note,
    required this.layer,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['perfume_id'] = Variable<int>(perfumeId);
    map['note'] = Variable<String>(note);
    map['layer'] = Variable<String>(layer);
    return map;
  }

  PerfumeNotesCompanion toCompanion(bool nullToAbsent) {
    return PerfumeNotesCompanion(
      perfumeId: Value(perfumeId),
      note: Value(note),
      layer: Value(layer),
    );
  }

  factory PerfumeNoteRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PerfumeNoteRow(
      perfumeId: serializer.fromJson<int>(json['perfumeId']),
      note: serializer.fromJson<String>(json['note']),
      layer: serializer.fromJson<String>(json['layer']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'perfumeId': serializer.toJson<int>(perfumeId),
      'note': serializer.toJson<String>(note),
      'layer': serializer.toJson<String>(layer),
    };
  }

  PerfumeNoteRow copyWith({int? perfumeId, String? note, String? layer}) =>
      PerfumeNoteRow(
        perfumeId: perfumeId ?? this.perfumeId,
        note: note ?? this.note,
        layer: layer ?? this.layer,
      );
  PerfumeNoteRow copyWithCompanion(PerfumeNotesCompanion data) {
    return PerfumeNoteRow(
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      note: data.note.present ? data.note.value : this.note,
      layer: data.layer.present ? data.layer.value : this.layer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeNoteRow(')
          ..write('perfumeId: $perfumeId, ')
          ..write('note: $note, ')
          ..write('layer: $layer')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(perfumeId, note, layer);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PerfumeNoteRow &&
          other.perfumeId == this.perfumeId &&
          other.note == this.note &&
          other.layer == this.layer);
}

class PerfumeNotesCompanion extends UpdateCompanion<PerfumeNoteRow> {
  final Value<int> perfumeId;
  final Value<String> note;
  final Value<String> layer;
  final Value<int> rowid;
  const PerfumeNotesCompanion({
    this.perfumeId = const Value.absent(),
    this.note = const Value.absent(),
    this.layer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PerfumeNotesCompanion.insert({
    required int perfumeId,
    required String note,
    required String layer,
    this.rowid = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       note = Value(note),
       layer = Value(layer);
  static Insertable<PerfumeNoteRow> custom({
    Expression<int>? perfumeId,
    Expression<String>? note,
    Expression<String>? layer,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (perfumeId != null) 'perfume_id': perfumeId,
      if (note != null) 'note': note,
      if (layer != null) 'layer': layer,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PerfumeNotesCompanion copyWith({
    Value<int>? perfumeId,
    Value<String>? note,
    Value<String>? layer,
    Value<int>? rowid,
  }) {
    return PerfumeNotesCompanion(
      perfumeId: perfumeId ?? this.perfumeId,
      note: note ?? this.note,
      layer: layer ?? this.layer,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (perfumeId.present) {
      map['perfume_id'] = Variable<int>(perfumeId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (layer.present) {
      map['layer'] = Variable<String>(layer.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PerfumeNotesCompanion(')
          ..write('perfumeId: $perfumeId, ')
          ..write('note: $note, ')
          ..write('layer: $layer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BottlesTable extends Bottles with TableInfo<$BottlesTable, BottleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BottlesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _perfumeIdMeta = const VerificationMeta(
    'perfumeId',
  );
  @override
  late final GeneratedColumn<int> perfumeId = GeneratedColumn<int>(
    'perfume_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES perfumes (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _sizeMlMeta = const VerificationMeta('sizeMl');
  @override
  late final GeneratedColumn<double> sizeMl = GeneratedColumn<double>(
    'size_ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _initialMlMeta = const VerificationMeta(
    'initialMl',
  );
  @override
  late final GeneratedColumn<double> initialMl = GeneratedColumn<double>(
    'initial_ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mlPerSprayMeta = const VerificationMeta(
    'mlPerSpray',
  );
  @override
  late final GeneratedColumn<double> mlPerSpray = GeneratedColumn<double>(
    'ml_per_spray',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.1),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _purchasePriceMeta = const VerificationMeta(
    'purchasePrice',
  );
  @override
  late final GeneratedColumn<int> purchasePrice = GeneratedColumn<int>(
    'purchase_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<DateTime> purchaseDate = GeneratedColumn<DateTime>(
    'purchase_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _storeMeta = const VerificationMeta('store');
  @override
  late final GeneratedColumn<String> store = GeneratedColumn<String>(
    'store',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ignoredUntilMeta = const VerificationMeta(
    'ignoredUntil',
  );
  @override
  late final GeneratedColumn<DateTime> ignoredUntil = GeneratedColumn<DateTime>(
    'ignored_until',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('full'),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    perfumeId,
    sizeMl,
    initialMl,
    mlPerSpray,
    startedAt,
    status,
    purchasePrice,
    purchaseDate,
    store,
    ignoredUntil,
    kind,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bottles';
  @override
  VerificationContext validateIntegrity(
    Insertable<BottleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('perfume_id')) {
      context.handle(
        _perfumeIdMeta,
        perfumeId.isAcceptableOrUnknown(data['perfume_id']!, _perfumeIdMeta),
      );
    } else if (isInserting) {
      context.missing(_perfumeIdMeta);
    }
    if (data.containsKey('size_ml')) {
      context.handle(
        _sizeMlMeta,
        sizeMl.isAcceptableOrUnknown(data['size_ml']!, _sizeMlMeta),
      );
    } else if (isInserting) {
      context.missing(_sizeMlMeta);
    }
    if (data.containsKey('initial_ml')) {
      context.handle(
        _initialMlMeta,
        initialMl.isAcceptableOrUnknown(data['initial_ml']!, _initialMlMeta),
      );
    } else if (isInserting) {
      context.missing(_initialMlMeta);
    }
    if (data.containsKey('ml_per_spray')) {
      context.handle(
        _mlPerSprayMeta,
        mlPerSpray.isAcceptableOrUnknown(
          data['ml_per_spray']!,
          _mlPerSprayMeta,
        ),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('purchase_price')) {
      context.handle(
        _purchasePriceMeta,
        purchasePrice.isAcceptableOrUnknown(
          data['purchase_price']!,
          _purchasePriceMeta,
        ),
      );
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    }
    if (data.containsKey('store')) {
      context.handle(
        _storeMeta,
        store.isAcceptableOrUnknown(data['store']!, _storeMeta),
      );
    }
    if (data.containsKey('ignored_until')) {
      context.handle(
        _ignoredUntilMeta,
        ignoredUntil.isAcceptableOrUnknown(
          data['ignored_until']!,
          _ignoredUntilMeta,
        ),
      );
    }
    if (data.containsKey('kind')) {
      context.handle(
        _kindMeta,
        kind.isAcceptableOrUnknown(data['kind']!, _kindMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BottleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BottleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      perfumeId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}perfume_id'],
      )!,
      sizeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}size_ml'],
      )!,
      initialMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}initial_ml'],
      )!,
      mlPerSpray: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ml_per_spray'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      purchasePrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_price'],
      ),
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}purchase_date'],
      ),
      store: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}store'],
      ),
      ignoredUntil: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ignored_until'],
      ),
      kind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kind'],
      )!,
    );
  }

  @override
  $BottlesTable createAlias(String alias) {
    return $BottlesTable(attachedDatabase, alias);
  }
}

class BottleRow extends DataClass implements Insertable<BottleRow> {
  final int id;
  final int perfumeId;
  final double sizeMl;
  final double initialMl;
  final double mlPerSpray;
  final DateTime startedAt;
  final String status;
  final int? purchasePrice;
  final DateTime? purchaseDate;
  final String? store;
  final DateTime? ignoredUntil;
  final String kind;
  const BottleRow({
    required this.id,
    required this.perfumeId,
    required this.sizeMl,
    required this.initialMl,
    required this.mlPerSpray,
    required this.startedAt,
    required this.status,
    this.purchasePrice,
    this.purchaseDate,
    this.store,
    this.ignoredUntil,
    required this.kind,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['perfume_id'] = Variable<int>(perfumeId);
    map['size_ml'] = Variable<double>(sizeMl);
    map['initial_ml'] = Variable<double>(initialMl);
    map['ml_per_spray'] = Variable<double>(mlPerSpray);
    map['started_at'] = Variable<DateTime>(startedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || purchasePrice != null) {
      map['purchase_price'] = Variable<int>(purchasePrice);
    }
    if (!nullToAbsent || purchaseDate != null) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate);
    }
    if (!nullToAbsent || store != null) {
      map['store'] = Variable<String>(store);
    }
    if (!nullToAbsent || ignoredUntil != null) {
      map['ignored_until'] = Variable<DateTime>(ignoredUntil);
    }
    map['kind'] = Variable<String>(kind);
    return map;
  }

  BottlesCompanion toCompanion(bool nullToAbsent) {
    return BottlesCompanion(
      id: Value(id),
      perfumeId: Value(perfumeId),
      sizeMl: Value(sizeMl),
      initialMl: Value(initialMl),
      mlPerSpray: Value(mlPerSpray),
      startedAt: Value(startedAt),
      status: Value(status),
      purchasePrice: purchasePrice == null && nullToAbsent
          ? const Value.absent()
          : Value(purchasePrice),
      purchaseDate: purchaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(purchaseDate),
      store: store == null && nullToAbsent
          ? const Value.absent()
          : Value(store),
      ignoredUntil: ignoredUntil == null && nullToAbsent
          ? const Value.absent()
          : Value(ignoredUntil),
      kind: Value(kind),
    );
  }

  factory BottleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BottleRow(
      id: serializer.fromJson<int>(json['id']),
      perfumeId: serializer.fromJson<int>(json['perfumeId']),
      sizeMl: serializer.fromJson<double>(json['sizeMl']),
      initialMl: serializer.fromJson<double>(json['initialMl']),
      mlPerSpray: serializer.fromJson<double>(json['mlPerSpray']),
      startedAt: serializer.fromJson<DateTime>(json['startedAt']),
      status: serializer.fromJson<String>(json['status']),
      purchasePrice: serializer.fromJson<int?>(json['purchasePrice']),
      purchaseDate: serializer.fromJson<DateTime?>(json['purchaseDate']),
      store: serializer.fromJson<String?>(json['store']),
      ignoredUntil: serializer.fromJson<DateTime?>(json['ignoredUntil']),
      kind: serializer.fromJson<String>(json['kind']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'perfumeId': serializer.toJson<int>(perfumeId),
      'sizeMl': serializer.toJson<double>(sizeMl),
      'initialMl': serializer.toJson<double>(initialMl),
      'mlPerSpray': serializer.toJson<double>(mlPerSpray),
      'startedAt': serializer.toJson<DateTime>(startedAt),
      'status': serializer.toJson<String>(status),
      'purchasePrice': serializer.toJson<int?>(purchasePrice),
      'purchaseDate': serializer.toJson<DateTime?>(purchaseDate),
      'store': serializer.toJson<String?>(store),
      'ignoredUntil': serializer.toJson<DateTime?>(ignoredUntil),
      'kind': serializer.toJson<String>(kind),
    };
  }

  BottleRow copyWith({
    int? id,
    int? perfumeId,
    double? sizeMl,
    double? initialMl,
    double? mlPerSpray,
    DateTime? startedAt,
    String? status,
    Value<int?> purchasePrice = const Value.absent(),
    Value<DateTime?> purchaseDate = const Value.absent(),
    Value<String?> store = const Value.absent(),
    Value<DateTime?> ignoredUntil = const Value.absent(),
    String? kind,
  }) => BottleRow(
    id: id ?? this.id,
    perfumeId: perfumeId ?? this.perfumeId,
    sizeMl: sizeMl ?? this.sizeMl,
    initialMl: initialMl ?? this.initialMl,
    mlPerSpray: mlPerSpray ?? this.mlPerSpray,
    startedAt: startedAt ?? this.startedAt,
    status: status ?? this.status,
    purchasePrice: purchasePrice.present
        ? purchasePrice.value
        : this.purchasePrice,
    purchaseDate: purchaseDate.present ? purchaseDate.value : this.purchaseDate,
    store: store.present ? store.value : this.store,
    ignoredUntil: ignoredUntil.present ? ignoredUntil.value : this.ignoredUntil,
    kind: kind ?? this.kind,
  );
  BottleRow copyWithCompanion(BottlesCompanion data) {
    return BottleRow(
      id: data.id.present ? data.id.value : this.id,
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      sizeMl: data.sizeMl.present ? data.sizeMl.value : this.sizeMl,
      initialMl: data.initialMl.present ? data.initialMl.value : this.initialMl,
      mlPerSpray: data.mlPerSpray.present
          ? data.mlPerSpray.value
          : this.mlPerSpray,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      status: data.status.present ? data.status.value : this.status,
      purchasePrice: data.purchasePrice.present
          ? data.purchasePrice.value
          : this.purchasePrice,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      store: data.store.present ? data.store.value : this.store,
      ignoredUntil: data.ignoredUntil.present
          ? data.ignoredUntil.value
          : this.ignoredUntil,
      kind: data.kind.present ? data.kind.value : this.kind,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BottleRow(')
          ..write('id: $id, ')
          ..write('perfumeId: $perfumeId, ')
          ..write('sizeMl: $sizeMl, ')
          ..write('initialMl: $initialMl, ')
          ..write('mlPerSpray: $mlPerSpray, ')
          ..write('startedAt: $startedAt, ')
          ..write('status: $status, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('store: $store, ')
          ..write('ignoredUntil: $ignoredUntil, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    perfumeId,
    sizeMl,
    initialMl,
    mlPerSpray,
    startedAt,
    status,
    purchasePrice,
    purchaseDate,
    store,
    ignoredUntil,
    kind,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BottleRow &&
          other.id == this.id &&
          other.perfumeId == this.perfumeId &&
          other.sizeMl == this.sizeMl &&
          other.initialMl == this.initialMl &&
          other.mlPerSpray == this.mlPerSpray &&
          other.startedAt == this.startedAt &&
          other.status == this.status &&
          other.purchasePrice == this.purchasePrice &&
          other.purchaseDate == this.purchaseDate &&
          other.store == this.store &&
          other.ignoredUntil == this.ignoredUntil &&
          other.kind == this.kind);
}

class BottlesCompanion extends UpdateCompanion<BottleRow> {
  final Value<int> id;
  final Value<int> perfumeId;
  final Value<double> sizeMl;
  final Value<double> initialMl;
  final Value<double> mlPerSpray;
  final Value<DateTime> startedAt;
  final Value<String> status;
  final Value<int?> purchasePrice;
  final Value<DateTime?> purchaseDate;
  final Value<String?> store;
  final Value<DateTime?> ignoredUntil;
  final Value<String> kind;
  const BottlesCompanion({
    this.id = const Value.absent(),
    this.perfumeId = const Value.absent(),
    this.sizeMl = const Value.absent(),
    this.initialMl = const Value.absent(),
    this.mlPerSpray = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.store = const Value.absent(),
    this.ignoredUntil = const Value.absent(),
    this.kind = const Value.absent(),
  });
  BottlesCompanion.insert({
    this.id = const Value.absent(),
    required int perfumeId,
    required double sizeMl,
    required double initialMl,
    this.mlPerSpray = const Value.absent(),
    required DateTime startedAt,
    this.status = const Value.absent(),
    this.purchasePrice = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.store = const Value.absent(),
    this.ignoredUntil = const Value.absent(),
    this.kind = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       sizeMl = Value(sizeMl),
       initialMl = Value(initialMl),
       startedAt = Value(startedAt);
  static Insertable<BottleRow> custom({
    Expression<int>? id,
    Expression<int>? perfumeId,
    Expression<double>? sizeMl,
    Expression<double>? initialMl,
    Expression<double>? mlPerSpray,
    Expression<DateTime>? startedAt,
    Expression<String>? status,
    Expression<int>? purchasePrice,
    Expression<DateTime>? purchaseDate,
    Expression<String>? store,
    Expression<DateTime>? ignoredUntil,
    Expression<String>? kind,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (perfumeId != null) 'perfume_id': perfumeId,
      if (sizeMl != null) 'size_ml': sizeMl,
      if (initialMl != null) 'initial_ml': initialMl,
      if (mlPerSpray != null) 'ml_per_spray': mlPerSpray,
      if (startedAt != null) 'started_at': startedAt,
      if (status != null) 'status': status,
      if (purchasePrice != null) 'purchase_price': purchasePrice,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (store != null) 'store': store,
      if (ignoredUntil != null) 'ignored_until': ignoredUntil,
      if (kind != null) 'kind': kind,
    });
  }

  BottlesCompanion copyWith({
    Value<int>? id,
    Value<int>? perfumeId,
    Value<double>? sizeMl,
    Value<double>? initialMl,
    Value<double>? mlPerSpray,
    Value<DateTime>? startedAt,
    Value<String>? status,
    Value<int?>? purchasePrice,
    Value<DateTime?>? purchaseDate,
    Value<String?>? store,
    Value<DateTime?>? ignoredUntil,
    Value<String>? kind,
  }) {
    return BottlesCompanion(
      id: id ?? this.id,
      perfumeId: perfumeId ?? this.perfumeId,
      sizeMl: sizeMl ?? this.sizeMl,
      initialMl: initialMl ?? this.initialMl,
      mlPerSpray: mlPerSpray ?? this.mlPerSpray,
      startedAt: startedAt ?? this.startedAt,
      status: status ?? this.status,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      store: store ?? this.store,
      ignoredUntil: ignoredUntil ?? this.ignoredUntil,
      kind: kind ?? this.kind,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (perfumeId.present) {
      map['perfume_id'] = Variable<int>(perfumeId.value);
    }
    if (sizeMl.present) {
      map['size_ml'] = Variable<double>(sizeMl.value);
    }
    if (initialMl.present) {
      map['initial_ml'] = Variable<double>(initialMl.value);
    }
    if (mlPerSpray.present) {
      map['ml_per_spray'] = Variable<double>(mlPerSpray.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (purchasePrice.present) {
      map['purchase_price'] = Variable<int>(purchasePrice.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<DateTime>(purchaseDate.value);
    }
    if (store.present) {
      map['store'] = Variable<String>(store.value);
    }
    if (ignoredUntil.present) {
      map['ignored_until'] = Variable<DateTime>(ignoredUntil.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BottlesCompanion(')
          ..write('id: $id, ')
          ..write('perfumeId: $perfumeId, ')
          ..write('sizeMl: $sizeMl, ')
          ..write('initialMl: $initialMl, ')
          ..write('mlPerSpray: $mlPerSpray, ')
          ..write('startedAt: $startedAt, ')
          ..write('status: $status, ')
          ..write('purchasePrice: $purchasePrice, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('store: $store, ')
          ..write('ignoredUntil: $ignoredUntil, ')
          ..write('kind: $kind')
          ..write(')'))
        .toString();
  }
}

class $UsageLogsTable extends UsageLogs
    with TableInfo<$UsageLogsTable, UsageLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsageLogsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bottleIdMeta = const VerificationMeta(
    'bottleId',
  );
  @override
  late final GeneratedColumn<int> bottleId = GeneratedColumn<int>(
    'bottle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bottles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _spraysMeta = const VerificationMeta('sprays');
  @override
  late final GeneratedColumn<int> sprays = GeneratedColumn<int>(
    'sprays',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mlMeta = const VerificationMeta('ml');
  @override
  late final GeneratedColumn<double> ml = GeneratedColumn<double>(
    'ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _usedAtMeta = const VerificationMeta('usedAt');
  @override
  late final GeneratedColumn<DateTime> usedAt = GeneratedColumn<DateTime>(
    'used_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, bottleId, sprays, ml, usedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'usage_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsageLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bottle_id')) {
      context.handle(
        _bottleIdMeta,
        bottleId.isAcceptableOrUnknown(data['bottle_id']!, _bottleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bottleIdMeta);
    }
    if (data.containsKey('sprays')) {
      context.handle(
        _spraysMeta,
        sprays.isAcceptableOrUnknown(data['sprays']!, _spraysMeta),
      );
    } else if (isInserting) {
      context.missing(_spraysMeta);
    }
    if (data.containsKey('ml')) {
      context.handle(_mlMeta, ml.isAcceptableOrUnknown(data['ml']!, _mlMeta));
    } else if (isInserting) {
      context.missing(_mlMeta);
    }
    if (data.containsKey('used_at')) {
      context.handle(
        _usedAtMeta,
        usedAt.isAcceptableOrUnknown(data['used_at']!, _usedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_usedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UsageLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsageLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bottleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bottle_id'],
      )!,
      sprays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sprays'],
      )!,
      ml: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ml'],
      )!,
      usedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}used_at'],
      )!,
    );
  }

  @override
  $UsageLogsTable createAlias(String alias) {
    return $UsageLogsTable(attachedDatabase, alias);
  }
}

class UsageLogRow extends DataClass implements Insertable<UsageLogRow> {
  final int id;
  final int bottleId;
  final int sprays;
  final double ml;
  final DateTime usedAt;
  const UsageLogRow({
    required this.id,
    required this.bottleId,
    required this.sprays,
    required this.ml,
    required this.usedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bottle_id'] = Variable<int>(bottleId);
    map['sprays'] = Variable<int>(sprays);
    map['ml'] = Variable<double>(ml);
    map['used_at'] = Variable<DateTime>(usedAt);
    return map;
  }

  UsageLogsCompanion toCompanion(bool nullToAbsent) {
    return UsageLogsCompanion(
      id: Value(id),
      bottleId: Value(bottleId),
      sprays: Value(sprays),
      ml: Value(ml),
      usedAt: Value(usedAt),
    );
  }

  factory UsageLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsageLogRow(
      id: serializer.fromJson<int>(json['id']),
      bottleId: serializer.fromJson<int>(json['bottleId']),
      sprays: serializer.fromJson<int>(json['sprays']),
      ml: serializer.fromJson<double>(json['ml']),
      usedAt: serializer.fromJson<DateTime>(json['usedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bottleId': serializer.toJson<int>(bottleId),
      'sprays': serializer.toJson<int>(sprays),
      'ml': serializer.toJson<double>(ml),
      'usedAt': serializer.toJson<DateTime>(usedAt),
    };
  }

  UsageLogRow copyWith({
    int? id,
    int? bottleId,
    int? sprays,
    double? ml,
    DateTime? usedAt,
  }) => UsageLogRow(
    id: id ?? this.id,
    bottleId: bottleId ?? this.bottleId,
    sprays: sprays ?? this.sprays,
    ml: ml ?? this.ml,
    usedAt: usedAt ?? this.usedAt,
  );
  UsageLogRow copyWithCompanion(UsageLogsCompanion data) {
    return UsageLogRow(
      id: data.id.present ? data.id.value : this.id,
      bottleId: data.bottleId.present ? data.bottleId.value : this.bottleId,
      sprays: data.sprays.present ? data.sprays.value : this.sprays,
      ml: data.ml.present ? data.ml.value : this.ml,
      usedAt: data.usedAt.present ? data.usedAt.value : this.usedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsageLogRow(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('sprays: $sprays, ')
          ..write('ml: $ml, ')
          ..write('usedAt: $usedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, bottleId, sprays, ml, usedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsageLogRow &&
          other.id == this.id &&
          other.bottleId == this.bottleId &&
          other.sprays == this.sprays &&
          other.ml == this.ml &&
          other.usedAt == this.usedAt);
}

class UsageLogsCompanion extends UpdateCompanion<UsageLogRow> {
  final Value<int> id;
  final Value<int> bottleId;
  final Value<int> sprays;
  final Value<double> ml;
  final Value<DateTime> usedAt;
  const UsageLogsCompanion({
    this.id = const Value.absent(),
    this.bottleId = const Value.absent(),
    this.sprays = const Value.absent(),
    this.ml = const Value.absent(),
    this.usedAt = const Value.absent(),
  });
  UsageLogsCompanion.insert({
    this.id = const Value.absent(),
    required int bottleId,
    required int sprays,
    required double ml,
    required DateTime usedAt,
  }) : bottleId = Value(bottleId),
       sprays = Value(sprays),
       ml = Value(ml),
       usedAt = Value(usedAt);
  static Insertable<UsageLogRow> custom({
    Expression<int>? id,
    Expression<int>? bottleId,
    Expression<int>? sprays,
    Expression<double>? ml,
    Expression<DateTime>? usedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bottleId != null) 'bottle_id': bottleId,
      if (sprays != null) 'sprays': sprays,
      if (ml != null) 'ml': ml,
      if (usedAt != null) 'used_at': usedAt,
    });
  }

  UsageLogsCompanion copyWith({
    Value<int>? id,
    Value<int>? bottleId,
    Value<int>? sprays,
    Value<double>? ml,
    Value<DateTime>? usedAt,
  }) {
    return UsageLogsCompanion(
      id: id ?? this.id,
      bottleId: bottleId ?? this.bottleId,
      sprays: sprays ?? this.sprays,
      ml: ml ?? this.ml,
      usedAt: usedAt ?? this.usedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bottleId.present) {
      map['bottle_id'] = Variable<int>(bottleId.value);
    }
    if (sprays.present) {
      map['sprays'] = Variable<int>(sprays.value);
    }
    if (ml.present) {
      map['ml'] = Variable<double>(ml.value);
    }
    if (usedAt.present) {
      map['used_at'] = Variable<DateTime>(usedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsageLogsCompanion(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('sprays: $sprays, ')
          ..write('ml: $ml, ')
          ..write('usedAt: $usedAt')
          ..write(')'))
        .toString();
  }
}

class $CalibrationsTable extends Calibrations
    with TableInfo<$CalibrationsTable, CalibrationRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CalibrationsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bottleIdMeta = const VerificationMeta(
    'bottleId',
  );
  @override
  late final GeneratedColumn<int> bottleId = GeneratedColumn<int>(
    'bottle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bottles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _measuredMlMeta = const VerificationMeta(
    'measuredMl',
  );
  @override
  late final GeneratedColumn<double> measuredMl = GeneratedColumn<double>(
    'measured_ml',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mlPerSprayAfterMeta = const VerificationMeta(
    'mlPerSprayAfter',
  );
  @override
  late final GeneratedColumn<double> mlPerSprayAfter = GeneratedColumn<double>(
    'ml_per_spray_after',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _atMeta = const VerificationMeta('at');
  @override
  late final GeneratedColumn<DateTime> at = GeneratedColumn<DateTime>(
    'at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bottleId,
    measuredMl,
    mlPerSprayAfter,
    at,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'calibrations';
  @override
  VerificationContext validateIntegrity(
    Insertable<CalibrationRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bottle_id')) {
      context.handle(
        _bottleIdMeta,
        bottleId.isAcceptableOrUnknown(data['bottle_id']!, _bottleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bottleIdMeta);
    }
    if (data.containsKey('measured_ml')) {
      context.handle(
        _measuredMlMeta,
        measuredMl.isAcceptableOrUnknown(data['measured_ml']!, _measuredMlMeta),
      );
    } else if (isInserting) {
      context.missing(_measuredMlMeta);
    }
    if (data.containsKey('ml_per_spray_after')) {
      context.handle(
        _mlPerSprayAfterMeta,
        mlPerSprayAfter.isAcceptableOrUnknown(
          data['ml_per_spray_after']!,
          _mlPerSprayAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mlPerSprayAfterMeta);
    }
    if (data.containsKey('at')) {
      context.handle(_atMeta, at.isAcceptableOrUnknown(data['at']!, _atMeta));
    } else if (isInserting) {
      context.missing(_atMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CalibrationRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CalibrationRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bottleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bottle_id'],
      )!,
      measuredMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}measured_ml'],
      )!,
      mlPerSprayAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}ml_per_spray_after'],
      )!,
      at: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}at'],
      )!,
    );
  }

  @override
  $CalibrationsTable createAlias(String alias) {
    return $CalibrationsTable(attachedDatabase, alias);
  }
}

class CalibrationRow extends DataClass implements Insertable<CalibrationRow> {
  final int id;
  final int bottleId;
  final double measuredMl;
  final double mlPerSprayAfter;
  final DateTime at;
  const CalibrationRow({
    required this.id,
    required this.bottleId,
    required this.measuredMl,
    required this.mlPerSprayAfter,
    required this.at,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bottle_id'] = Variable<int>(bottleId);
    map['measured_ml'] = Variable<double>(measuredMl);
    map['ml_per_spray_after'] = Variable<double>(mlPerSprayAfter);
    map['at'] = Variable<DateTime>(at);
    return map;
  }

  CalibrationsCompanion toCompanion(bool nullToAbsent) {
    return CalibrationsCompanion(
      id: Value(id),
      bottleId: Value(bottleId),
      measuredMl: Value(measuredMl),
      mlPerSprayAfter: Value(mlPerSprayAfter),
      at: Value(at),
    );
  }

  factory CalibrationRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CalibrationRow(
      id: serializer.fromJson<int>(json['id']),
      bottleId: serializer.fromJson<int>(json['bottleId']),
      measuredMl: serializer.fromJson<double>(json['measuredMl']),
      mlPerSprayAfter: serializer.fromJson<double>(json['mlPerSprayAfter']),
      at: serializer.fromJson<DateTime>(json['at']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bottleId': serializer.toJson<int>(bottleId),
      'measuredMl': serializer.toJson<double>(measuredMl),
      'mlPerSprayAfter': serializer.toJson<double>(mlPerSprayAfter),
      'at': serializer.toJson<DateTime>(at),
    };
  }

  CalibrationRow copyWith({
    int? id,
    int? bottleId,
    double? measuredMl,
    double? mlPerSprayAfter,
    DateTime? at,
  }) => CalibrationRow(
    id: id ?? this.id,
    bottleId: bottleId ?? this.bottleId,
    measuredMl: measuredMl ?? this.measuredMl,
    mlPerSprayAfter: mlPerSprayAfter ?? this.mlPerSprayAfter,
    at: at ?? this.at,
  );
  CalibrationRow copyWithCompanion(CalibrationsCompanion data) {
    return CalibrationRow(
      id: data.id.present ? data.id.value : this.id,
      bottleId: data.bottleId.present ? data.bottleId.value : this.bottleId,
      measuredMl: data.measuredMl.present
          ? data.measuredMl.value
          : this.measuredMl,
      mlPerSprayAfter: data.mlPerSprayAfter.present
          ? data.mlPerSprayAfter.value
          : this.mlPerSprayAfter,
      at: data.at.present ? data.at.value : this.at,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationRow(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('measuredMl: $measuredMl, ')
          ..write('mlPerSprayAfter: $mlPerSprayAfter, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, bottleId, measuredMl, mlPerSprayAfter, at);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CalibrationRow &&
          other.id == this.id &&
          other.bottleId == this.bottleId &&
          other.measuredMl == this.measuredMl &&
          other.mlPerSprayAfter == this.mlPerSprayAfter &&
          other.at == this.at);
}

class CalibrationsCompanion extends UpdateCompanion<CalibrationRow> {
  final Value<int> id;
  final Value<int> bottleId;
  final Value<double> measuredMl;
  final Value<double> mlPerSprayAfter;
  final Value<DateTime> at;
  const CalibrationsCompanion({
    this.id = const Value.absent(),
    this.bottleId = const Value.absent(),
    this.measuredMl = const Value.absent(),
    this.mlPerSprayAfter = const Value.absent(),
    this.at = const Value.absent(),
  });
  CalibrationsCompanion.insert({
    this.id = const Value.absent(),
    required int bottleId,
    required double measuredMl,
    required double mlPerSprayAfter,
    required DateTime at,
  }) : bottleId = Value(bottleId),
       measuredMl = Value(measuredMl),
       mlPerSprayAfter = Value(mlPerSprayAfter),
       at = Value(at);
  static Insertable<CalibrationRow> custom({
    Expression<int>? id,
    Expression<int>? bottleId,
    Expression<double>? measuredMl,
    Expression<double>? mlPerSprayAfter,
    Expression<DateTime>? at,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bottleId != null) 'bottle_id': bottleId,
      if (measuredMl != null) 'measured_ml': measuredMl,
      if (mlPerSprayAfter != null) 'ml_per_spray_after': mlPerSprayAfter,
      if (at != null) 'at': at,
    });
  }

  CalibrationsCompanion copyWith({
    Value<int>? id,
    Value<int>? bottleId,
    Value<double>? measuredMl,
    Value<double>? mlPerSprayAfter,
    Value<DateTime>? at,
  }) {
    return CalibrationsCompanion(
      id: id ?? this.id,
      bottleId: bottleId ?? this.bottleId,
      measuredMl: measuredMl ?? this.measuredMl,
      mlPerSprayAfter: mlPerSprayAfter ?? this.mlPerSprayAfter,
      at: at ?? this.at,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bottleId.present) {
      map['bottle_id'] = Variable<int>(bottleId.value);
    }
    if (measuredMl.present) {
      map['measured_ml'] = Variable<double>(measuredMl.value);
    }
    if (mlPerSprayAfter.present) {
      map['ml_per_spray_after'] = Variable<double>(mlPerSprayAfter.value);
    }
    if (at.present) {
      map['at'] = Variable<DateTime>(at.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CalibrationsCompanion(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('measuredMl: $measuredMl, ')
          ..write('mlPerSprayAfter: $mlPerSprayAfter, ')
          ..write('at: $at')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, SaleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _bottleIdMeta = const VerificationMeta(
    'bottleId',
  );
  @override
  late final GeneratedColumn<int> bottleId = GeneratedColumn<int>(
    'bottle_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES bottles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _soldAtMeta = const VerificationMeta('soldAt');
  @override
  late final GeneratedColumn<DateTime> soldAt = GeneratedColumn<DateTime>(
    'sold_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingMlAtSaleMeta = const VerificationMeta(
    'remainingMlAtSale',
  );
  @override
  late final GeneratedColumn<double> remainingMlAtSale =
      GeneratedColumn<double>(
        'remaining_ml_at_sale',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bottleId,
    price,
    soldAt,
    remainingMlAtSale,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('bottle_id')) {
      context.handle(
        _bottleIdMeta,
        bottleId.isAcceptableOrUnknown(data['bottle_id']!, _bottleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_bottleIdMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('sold_at')) {
      context.handle(
        _soldAtMeta,
        soldAt.isAcceptableOrUnknown(data['sold_at']!, _soldAtMeta),
      );
    } else if (isInserting) {
      context.missing(_soldAtMeta);
    }
    if (data.containsKey('remaining_ml_at_sale')) {
      context.handle(
        _remainingMlAtSaleMeta,
        remainingMlAtSale.isAcceptableOrUnknown(
          data['remaining_ml_at_sale']!,
          _remainingMlAtSaleMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingMlAtSaleMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      bottleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bottle_id'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price'],
      )!,
      soldAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}sold_at'],
      )!,
      remainingMlAtSale: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}remaining_ml_at_sale'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class SaleRow extends DataClass implements Insertable<SaleRow> {
  final int id;
  final int bottleId;
  final int price;
  final DateTime soldAt;
  final double remainingMlAtSale;
  final String? note;
  const SaleRow({
    required this.id,
    required this.bottleId,
    required this.price,
    required this.soldAt,
    required this.remainingMlAtSale,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['bottle_id'] = Variable<int>(bottleId);
    map['price'] = Variable<int>(price);
    map['sold_at'] = Variable<DateTime>(soldAt);
    map['remaining_ml_at_sale'] = Variable<double>(remainingMlAtSale);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      id: Value(id),
      bottleId: Value(bottleId),
      price: Value(price),
      soldAt: Value(soldAt),
      remainingMlAtSale: Value(remainingMlAtSale),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory SaleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleRow(
      id: serializer.fromJson<int>(json['id']),
      bottleId: serializer.fromJson<int>(json['bottleId']),
      price: serializer.fromJson<int>(json['price']),
      soldAt: serializer.fromJson<DateTime>(json['soldAt']),
      remainingMlAtSale: serializer.fromJson<double>(json['remainingMlAtSale']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'bottleId': serializer.toJson<int>(bottleId),
      'price': serializer.toJson<int>(price),
      'soldAt': serializer.toJson<DateTime>(soldAt),
      'remainingMlAtSale': serializer.toJson<double>(remainingMlAtSale),
      'note': serializer.toJson<String?>(note),
    };
  }

  SaleRow copyWith({
    int? id,
    int? bottleId,
    int? price,
    DateTime? soldAt,
    double? remainingMlAtSale,
    Value<String?> note = const Value.absent(),
  }) => SaleRow(
    id: id ?? this.id,
    bottleId: bottleId ?? this.bottleId,
    price: price ?? this.price,
    soldAt: soldAt ?? this.soldAt,
    remainingMlAtSale: remainingMlAtSale ?? this.remainingMlAtSale,
    note: note.present ? note.value : this.note,
  );
  SaleRow copyWithCompanion(SalesCompanion data) {
    return SaleRow(
      id: data.id.present ? data.id.value : this.id,
      bottleId: data.bottleId.present ? data.bottleId.value : this.bottleId,
      price: data.price.present ? data.price.value : this.price,
      soldAt: data.soldAt.present ? data.soldAt.value : this.soldAt,
      remainingMlAtSale: data.remainingMlAtSale.present
          ? data.remainingMlAtSale.value
          : this.remainingMlAtSale,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleRow(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('price: $price, ')
          ..write('soldAt: $soldAt, ')
          ..write('remainingMlAtSale: $remainingMlAtSale, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, bottleId, price, soldAt, remainingMlAtSale, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleRow &&
          other.id == this.id &&
          other.bottleId == this.bottleId &&
          other.price == this.price &&
          other.soldAt == this.soldAt &&
          other.remainingMlAtSale == this.remainingMlAtSale &&
          other.note == this.note);
}

class SalesCompanion extends UpdateCompanion<SaleRow> {
  final Value<int> id;
  final Value<int> bottleId;
  final Value<int> price;
  final Value<DateTime> soldAt;
  final Value<double> remainingMlAtSale;
  final Value<String?> note;
  const SalesCompanion({
    this.id = const Value.absent(),
    this.bottleId = const Value.absent(),
    this.price = const Value.absent(),
    this.soldAt = const Value.absent(),
    this.remainingMlAtSale = const Value.absent(),
    this.note = const Value.absent(),
  });
  SalesCompanion.insert({
    this.id = const Value.absent(),
    required int bottleId,
    required int price,
    required DateTime soldAt,
    required double remainingMlAtSale,
    this.note = const Value.absent(),
  }) : bottleId = Value(bottleId),
       price = Value(price),
       soldAt = Value(soldAt),
       remainingMlAtSale = Value(remainingMlAtSale);
  static Insertable<SaleRow> custom({
    Expression<int>? id,
    Expression<int>? bottleId,
    Expression<int>? price,
    Expression<DateTime>? soldAt,
    Expression<double>? remainingMlAtSale,
    Expression<String>? note,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bottleId != null) 'bottle_id': bottleId,
      if (price != null) 'price': price,
      if (soldAt != null) 'sold_at': soldAt,
      if (remainingMlAtSale != null) 'remaining_ml_at_sale': remainingMlAtSale,
      if (note != null) 'note': note,
    });
  }

  SalesCompanion copyWith({
    Value<int>? id,
    Value<int>? bottleId,
    Value<int>? price,
    Value<DateTime>? soldAt,
    Value<double>? remainingMlAtSale,
    Value<String?>? note,
  }) {
    return SalesCompanion(
      id: id ?? this.id,
      bottleId: bottleId ?? this.bottleId,
      price: price ?? this.price,
      soldAt: soldAt ?? this.soldAt,
      remainingMlAtSale: remainingMlAtSale ?? this.remainingMlAtSale,
      note: note ?? this.note,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (bottleId.present) {
      map['bottle_id'] = Variable<int>(bottleId.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (soldAt.present) {
      map['sold_at'] = Variable<DateTime>(soldAt.value);
    }
    if (remainingMlAtSale.present) {
      map['remaining_ml_at_sale'] = Variable<double>(remainingMlAtSale.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('id: $id, ')
          ..write('bottleId: $bottleId, ')
          ..write('price: $price, ')
          ..write('soldAt: $soldAt, ')
          ..write('remainingMlAtSale: $remainingMlAtSale, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }
}

class $SettingsTable extends Settings
    with TableInfo<$SettingsTable, SettingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SettingsTable(this.attachedDatabase, [this._alias]);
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
  static const String $name = 'settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SettingRow> instance, {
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
  SettingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SettingRow(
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
  $SettingsTable createAlias(String alias) {
    return $SettingsTable(attachedDatabase, alias);
  }
}

class SettingRow extends DataClass implements Insertable<SettingRow> {
  final String key;
  final String value;
  const SettingRow({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  SettingsCompanion toCompanion(bool nullToAbsent) {
    return SettingsCompanion(key: Value(key), value: Value(value));
  }

  factory SettingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SettingRow(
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

  SettingRow copyWith({String? key, String? value}) =>
      SettingRow(key: key ?? this.key, value: value ?? this.value);
  SettingRow copyWithCompanion(SettingsCompanion data) {
    return SettingRow(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SettingRow(')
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
      (other is SettingRow &&
          other.key == this.key &&
          other.value == this.value);
}

class SettingsCompanion extends UpdateCompanion<SettingRow> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const SettingsCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SettingsCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<SettingRow> custom({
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

  SettingsCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return SettingsCompanion(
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
    return (StringBuffer('SettingsCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PerfumesTable perfumes = $PerfumesTable(this);
  late final $PerfumeOccasionsTable perfumeOccasions = $PerfumeOccasionsTable(
    this,
  );
  late final $TryItemsTable tryItems = $TryItemsTable(this);
  late final $PerfumeAccordsTable perfumeAccords = $PerfumeAccordsTable(this);
  late final $PerfumeNotesTable perfumeNotes = $PerfumeNotesTable(this);
  late final $BottlesTable bottles = $BottlesTable(this);
  late final $UsageLogsTable usageLogs = $UsageLogsTable(this);
  late final $CalibrationsTable calibrations = $CalibrationsTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SettingsTable settings = $SettingsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    perfumes,
    perfumeOccasions,
    tryItems,
    perfumeAccords,
    perfumeNotes,
    bottles,
    usageLogs,
    calibrations,
    sales,
    settings,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'perfumes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('perfume_occasions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'perfumes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('perfume_accords', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'perfumes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('perfume_notes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'perfumes',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('bottles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bottles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('usage_logs', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bottles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('calibrations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bottles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sales', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$PerfumesTableCreateCompanionBuilder =
    PerfumesCompanion Function({
      Value<int> id,
      required String name,
      required String brand,
      Value<int?> catalogId,
      Value<String?> gender,
      required String brandGroup,
      required DateTime createdAt,
    });
typedef $$PerfumesTableUpdateCompanionBuilder =
    PerfumesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> brand,
      Value<int?> catalogId,
      Value<String?> gender,
      Value<String> brandGroup,
      Value<DateTime> createdAt,
    });

final class $$PerfumesTableReferences
    extends BaseReferences<_$AppDatabase, $PerfumesTable, PerfumeRow> {
  $$PerfumesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PerfumeOccasionsTable, List<PerfumeOccasionRow>>
  _perfumeOccasionsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.perfumeOccasions,
    aliasName: 'perfumes__id__perfume_occasions__perfume_id',
  );

  $$PerfumeOccasionsTableProcessedTableManager get perfumeOccasionsRefs {
    final manager = $$PerfumeOccasionsTableTableManager(
      $_db,
      $_db.perfumeOccasions,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _perfumeOccasionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PerfumeAccordsTable, List<PerfumeAccordRow>>
  _perfumeAccordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.perfumeAccords,
    aliasName: 'perfumes__id__perfume_accords__perfume_id',
  );

  $$PerfumeAccordsTableProcessedTableManager get perfumeAccordsRefs {
    final manager = $$PerfumeAccordsTableTableManager(
      $_db,
      $_db.perfumeAccords,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_perfumeAccordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PerfumeNotesTable, List<PerfumeNoteRow>>
  _perfumeNotesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.perfumeNotes,
    aliasName: 'perfumes__id__perfume_notes__perfume_id',
  );

  $$PerfumeNotesTableProcessedTableManager get perfumeNotesRefs {
    final manager = $$PerfumeNotesTableTableManager(
      $_db,
      $_db.perfumeNotes,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_perfumeNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$BottlesTable, List<BottleRow>> _bottlesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.bottles,
    aliasName: 'perfumes__id__bottles__perfume_id',
  );

  $$BottlesTableProcessedTableManager get bottlesRefs {
    final manager = $$BottlesTableTableManager(
      $_db,
      $_db.bottles,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_bottlesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PerfumesTableFilterComposer
    extends Composer<_$AppDatabase, $PerfumesTable> {
  $$PerfumesTableFilterComposer({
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

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get catalogId => $composableBuilder(
    column: $table.catalogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> perfumeOccasionsRefs(
    Expression<bool> Function($$PerfumeOccasionsTableFilterComposer f) f,
  ) {
    final $$PerfumeOccasionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeOccasions,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeOccasionsTableFilterComposer(
            $db: $db,
            $table: $db.perfumeOccasions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> perfumeAccordsRefs(
    Expression<bool> Function($$PerfumeAccordsTableFilterComposer f) f,
  ) {
    final $$PerfumeAccordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeAccords,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeAccordsTableFilterComposer(
            $db: $db,
            $table: $db.perfumeAccords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> perfumeNotesRefs(
    Expression<bool> Function($$PerfumeNotesTableFilterComposer f) f,
  ) {
    final $$PerfumeNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeNotes,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeNotesTableFilterComposer(
            $db: $db,
            $table: $db.perfumeNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> bottlesRefs(
    Expression<bool> Function($$BottlesTableFilterComposer f) f,
  ) {
    final $$BottlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableFilterComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PerfumesTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfumesTable> {
  $$PerfumesTableOrderingComposer({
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

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get catalogId => $composableBuilder(
    column: $table.catalogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PerfumesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfumesTable> {
  $$PerfumesTableAnnotationComposer({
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

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<int> get catalogId =>
      $composableBuilder(column: $table.catalogId, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> perfumeOccasionsRefs<T extends Object>(
    Expression<T> Function($$PerfumeOccasionsTableAnnotationComposer a) f,
  ) {
    final $$PerfumeOccasionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeOccasions,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeOccasionsTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumeOccasions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> perfumeAccordsRefs<T extends Object>(
    Expression<T> Function($$PerfumeAccordsTableAnnotationComposer a) f,
  ) {
    final $$PerfumeAccordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeAccords,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeAccordsTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumeAccords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> perfumeNotesRefs<T extends Object>(
    Expression<T> Function($$PerfumeNotesTableAnnotationComposer a) f,
  ) {
    final $$PerfumeNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.perfumeNotes,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumeNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumeNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> bottlesRefs<T extends Object>(
    Expression<T> Function($$BottlesTableAnnotationComposer a) f,
  ) {
    final $$BottlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableAnnotationComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PerfumesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfumesTable,
          PerfumeRow,
          $$PerfumesTableFilterComposer,
          $$PerfumesTableOrderingComposer,
          $$PerfumesTableAnnotationComposer,
          $$PerfumesTableCreateCompanionBuilder,
          $$PerfumesTableUpdateCompanionBuilder,
          (PerfumeRow, $$PerfumesTableReferences),
          PerfumeRow,
          PrefetchHooks Function({
            bool perfumeOccasionsRefs,
            bool perfumeAccordsRefs,
            bool perfumeNotesRefs,
            bool bottlesRefs,
          })
        > {
  $$PerfumesTableTableManager(_$AppDatabase db, $PerfumesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfumesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfumesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfumesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<int?> catalogId = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<String> brandGroup = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => PerfumesCompanion(
                id: id,
                name: name,
                brand: brand,
                catalogId: catalogId,
                gender: gender,
                brandGroup: brandGroup,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String brand,
                Value<int?> catalogId = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                required String brandGroup,
                required DateTime createdAt,
              }) => PerfumesCompanion.insert(
                id: id,
                name: name,
                brand: brand,
                catalogId: catalogId,
                gender: gender,
                brandGroup: brandGroup,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PerfumesTable, PerfumeRow>(table),
                  $$PerfumesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                perfumeOccasionsRefs = false,
                perfumeAccordsRefs = false,
                perfumeNotesRefs = false,
                bottlesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (perfumeOccasionsRefs) db.perfumeOccasions,
                    if (perfumeAccordsRefs) db.perfumeAccords,
                    if (perfumeNotesRefs) db.perfumeNotes,
                    if (bottlesRefs) db.bottles,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (perfumeOccasionsRefs)
                        await $_getPrefetchedDataByColumns<
                          PerfumeRow,
                          $PerfumesTable,
                          PerfumeOccasionRow,
                          $PerfumeOccasionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PerfumesTableReferences
                              ._perfumeOccasionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).perfumeOccasionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'perfume_id',
                          typedResults: items,
                        ),
                      if (perfumeAccordsRefs)
                        await $_getPrefetchedDataByColumns<
                          PerfumeRow,
                          $PerfumesTable,
                          PerfumeAccordRow,
                          $PerfumeAccordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PerfumesTableReferences
                              ._perfumeAccordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).perfumeAccordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'perfume_id',
                          typedResults: items,
                        ),
                      if (perfumeNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          PerfumeRow,
                          $PerfumesTable,
                          PerfumeNoteRow,
                          $PerfumeNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PerfumesTableReferences
                              ._perfumeNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).perfumeNotesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'perfume_id',
                          typedResults: items,
                        ),
                      if (bottlesRefs)
                        await $_getPrefetchedDataByColumns<
                          PerfumeRow,
                          $PerfumesTable,
                          BottleRow,
                          $BottlesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PerfumesTableReferences
                              ._bottlesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).bottlesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'perfume_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PerfumesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfumesTable,
      PerfumeRow,
      $$PerfumesTableFilterComposer,
      $$PerfumesTableOrderingComposer,
      $$PerfumesTableAnnotationComposer,
      $$PerfumesTableCreateCompanionBuilder,
      $$PerfumesTableUpdateCompanionBuilder,
      (PerfumeRow, $$PerfumesTableReferences),
      PerfumeRow,
      PrefetchHooks Function({
        bool perfumeOccasionsRefs,
        bool perfumeAccordsRefs,
        bool perfumeNotesRefs,
        bool bottlesRefs,
      })
    >;
typedef $$PerfumeOccasionsTableCreateCompanionBuilder =
    PerfumeOccasionsCompanion Function({
      required int perfumeId,
      required String occasion,
      Value<int> rowid,
    });
typedef $$PerfumeOccasionsTableUpdateCompanionBuilder =
    PerfumeOccasionsCompanion Function({
      Value<int> perfumeId,
      Value<String> occasion,
      Value<int> rowid,
    });

final class $$PerfumeOccasionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PerfumeOccasionsTable,
          PerfumeOccasionRow
        > {
  $$PerfumeOccasionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PerfumesTable _perfumeIdTable(_$AppDatabase db) =>
      db.perfumes.createAlias('perfume_occasions__perfume_id__perfumes__id');

  $$PerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$PerfumesTableTableManager(
      $_db,
      $_db.perfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PerfumeOccasionsTableFilterComposer
    extends Composer<_$AppDatabase, $PerfumeOccasionsTable> {
  $$PerfumeOccasionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get occasion => $composableBuilder(
    column: $table.occasion,
    builder: (column) => ColumnFilters(column),
  );

  $$PerfumesTableFilterComposer get perfumeId {
    final $$PerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableFilterComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeOccasionsTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfumeOccasionsTable> {
  $$PerfumeOccasionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get occasion => $composableBuilder(
    column: $table.occasion,
    builder: (column) => ColumnOrderings(column),
  );

  $$PerfumesTableOrderingComposer get perfumeId {
    final $$PerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeOccasionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfumeOccasionsTable> {
  $$PerfumeOccasionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get occasion =>
      $composableBuilder(column: $table.occasion, builder: (column) => column);

  $$PerfumesTableAnnotationComposer get perfumeId {
    final $$PerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeOccasionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfumeOccasionsTable,
          PerfumeOccasionRow,
          $$PerfumeOccasionsTableFilterComposer,
          $$PerfumeOccasionsTableOrderingComposer,
          $$PerfumeOccasionsTableAnnotationComposer,
          $$PerfumeOccasionsTableCreateCompanionBuilder,
          $$PerfumeOccasionsTableUpdateCompanionBuilder,
          (PerfumeOccasionRow, $$PerfumeOccasionsTableReferences),
          PerfumeOccasionRow,
          PrefetchHooks Function({bool perfumeId})
        > {
  $$PerfumeOccasionsTableTableManager(
    _$AppDatabase db,
    $PerfumeOccasionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfumeOccasionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfumeOccasionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfumeOccasionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> perfumeId = const Value.absent(),
                Value<String> occasion = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerfumeOccasionsCompanion(
                perfumeId: perfumeId,
                occasion: occasion,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int perfumeId,
                required String occasion,
                Value<int> rowid = const Value.absent(),
              }) => PerfumeOccasionsCompanion.insert(
                perfumeId: perfumeId,
                occasion: occasion,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PerfumeOccasionsTable, PerfumeOccasionRow>(
                    table,
                  ),
                  $$PerfumeOccasionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({perfumeId = false}) {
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
                    if (perfumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.perfumeId,
                                referencedTable:
                                    $$PerfumeOccasionsTableReferences
                                        ._perfumeIdTable(db),
                                referencedColumn:
                                    $$PerfumeOccasionsTableReferences
                                        ._perfumeIdTable(db)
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

typedef $$PerfumeOccasionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfumeOccasionsTable,
      PerfumeOccasionRow,
      $$PerfumeOccasionsTableFilterComposer,
      $$PerfumeOccasionsTableOrderingComposer,
      $$PerfumeOccasionsTableAnnotationComposer,
      $$PerfumeOccasionsTableCreateCompanionBuilder,
      $$PerfumeOccasionsTableUpdateCompanionBuilder,
      (PerfumeOccasionRow, $$PerfumeOccasionsTableReferences),
      PerfumeOccasionRow,
      PrefetchHooks Function({bool perfumeId})
    >;
typedef $$TryItemsTableCreateCompanionBuilder =
    TryItemsCompanion Function({
      Value<int> id,
      required int catalogId,
      required DateTime addedAt,
      Value<String?> verdict,
      Value<String?> note,
      Value<DateTime?> triedAt,
      Value<DateTime?> boughtAt,
    });
typedef $$TryItemsTableUpdateCompanionBuilder =
    TryItemsCompanion Function({
      Value<int> id,
      Value<int> catalogId,
      Value<DateTime> addedAt,
      Value<String?> verdict,
      Value<String?> note,
      Value<DateTime?> triedAt,
      Value<DateTime?> boughtAt,
    });

class $$TryItemsTableFilterComposer
    extends Composer<_$AppDatabase, $TryItemsTable> {
  $$TryItemsTableFilterComposer({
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

  ColumnFilters<int> get catalogId => $composableBuilder(
    column: $table.catalogId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get triedAt => $composableBuilder(
    column: $table.triedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get boughtAt => $composableBuilder(
    column: $table.boughtAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TryItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $TryItemsTable> {
  $$TryItemsTableOrderingComposer({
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

  ColumnOrderings<int> get catalogId => $composableBuilder(
    column: $table.catalogId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
    column: $table.addedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verdict => $composableBuilder(
    column: $table.verdict,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get triedAt => $composableBuilder(
    column: $table.triedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get boughtAt => $composableBuilder(
    column: $table.boughtAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TryItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TryItemsTable> {
  $$TryItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get catalogId =>
      $composableBuilder(column: $table.catalogId, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<String> get verdict =>
      $composableBuilder(column: $table.verdict, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get triedAt =>
      $composableBuilder(column: $table.triedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get boughtAt =>
      $composableBuilder(column: $table.boughtAt, builder: (column) => column);
}

class $$TryItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TryItemsTable,
          TryItemRow,
          $$TryItemsTableFilterComposer,
          $$TryItemsTableOrderingComposer,
          $$TryItemsTableAnnotationComposer,
          $$TryItemsTableCreateCompanionBuilder,
          $$TryItemsTableUpdateCompanionBuilder,
          (
            TryItemRow,
            BaseReferences<_$AppDatabase, $TryItemsTable, TryItemRow>,
          ),
          TryItemRow,
          PrefetchHooks Function()
        > {
  $$TryItemsTableTableManager(_$AppDatabase db, $TryItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TryItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TryItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TryItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> catalogId = const Value.absent(),
                Value<DateTime> addedAt = const Value.absent(),
                Value<String?> verdict = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> triedAt = const Value.absent(),
                Value<DateTime?> boughtAt = const Value.absent(),
              }) => TryItemsCompanion(
                id: id,
                catalogId: catalogId,
                addedAt: addedAt,
                verdict: verdict,
                note: note,
                triedAt: triedAt,
                boughtAt: boughtAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int catalogId,
                required DateTime addedAt,
                Value<String?> verdict = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> triedAt = const Value.absent(),
                Value<DateTime?> boughtAt = const Value.absent(),
              }) => TryItemsCompanion.insert(
                id: id,
                catalogId: catalogId,
                addedAt: addedAt,
                verdict: verdict,
                note: note,
                triedAt: triedAt,
                boughtAt: boughtAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TryItemsTable, TryItemRow>(table),
                  BaseReferences<_$AppDatabase, $TryItemsTable, TryItemRow>(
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

typedef $$TryItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TryItemsTable,
      TryItemRow,
      $$TryItemsTableFilterComposer,
      $$TryItemsTableOrderingComposer,
      $$TryItemsTableAnnotationComposer,
      $$TryItemsTableCreateCompanionBuilder,
      $$TryItemsTableUpdateCompanionBuilder,
      (TryItemRow, BaseReferences<_$AppDatabase, $TryItemsTable, TryItemRow>),
      TryItemRow,
      PrefetchHooks Function()
    >;
typedef $$PerfumeAccordsTableCreateCompanionBuilder =
    PerfumeAccordsCompanion Function({
      required int perfumeId,
      required String accord,
      required double weight,
      Value<int> rowid,
    });
typedef $$PerfumeAccordsTableUpdateCompanionBuilder =
    PerfumeAccordsCompanion Function({
      Value<int> perfumeId,
      Value<String> accord,
      Value<double> weight,
      Value<int> rowid,
    });

final class $$PerfumeAccordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PerfumeAccordsTable, PerfumeAccordRow> {
  $$PerfumeAccordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PerfumesTable _perfumeIdTable(_$AppDatabase db) =>
      db.perfumes.createAlias('perfume_accords__perfume_id__perfumes__id');

  $$PerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$PerfumesTableTableManager(
      $_db,
      $_db.perfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PerfumeAccordsTableFilterComposer
    extends Composer<_$AppDatabase, $PerfumeAccordsTable> {
  $$PerfumeAccordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get accord => $composableBuilder(
    column: $table.accord,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnFilters(column),
  );

  $$PerfumesTableFilterComposer get perfumeId {
    final $$PerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableFilterComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeAccordsTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfumeAccordsTable> {
  $$PerfumeAccordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get accord => $composableBuilder(
    column: $table.accord,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weight => $composableBuilder(
    column: $table.weight,
    builder: (column) => ColumnOrderings(column),
  );

  $$PerfumesTableOrderingComposer get perfumeId {
    final $$PerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeAccordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfumeAccordsTable> {
  $$PerfumeAccordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get accord =>
      $composableBuilder(column: $table.accord, builder: (column) => column);

  GeneratedColumn<double> get weight =>
      $composableBuilder(column: $table.weight, builder: (column) => column);

  $$PerfumesTableAnnotationComposer get perfumeId {
    final $$PerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeAccordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfumeAccordsTable,
          PerfumeAccordRow,
          $$PerfumeAccordsTableFilterComposer,
          $$PerfumeAccordsTableOrderingComposer,
          $$PerfumeAccordsTableAnnotationComposer,
          $$PerfumeAccordsTableCreateCompanionBuilder,
          $$PerfumeAccordsTableUpdateCompanionBuilder,
          (PerfumeAccordRow, $$PerfumeAccordsTableReferences),
          PerfumeAccordRow,
          PrefetchHooks Function({bool perfumeId})
        > {
  $$PerfumeAccordsTableTableManager(
    _$AppDatabase db,
    $PerfumeAccordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfumeAccordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfumeAccordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfumeAccordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> perfumeId = const Value.absent(),
                Value<String> accord = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerfumeAccordsCompanion(
                perfumeId: perfumeId,
                accord: accord,
                weight: weight,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int perfumeId,
                required String accord,
                required double weight,
                Value<int> rowid = const Value.absent(),
              }) => PerfumeAccordsCompanion.insert(
                perfumeId: perfumeId,
                accord: accord,
                weight: weight,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PerfumeAccordsTable, PerfumeAccordRow>(table),
                  $$PerfumeAccordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({perfumeId = false}) {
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
                    if (perfumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.perfumeId,
                                referencedTable: $$PerfumeAccordsTableReferences
                                    ._perfumeIdTable(db),
                                referencedColumn:
                                    $$PerfumeAccordsTableReferences
                                        ._perfumeIdTable(db)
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

typedef $$PerfumeAccordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfumeAccordsTable,
      PerfumeAccordRow,
      $$PerfumeAccordsTableFilterComposer,
      $$PerfumeAccordsTableOrderingComposer,
      $$PerfumeAccordsTableAnnotationComposer,
      $$PerfumeAccordsTableCreateCompanionBuilder,
      $$PerfumeAccordsTableUpdateCompanionBuilder,
      (PerfumeAccordRow, $$PerfumeAccordsTableReferences),
      PerfumeAccordRow,
      PrefetchHooks Function({bool perfumeId})
    >;
typedef $$PerfumeNotesTableCreateCompanionBuilder =
    PerfumeNotesCompanion Function({
      required int perfumeId,
      required String note,
      required String layer,
      Value<int> rowid,
    });
typedef $$PerfumeNotesTableUpdateCompanionBuilder =
    PerfumeNotesCompanion Function({
      Value<int> perfumeId,
      Value<String> note,
      Value<String> layer,
      Value<int> rowid,
    });

final class $$PerfumeNotesTableReferences
    extends BaseReferences<_$AppDatabase, $PerfumeNotesTable, PerfumeNoteRow> {
  $$PerfumeNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PerfumesTable _perfumeIdTable(_$AppDatabase db) =>
      db.perfumes.createAlias('perfume_notes__perfume_id__perfumes__id');

  $$PerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$PerfumesTableTableManager(
      $_db,
      $_db.perfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PerfumeNotesTableFilterComposer
    extends Composer<_$AppDatabase, $PerfumeNotesTable> {
  $$PerfumeNotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get layer => $composableBuilder(
    column: $table.layer,
    builder: (column) => ColumnFilters(column),
  );

  $$PerfumesTableFilterComposer get perfumeId {
    final $$PerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableFilterComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeNotesTableOrderingComposer
    extends Composer<_$AppDatabase, $PerfumeNotesTable> {
  $$PerfumeNotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get layer => $composableBuilder(
    column: $table.layer,
    builder: (column) => ColumnOrderings(column),
  );

  $$PerfumesTableOrderingComposer get perfumeId {
    final $$PerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeNotesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PerfumeNotesTable> {
  $$PerfumeNotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<String> get layer =>
      $composableBuilder(column: $table.layer, builder: (column) => column);

  $$PerfumesTableAnnotationComposer get perfumeId {
    final $$PerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PerfumeNotesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PerfumeNotesTable,
          PerfumeNoteRow,
          $$PerfumeNotesTableFilterComposer,
          $$PerfumeNotesTableOrderingComposer,
          $$PerfumeNotesTableAnnotationComposer,
          $$PerfumeNotesTableCreateCompanionBuilder,
          $$PerfumeNotesTableUpdateCompanionBuilder,
          (PerfumeNoteRow, $$PerfumeNotesTableReferences),
          PerfumeNoteRow,
          PrefetchHooks Function({bool perfumeId})
        > {
  $$PerfumeNotesTableTableManager(_$AppDatabase db, $PerfumeNotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PerfumeNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PerfumeNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PerfumeNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> perfumeId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> layer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PerfumeNotesCompanion(
                perfumeId: perfumeId,
                note: note,
                layer: layer,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required int perfumeId,
                required String note,
                required String layer,
                Value<int> rowid = const Value.absent(),
              }) => PerfumeNotesCompanion.insert(
                perfumeId: perfumeId,
                note: note,
                layer: layer,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PerfumeNotesTable, PerfumeNoteRow>(table),
                  $$PerfumeNotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({perfumeId = false}) {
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
                    if (perfumeId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.perfumeId,
                                referencedTable: $$PerfumeNotesTableReferences
                                    ._perfumeIdTable(db),
                                referencedColumn: $$PerfumeNotesTableReferences
                                    ._perfumeIdTable(db)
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

typedef $$PerfumeNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PerfumeNotesTable,
      PerfumeNoteRow,
      $$PerfumeNotesTableFilterComposer,
      $$PerfumeNotesTableOrderingComposer,
      $$PerfumeNotesTableAnnotationComposer,
      $$PerfumeNotesTableCreateCompanionBuilder,
      $$PerfumeNotesTableUpdateCompanionBuilder,
      (PerfumeNoteRow, $$PerfumeNotesTableReferences),
      PerfumeNoteRow,
      PrefetchHooks Function({bool perfumeId})
    >;
typedef $$BottlesTableCreateCompanionBuilder =
    BottlesCompanion Function({
      Value<int> id,
      required int perfumeId,
      required double sizeMl,
      required double initialMl,
      Value<double> mlPerSpray,
      required DateTime startedAt,
      Value<String> status,
      Value<int?> purchasePrice,
      Value<DateTime?> purchaseDate,
      Value<String?> store,
      Value<DateTime?> ignoredUntil,
      Value<String> kind,
    });
typedef $$BottlesTableUpdateCompanionBuilder =
    BottlesCompanion Function({
      Value<int> id,
      Value<int> perfumeId,
      Value<double> sizeMl,
      Value<double> initialMl,
      Value<double> mlPerSpray,
      Value<DateTime> startedAt,
      Value<String> status,
      Value<int?> purchasePrice,
      Value<DateTime?> purchaseDate,
      Value<String?> store,
      Value<DateTime?> ignoredUntil,
      Value<String> kind,
    });

final class $$BottlesTableReferences
    extends BaseReferences<_$AppDatabase, $BottlesTable, BottleRow> {
  $$BottlesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PerfumesTable _perfumeIdTable(_$AppDatabase db) =>
      db.perfumes.createAlias('bottles__perfume_id__perfumes__id');

  $$PerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$PerfumesTableTableManager(
      $_db,
      $_db.perfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$UsageLogsTable, List<UsageLogRow>>
  _usageLogsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.usageLogs,
    aliasName: 'bottles__id__usage_logs__bottle_id',
  );

  $$UsageLogsTableProcessedTableManager get usageLogsRefs {
    final manager = $$UsageLogsTableTableManager(
      $_db,
      $_db.usageLogs,
    ).filter((f) => f.bottleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_usageLogsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CalibrationsTable, List<CalibrationRow>>
  _calibrationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.calibrations,
    aliasName: 'bottles__id__calibrations__bottle_id',
  );

  $$CalibrationsTableProcessedTableManager get calibrationsRefs {
    final manager = $$CalibrationsTableTableManager(
      $_db,
      $_db.calibrations,
    ).filter((f) => f.bottleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_calibrationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SalesTable, List<SaleRow>> _salesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sales,
    aliasName: 'bottles__id__sales__bottle_id',
  );

  $$SalesTableProcessedTableManager get salesRefs {
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.bottleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BottlesTableFilterComposer
    extends Composer<_$AppDatabase, $BottlesTable> {
  $$BottlesTableFilterComposer({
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

  ColumnFilters<double> get sizeMl => $composableBuilder(
    column: $table.sizeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get initialMl => $composableBuilder(
    column: $table.initialMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get mlPerSpray => $composableBuilder(
    column: $table.mlPerSpray,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get store => $composableBuilder(
    column: $table.store,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get ignoredUntil => $composableBuilder(
    column: $table.ignoredUntil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnFilters(column),
  );

  $$PerfumesTableFilterComposer get perfumeId {
    final $$PerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableFilterComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> usageLogsRefs(
    Expression<bool> Function($$UsageLogsTableFilterComposer f) f,
  ) {
    final $$UsageLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.usageLogs,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsageLogsTableFilterComposer(
            $db: $db,
            $table: $db.usageLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> calibrationsRefs(
    Expression<bool> Function($$CalibrationsTableFilterComposer f) f,
  ) {
    final $$CalibrationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrations,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationsTableFilterComposer(
            $db: $db,
            $table: $db.calibrations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> salesRefs(
    Expression<bool> Function($$SalesTableFilterComposer f) f,
  ) {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BottlesTableOrderingComposer
    extends Composer<_$AppDatabase, $BottlesTable> {
  $$BottlesTableOrderingComposer({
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

  ColumnOrderings<double> get sizeMl => $composableBuilder(
    column: $table.sizeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get initialMl => $composableBuilder(
    column: $table.initialMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get mlPerSpray => $composableBuilder(
    column: $table.mlPerSpray,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get store => $composableBuilder(
    column: $table.store,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get ignoredUntil => $composableBuilder(
    column: $table.ignoredUntil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kind => $composableBuilder(
    column: $table.kind,
    builder: (column) => ColumnOrderings(column),
  );

  $$PerfumesTableOrderingComposer get perfumeId {
    final $$PerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BottlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $BottlesTable> {
  $$BottlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get sizeMl =>
      $composableBuilder(column: $table.sizeMl, builder: (column) => column);

  GeneratedColumn<double> get initialMl =>
      $composableBuilder(column: $table.initialMl, builder: (column) => column);

  GeneratedColumn<double> get mlPerSpray => $composableBuilder(
    column: $table.mlPerSpray,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get purchasePrice => $composableBuilder(
    column: $table.purchasePrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get store =>
      $composableBuilder(column: $table.store, builder: (column) => column);

  GeneratedColumn<DateTime> get ignoredUntil => $composableBuilder(
    column: $table.ignoredUntil,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  $$PerfumesTableAnnotationComposer get perfumeId {
    final $$PerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.perfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.perfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> usageLogsRefs<T extends Object>(
    Expression<T> Function($$UsageLogsTableAnnotationComposer a) f,
  ) {
    final $$UsageLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.usageLogs,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$UsageLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.usageLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> calibrationsRefs<T extends Object>(
    Expression<T> Function($$CalibrationsTableAnnotationComposer a) f,
  ) {
    final $$CalibrationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.calibrations,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CalibrationsTableAnnotationComposer(
            $db: $db,
            $table: $db.calibrations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> salesRefs<T extends Object>(
    Expression<T> Function($$SalesTableAnnotationComposer a) f,
  ) {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.bottleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BottlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BottlesTable,
          BottleRow,
          $$BottlesTableFilterComposer,
          $$BottlesTableOrderingComposer,
          $$BottlesTableAnnotationComposer,
          $$BottlesTableCreateCompanionBuilder,
          $$BottlesTableUpdateCompanionBuilder,
          (BottleRow, $$BottlesTableReferences),
          BottleRow,
          PrefetchHooks Function({
            bool perfumeId,
            bool usageLogsRefs,
            bool calibrationsRefs,
            bool salesRefs,
          })
        > {
  $$BottlesTableTableManager(_$AppDatabase db, $BottlesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BottlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BottlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BottlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> perfumeId = const Value.absent(),
                Value<double> sizeMl = const Value.absent(),
                Value<double> initialMl = const Value.absent(),
                Value<double> mlPerSpray = const Value.absent(),
                Value<DateTime> startedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> purchasePrice = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<String?> store = const Value.absent(),
                Value<DateTime?> ignoredUntil = const Value.absent(),
                Value<String> kind = const Value.absent(),
              }) => BottlesCompanion(
                id: id,
                perfumeId: perfumeId,
                sizeMl: sizeMl,
                initialMl: initialMl,
                mlPerSpray: mlPerSpray,
                startedAt: startedAt,
                status: status,
                purchasePrice: purchasePrice,
                purchaseDate: purchaseDate,
                store: store,
                ignoredUntil: ignoredUntil,
                kind: kind,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int perfumeId,
                required double sizeMl,
                required double initialMl,
                Value<double> mlPerSpray = const Value.absent(),
                required DateTime startedAt,
                Value<String> status = const Value.absent(),
                Value<int?> purchasePrice = const Value.absent(),
                Value<DateTime?> purchaseDate = const Value.absent(),
                Value<String?> store = const Value.absent(),
                Value<DateTime?> ignoredUntil = const Value.absent(),
                Value<String> kind = const Value.absent(),
              }) => BottlesCompanion.insert(
                id: id,
                perfumeId: perfumeId,
                sizeMl: sizeMl,
                initialMl: initialMl,
                mlPerSpray: mlPerSpray,
                startedAt: startedAt,
                status: status,
                purchasePrice: purchasePrice,
                purchaseDate: purchaseDate,
                store: store,
                ignoredUntil: ignoredUntil,
                kind: kind,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BottlesTable, BottleRow>(table),
                  $$BottlesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                perfumeId = false,
                usageLogsRefs = false,
                calibrationsRefs = false,
                salesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (usageLogsRefs) db.usageLogs,
                    if (calibrationsRefs) db.calibrations,
                    if (salesRefs) db.sales,
                  ],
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
                        if (perfumeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.perfumeId,
                                    referencedTable: $$BottlesTableReferences
                                        ._perfumeIdTable(db),
                                    referencedColumn: $$BottlesTableReferences
                                        ._perfumeIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (usageLogsRefs)
                        await $_getPrefetchedDataByColumns<
                          BottleRow,
                          $BottlesTable,
                          UsageLogRow,
                          $UsageLogsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BottlesTableReferences
                              ._usageLogsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BottlesTableReferences(
                                db,
                                table,
                                p0,
                              ).usageLogsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bottle_id',
                          typedResults: items,
                        ),
                      if (calibrationsRefs)
                        await $_getPrefetchedDataByColumns<
                          BottleRow,
                          $BottlesTable,
                          CalibrationRow,
                          $CalibrationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$BottlesTableReferences
                              ._calibrationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BottlesTableReferences(
                                db,
                                table,
                                p0,
                              ).calibrationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bottle_id',
                          typedResults: items,
                        ),
                      if (salesRefs)
                        await $_getPrefetchedDataByColumns<
                          BottleRow,
                          $BottlesTable,
                          SaleRow,
                          $SalesTable
                        >(
                          currentTable: table,
                          referencedTable: $$BottlesTableReferences
                              ._salesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BottlesTableReferences(db, table, p0).salesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'bottle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BottlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BottlesTable,
      BottleRow,
      $$BottlesTableFilterComposer,
      $$BottlesTableOrderingComposer,
      $$BottlesTableAnnotationComposer,
      $$BottlesTableCreateCompanionBuilder,
      $$BottlesTableUpdateCompanionBuilder,
      (BottleRow, $$BottlesTableReferences),
      BottleRow,
      PrefetchHooks Function({
        bool perfumeId,
        bool usageLogsRefs,
        bool calibrationsRefs,
        bool salesRefs,
      })
    >;
typedef $$UsageLogsTableCreateCompanionBuilder =
    UsageLogsCompanion Function({
      Value<int> id,
      required int bottleId,
      required int sprays,
      required double ml,
      required DateTime usedAt,
    });
typedef $$UsageLogsTableUpdateCompanionBuilder =
    UsageLogsCompanion Function({
      Value<int> id,
      Value<int> bottleId,
      Value<int> sprays,
      Value<double> ml,
      Value<DateTime> usedAt,
    });

final class $$UsageLogsTableReferences
    extends BaseReferences<_$AppDatabase, $UsageLogsTable, UsageLogRow> {
  $$UsageLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BottlesTable _bottleIdTable(_$AppDatabase db) =>
      db.bottles.createAlias('usage_logs__bottle_id__bottles__id');

  $$BottlesTableProcessedTableManager get bottleId {
    final $_column = $_itemColumn<int>('bottle_id')!;

    final manager = $$BottlesTableTableManager(
      $_db,
      $_db.bottles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bottleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$UsageLogsTableFilterComposer
    extends Composer<_$AppDatabase, $UsageLogsTable> {
  $$UsageLogsTableFilterComposer({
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

  ColumnFilters<int> get sprays => $composableBuilder(
    column: $table.sprays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get usedAt => $composableBuilder(
    column: $table.usedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BottlesTableFilterComposer get bottleId {
    final $$BottlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableFilterComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsageLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $UsageLogsTable> {
  $$UsageLogsTableOrderingComposer({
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

  ColumnOrderings<int> get sprays => $composableBuilder(
    column: $table.sprays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ml => $composableBuilder(
    column: $table.ml,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get usedAt => $composableBuilder(
    column: $table.usedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BottlesTableOrderingComposer get bottleId {
    final $$BottlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableOrderingComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsageLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsageLogsTable> {
  $$UsageLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get sprays =>
      $composableBuilder(column: $table.sprays, builder: (column) => column);

  GeneratedColumn<double> get ml =>
      $composableBuilder(column: $table.ml, builder: (column) => column);

  GeneratedColumn<DateTime> get usedAt =>
      $composableBuilder(column: $table.usedAt, builder: (column) => column);

  $$BottlesTableAnnotationComposer get bottleId {
    final $$BottlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableAnnotationComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UsageLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsageLogsTable,
          UsageLogRow,
          $$UsageLogsTableFilterComposer,
          $$UsageLogsTableOrderingComposer,
          $$UsageLogsTableAnnotationComposer,
          $$UsageLogsTableCreateCompanionBuilder,
          $$UsageLogsTableUpdateCompanionBuilder,
          (UsageLogRow, $$UsageLogsTableReferences),
          UsageLogRow,
          PrefetchHooks Function({bool bottleId})
        > {
  $$UsageLogsTableTableManager(_$AppDatabase db, $UsageLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsageLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsageLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsageLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bottleId = const Value.absent(),
                Value<int> sprays = const Value.absent(),
                Value<double> ml = const Value.absent(),
                Value<DateTime> usedAt = const Value.absent(),
              }) => UsageLogsCompanion(
                id: id,
                bottleId: bottleId,
                sprays: sprays,
                ml: ml,
                usedAt: usedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bottleId,
                required int sprays,
                required double ml,
                required DateTime usedAt,
              }) => UsageLogsCompanion.insert(
                id: id,
                bottleId: bottleId,
                sprays: sprays,
                ml: ml,
                usedAt: usedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsageLogsTable, UsageLogRow>(table),
                  $$UsageLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bottleId = false}) {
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
                    if (bottleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bottleId,
                                referencedTable: $$UsageLogsTableReferences
                                    ._bottleIdTable(db),
                                referencedColumn: $$UsageLogsTableReferences
                                    ._bottleIdTable(db)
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

typedef $$UsageLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsageLogsTable,
      UsageLogRow,
      $$UsageLogsTableFilterComposer,
      $$UsageLogsTableOrderingComposer,
      $$UsageLogsTableAnnotationComposer,
      $$UsageLogsTableCreateCompanionBuilder,
      $$UsageLogsTableUpdateCompanionBuilder,
      (UsageLogRow, $$UsageLogsTableReferences),
      UsageLogRow,
      PrefetchHooks Function({bool bottleId})
    >;
typedef $$CalibrationsTableCreateCompanionBuilder =
    CalibrationsCompanion Function({
      Value<int> id,
      required int bottleId,
      required double measuredMl,
      required double mlPerSprayAfter,
      required DateTime at,
    });
typedef $$CalibrationsTableUpdateCompanionBuilder =
    CalibrationsCompanion Function({
      Value<int> id,
      Value<int> bottleId,
      Value<double> measuredMl,
      Value<double> mlPerSprayAfter,
      Value<DateTime> at,
    });

final class $$CalibrationsTableReferences
    extends BaseReferences<_$AppDatabase, $CalibrationsTable, CalibrationRow> {
  $$CalibrationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BottlesTable _bottleIdTable(_$AppDatabase db) =>
      db.bottles.createAlias('calibrations__bottle_id__bottles__id');

  $$BottlesTableProcessedTableManager get bottleId {
    final $_column = $_itemColumn<int>('bottle_id')!;

    final manager = $$BottlesTableTableManager(
      $_db,
      $_db.bottles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bottleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CalibrationsTableFilterComposer
    extends Composer<_$AppDatabase, $CalibrationsTable> {
  $$CalibrationsTableFilterComposer({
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

  ColumnFilters<double> get measuredMl => $composableBuilder(
    column: $table.measuredMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get mlPerSprayAfter => $composableBuilder(
    column: $table.mlPerSprayAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnFilters(column),
  );

  $$BottlesTableFilterComposer get bottleId {
    final $$BottlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableFilterComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationsTableOrderingComposer
    extends Composer<_$AppDatabase, $CalibrationsTable> {
  $$CalibrationsTableOrderingComposer({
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

  ColumnOrderings<double> get measuredMl => $composableBuilder(
    column: $table.measuredMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get mlPerSprayAfter => $composableBuilder(
    column: $table.mlPerSprayAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get at => $composableBuilder(
    column: $table.at,
    builder: (column) => ColumnOrderings(column),
  );

  $$BottlesTableOrderingComposer get bottleId {
    final $$BottlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableOrderingComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CalibrationsTable> {
  $$CalibrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get measuredMl => $composableBuilder(
    column: $table.measuredMl,
    builder: (column) => column,
  );

  GeneratedColumn<double> get mlPerSprayAfter => $composableBuilder(
    column: $table.mlPerSprayAfter,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get at =>
      $composableBuilder(column: $table.at, builder: (column) => column);

  $$BottlesTableAnnotationComposer get bottleId {
    final $$BottlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableAnnotationComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CalibrationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CalibrationsTable,
          CalibrationRow,
          $$CalibrationsTableFilterComposer,
          $$CalibrationsTableOrderingComposer,
          $$CalibrationsTableAnnotationComposer,
          $$CalibrationsTableCreateCompanionBuilder,
          $$CalibrationsTableUpdateCompanionBuilder,
          (CalibrationRow, $$CalibrationsTableReferences),
          CalibrationRow,
          PrefetchHooks Function({bool bottleId})
        > {
  $$CalibrationsTableTableManager(_$AppDatabase db, $CalibrationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CalibrationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CalibrationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CalibrationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bottleId = const Value.absent(),
                Value<double> measuredMl = const Value.absent(),
                Value<double> mlPerSprayAfter = const Value.absent(),
                Value<DateTime> at = const Value.absent(),
              }) => CalibrationsCompanion(
                id: id,
                bottleId: bottleId,
                measuredMl: measuredMl,
                mlPerSprayAfter: mlPerSprayAfter,
                at: at,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bottleId,
                required double measuredMl,
                required double mlPerSprayAfter,
                required DateTime at,
              }) => CalibrationsCompanion.insert(
                id: id,
                bottleId: bottleId,
                measuredMl: measuredMl,
                mlPerSprayAfter: mlPerSprayAfter,
                at: at,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CalibrationsTable, CalibrationRow>(table),
                  $$CalibrationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bottleId = false}) {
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
                    if (bottleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bottleId,
                                referencedTable: $$CalibrationsTableReferences
                                    ._bottleIdTable(db),
                                referencedColumn: $$CalibrationsTableReferences
                                    ._bottleIdTable(db)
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

typedef $$CalibrationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CalibrationsTable,
      CalibrationRow,
      $$CalibrationsTableFilterComposer,
      $$CalibrationsTableOrderingComposer,
      $$CalibrationsTableAnnotationComposer,
      $$CalibrationsTableCreateCompanionBuilder,
      $$CalibrationsTableUpdateCompanionBuilder,
      (CalibrationRow, $$CalibrationsTableReferences),
      CalibrationRow,
      PrefetchHooks Function({bool bottleId})
    >;
typedef $$SalesTableCreateCompanionBuilder =
    SalesCompanion Function({
      Value<int> id,
      required int bottleId,
      required int price,
      required DateTime soldAt,
      required double remainingMlAtSale,
      Value<String?> note,
    });
typedef $$SalesTableUpdateCompanionBuilder =
    SalesCompanion Function({
      Value<int> id,
      Value<int> bottleId,
      Value<int> price,
      Value<DateTime> soldAt,
      Value<double> remainingMlAtSale,
      Value<String?> note,
    });

final class $$SalesTableReferences
    extends BaseReferences<_$AppDatabase, $SalesTable, SaleRow> {
  $$SalesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BottlesTable _bottleIdTable(_$AppDatabase db) =>
      db.bottles.createAlias('sales__bottle_id__bottles__id');

  $$BottlesTableProcessedTableManager get bottleId {
    final $_column = $_itemColumn<int>('bottle_id')!;

    final manager = $$BottlesTableTableManager(
      $_db,
      $_db.bottles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bottleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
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

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get remainingMlAtSale => $composableBuilder(
    column: $table.remainingMlAtSale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$BottlesTableFilterComposer get bottleId {
    final $$BottlesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableFilterComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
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

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get soldAt => $composableBuilder(
    column: $table.soldAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get remainingMlAtSale => $composableBuilder(
    column: $table.remainingMlAtSale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$BottlesTableOrderingComposer get bottleId {
    final $$BottlesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableOrderingComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<DateTime> get soldAt =>
      $composableBuilder(column: $table.soldAt, builder: (column) => column);

  GeneratedColumn<double> get remainingMlAtSale => $composableBuilder(
    column: $table.remainingMlAtSale,
    builder: (column) => column,
  );

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$BottlesTableAnnotationComposer get bottleId {
    final $$BottlesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bottleId,
      referencedTable: $db.bottles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BottlesTableAnnotationComposer(
            $db: $db,
            $table: $db.bottles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          SaleRow,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (SaleRow, $$SalesTableReferences),
          SaleRow,
          PrefetchHooks Function({bool bottleId})
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> bottleId = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<DateTime> soldAt = const Value.absent(),
                Value<double> remainingMlAtSale = const Value.absent(),
                Value<String?> note = const Value.absent(),
              }) => SalesCompanion(
                id: id,
                bottleId: bottleId,
                price: price,
                soldAt: soldAt,
                remainingMlAtSale: remainingMlAtSale,
                note: note,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int bottleId,
                required int price,
                required DateTime soldAt,
                required double remainingMlAtSale,
                Value<String?> note = const Value.absent(),
              }) => SalesCompanion.insert(
                id: id,
                bottleId: bottleId,
                price: price,
                soldAt: soldAt,
                remainingMlAtSale: remainingMlAtSale,
                note: note,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalesTable, SaleRow>(table),
                  $$SalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({bottleId = false}) {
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
                    if (bottleId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.bottleId,
                                referencedTable: $$SalesTableReferences
                                    ._bottleIdTable(db),
                                referencedColumn: $$SalesTableReferences
                                    ._bottleIdTable(db)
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

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      SaleRow,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (SaleRow, $$SalesTableReferences),
      SaleRow,
      PrefetchHooks Function({bool bottleId})
    >;
typedef $$SettingsTableCreateCompanionBuilder =
    SettingsCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$SettingsTableUpdateCompanionBuilder =
    SettingsCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$SettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableFilterComposer({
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

class $$SettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableOrderingComposer({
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

class $$SettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SettingsTable> {
  $$SettingsTableAnnotationComposer({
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

class $$SettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SettingsTable,
          SettingRow,
          $$SettingsTableFilterComposer,
          $$SettingsTableOrderingComposer,
          $$SettingsTableAnnotationComposer,
          $$SettingsTableCreateCompanionBuilder,
          $$SettingsTableUpdateCompanionBuilder,
          (
            SettingRow,
            BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>,
          ),
          SettingRow,
          PrefetchHooks Function()
        > {
  $$SettingsTableTableManager(_$AppDatabase db, $SettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => SettingsCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SettingsTable, SettingRow>(table),
                  BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>(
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

typedef $$SettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SettingsTable,
      SettingRow,
      $$SettingsTableFilterComposer,
      $$SettingsTableOrderingComposer,
      $$SettingsTableAnnotationComposer,
      $$SettingsTableCreateCompanionBuilder,
      $$SettingsTableUpdateCompanionBuilder,
      (SettingRow, BaseReferences<_$AppDatabase, $SettingsTable, SettingRow>),
      SettingRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PerfumesTableTableManager get perfumes =>
      $$PerfumesTableTableManager(_db, _db.perfumes);
  $$PerfumeOccasionsTableTableManager get perfumeOccasions =>
      $$PerfumeOccasionsTableTableManager(_db, _db.perfumeOccasions);
  $$TryItemsTableTableManager get tryItems =>
      $$TryItemsTableTableManager(_db, _db.tryItems);
  $$PerfumeAccordsTableTableManager get perfumeAccords =>
      $$PerfumeAccordsTableTableManager(_db, _db.perfumeAccords);
  $$PerfumeNotesTableTableManager get perfumeNotes =>
      $$PerfumeNotesTableTableManager(_db, _db.perfumeNotes);
  $$BottlesTableTableManager get bottles =>
      $$BottlesTableTableManager(_db, _db.bottles);
  $$UsageLogsTableTableManager get usageLogs =>
      $$UsageLogsTableTableManager(_db, _db.usageLogs);
  $$CalibrationsTableTableManager get calibrations =>
      $$CalibrationsTableTableManager(_db, _db.calibrations);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SettingsTableTableManager get settings =>
      $$SettingsTableTableManager(_db, _db.settings);
}
