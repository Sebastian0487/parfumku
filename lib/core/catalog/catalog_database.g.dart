// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_database.dart';

// ignore_for_file: type=lint
class $CatalogPerfumesTable extends CatalogPerfumes
    with TableInfo<$CatalogPerfumesTable, CatalogPerfumeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogPerfumesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _countryMeta = const VerificationMeta(
    'country',
  );
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
    'country',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
  static const VerificationMeta _yearMeta = const VerificationMeta('year');
  @override
  late final GeneratedColumn<int> year = GeneratedColumn<int>(
    'year',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingValueMeta = const VerificationMeta(
    'ratingValue',
  );
  @override
  late final GeneratedColumn<double> ratingValue = GeneratedColumn<double>(
    'rating_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingCountMeta = const VerificationMeta(
    'ratingCount',
  );
  @override
  late final GeneratedColumn<int> ratingCount = GeneratedColumn<int>(
    'rating_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _priceIdrMeta = const VerificationMeta(
    'priceIdr',
  );
  @override
  late final GeneratedColumn<int> priceIdr = GeneratedColumn<int>(
    'price_idr',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sizeMlMeta = const VerificationMeta('sizeMl');
  @override
  late final GeneratedColumn<double> sizeMl = GeneratedColumn<double>(
    'size_ml',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longevityMeta = const VerificationMeta(
    'longevity',
  );
  @override
  late final GeneratedColumn<double> longevity = GeneratedColumn<double>(
    'longevity',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sillageMeta = const VerificationMeta(
    'sillage',
  );
  @override
  late final GeneratedColumn<double> sillage = GeneratedColumn<double>(
    'sillage',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonWinterMeta = const VerificationMeta(
    'seasonWinter',
  );
  @override
  late final GeneratedColumn<double> seasonWinter = GeneratedColumn<double>(
    'season_winter',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonSpringMeta = const VerificationMeta(
    'seasonSpring',
  );
  @override
  late final GeneratedColumn<double> seasonSpring = GeneratedColumn<double>(
    'season_spring',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonSummerMeta = const VerificationMeta(
    'seasonSummer',
  );
  @override
  late final GeneratedColumn<double> seasonSummer = GeneratedColumn<double>(
    'season_summer',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _seasonAutumnMeta = const VerificationMeta(
    'seasonAutumn',
  );
  @override
  late final GeneratedColumn<double> seasonAutumn = GeneratedColumn<double>(
    'season_autumn',
    aliasedName,
    true,
    type: DriftSqlType.double,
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
  static const VerificationMeta _isCuratedMeta = const VerificationMeta(
    'isCurated',
  );
  @override
  late final GeneratedColumn<bool> isCurated = GeneratedColumn<bool>(
    'is_curated',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_curated" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isPopularMeta = const VerificationMeta(
    'isPopular',
  );
  @override
  late final GeneratedColumn<bool> isPopular = GeneratedColumn<bool>(
    'is_popular',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_popular" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _accordsInferredMeta = const VerificationMeta(
    'accordsInferred',
  );
  @override
  late final GeneratedColumn<bool> accordsInferred = GeneratedColumn<bool>(
    'accords_inferred',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("accords_inferred" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _popularityScoreMeta = const VerificationMeta(
    'popularityScore',
  );
  @override
  late final GeneratedColumn<double> popularityScore = GeneratedColumn<double>(
    'popularity_score',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _searchKeyMeta = const VerificationMeta(
    'searchKey',
  );
  @override
  late final GeneratedColumn<String> searchKey = GeneratedColumn<String>(
    'search_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    brand,
    country,
    gender,
    year,
    ratingValue,
    ratingCount,
    priceIdr,
    sizeMl,
    longevity,
    sillage,
    seasonWinter,
    seasonSpring,
    seasonSummer,
    seasonAutumn,
    brandGroup,
    isCurated,
    isPopular,
    accordsInferred,
    popularityScore,
    searchKey,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'catalog_perfumes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogPerfumeRow> instance, {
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
    if (data.containsKey('country')) {
      context.handle(
        _countryMeta,
        country.isAcceptableOrUnknown(data['country']!, _countryMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('year')) {
      context.handle(
        _yearMeta,
        year.isAcceptableOrUnknown(data['year']!, _yearMeta),
      );
    }
    if (data.containsKey('rating_value')) {
      context.handle(
        _ratingValueMeta,
        ratingValue.isAcceptableOrUnknown(
          data['rating_value']!,
          _ratingValueMeta,
        ),
      );
    }
    if (data.containsKey('rating_count')) {
      context.handle(
        _ratingCountMeta,
        ratingCount.isAcceptableOrUnknown(
          data['rating_count']!,
          _ratingCountMeta,
        ),
      );
    }
    if (data.containsKey('price_idr')) {
      context.handle(
        _priceIdrMeta,
        priceIdr.isAcceptableOrUnknown(data['price_idr']!, _priceIdrMeta),
      );
    }
    if (data.containsKey('size_ml')) {
      context.handle(
        _sizeMlMeta,
        sizeMl.isAcceptableOrUnknown(data['size_ml']!, _sizeMlMeta),
      );
    }
    if (data.containsKey('longevity')) {
      context.handle(
        _longevityMeta,
        longevity.isAcceptableOrUnknown(data['longevity']!, _longevityMeta),
      );
    }
    if (data.containsKey('sillage')) {
      context.handle(
        _sillageMeta,
        sillage.isAcceptableOrUnknown(data['sillage']!, _sillageMeta),
      );
    }
    if (data.containsKey('season_winter')) {
      context.handle(
        _seasonWinterMeta,
        seasonWinter.isAcceptableOrUnknown(
          data['season_winter']!,
          _seasonWinterMeta,
        ),
      );
    }
    if (data.containsKey('season_spring')) {
      context.handle(
        _seasonSpringMeta,
        seasonSpring.isAcceptableOrUnknown(
          data['season_spring']!,
          _seasonSpringMeta,
        ),
      );
    }
    if (data.containsKey('season_summer')) {
      context.handle(
        _seasonSummerMeta,
        seasonSummer.isAcceptableOrUnknown(
          data['season_summer']!,
          _seasonSummerMeta,
        ),
      );
    }
    if (data.containsKey('season_autumn')) {
      context.handle(
        _seasonAutumnMeta,
        seasonAutumn.isAcceptableOrUnknown(
          data['season_autumn']!,
          _seasonAutumnMeta,
        ),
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
    if (data.containsKey('is_curated')) {
      context.handle(
        _isCuratedMeta,
        isCurated.isAcceptableOrUnknown(data['is_curated']!, _isCuratedMeta),
      );
    }
    if (data.containsKey('is_popular')) {
      context.handle(
        _isPopularMeta,
        isPopular.isAcceptableOrUnknown(data['is_popular']!, _isPopularMeta),
      );
    }
    if (data.containsKey('accords_inferred')) {
      context.handle(
        _accordsInferredMeta,
        accordsInferred.isAcceptableOrUnknown(
          data['accords_inferred']!,
          _accordsInferredMeta,
        ),
      );
    }
    if (data.containsKey('popularity_score')) {
      context.handle(
        _popularityScoreMeta,
        popularityScore.isAcceptableOrUnknown(
          data['popularity_score']!,
          _popularityScoreMeta,
        ),
      );
    }
    if (data.containsKey('search_key')) {
      context.handle(
        _searchKeyMeta,
        searchKey.isAcceptableOrUnknown(data['search_key']!, _searchKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_searchKeyMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CatalogPerfumeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogPerfumeRow(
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
      country: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      ),
      year: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}year'],
      ),
      ratingValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}rating_value'],
      ),
      ratingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rating_count'],
      )!,
      priceIdr: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}price_idr'],
      ),
      sizeMl: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}size_ml'],
      ),
      longevity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longevity'],
      ),
      sillage: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}sillage'],
      ),
      seasonWinter: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}season_winter'],
      ),
      seasonSpring: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}season_spring'],
      ),
      seasonSummer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}season_summer'],
      ),
      seasonAutumn: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}season_autumn'],
      ),
      brandGroup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand_group'],
      )!,
      isCurated: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_curated'],
      )!,
      isPopular: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_popular'],
      )!,
      accordsInferred: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}accords_inferred'],
      )!,
      popularityScore: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}popularity_score'],
      )!,
      searchKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_key'],
      )!,
    );
  }

  @override
  $CatalogPerfumesTable createAlias(String alias) {
    return $CatalogPerfumesTable(attachedDatabase, alias);
  }
}

class CatalogPerfumeRow extends DataClass
    implements Insertable<CatalogPerfumeRow> {
  final int id;
  final String name;
  final String brand;
  final String? country;
  final String? gender;
  final int? year;
  final double? ratingValue;
  final int ratingCount;
  final int? priceIdr;
  final double? sizeMl;
  final double? longevity;
  final double? sillage;
  final double? seasonWinter;
  final double? seasonSpring;
  final double? seasonSummer;
  final double? seasonAutumn;
  final String brandGroup;
  final bool isCurated;
  final bool isPopular;
  final bool accordsInferred;
  final double popularityScore;
  final String searchKey;
  const CatalogPerfumeRow({
    required this.id,
    required this.name,
    required this.brand,
    this.country,
    this.gender,
    this.year,
    this.ratingValue,
    required this.ratingCount,
    this.priceIdr,
    this.sizeMl,
    this.longevity,
    this.sillage,
    this.seasonWinter,
    this.seasonSpring,
    this.seasonSummer,
    this.seasonAutumn,
    required this.brandGroup,
    required this.isCurated,
    required this.isPopular,
    required this.accordsInferred,
    required this.popularityScore,
    required this.searchKey,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['brand'] = Variable<String>(brand);
    if (!nullToAbsent || country != null) {
      map['country'] = Variable<String>(country);
    }
    if (!nullToAbsent || gender != null) {
      map['gender'] = Variable<String>(gender);
    }
    if (!nullToAbsent || year != null) {
      map['year'] = Variable<int>(year);
    }
    if (!nullToAbsent || ratingValue != null) {
      map['rating_value'] = Variable<double>(ratingValue);
    }
    map['rating_count'] = Variable<int>(ratingCount);
    if (!nullToAbsent || priceIdr != null) {
      map['price_idr'] = Variable<int>(priceIdr);
    }
    if (!nullToAbsent || sizeMl != null) {
      map['size_ml'] = Variable<double>(sizeMl);
    }
    if (!nullToAbsent || longevity != null) {
      map['longevity'] = Variable<double>(longevity);
    }
    if (!nullToAbsent || sillage != null) {
      map['sillage'] = Variable<double>(sillage);
    }
    if (!nullToAbsent || seasonWinter != null) {
      map['season_winter'] = Variable<double>(seasonWinter);
    }
    if (!nullToAbsent || seasonSpring != null) {
      map['season_spring'] = Variable<double>(seasonSpring);
    }
    if (!nullToAbsent || seasonSummer != null) {
      map['season_summer'] = Variable<double>(seasonSummer);
    }
    if (!nullToAbsent || seasonAutumn != null) {
      map['season_autumn'] = Variable<double>(seasonAutumn);
    }
    map['brand_group'] = Variable<String>(brandGroup);
    map['is_curated'] = Variable<bool>(isCurated);
    map['is_popular'] = Variable<bool>(isPopular);
    map['accords_inferred'] = Variable<bool>(accordsInferred);
    map['popularity_score'] = Variable<double>(popularityScore);
    map['search_key'] = Variable<String>(searchKey);
    return map;
  }

  CatalogPerfumesCompanion toCompanion(bool nullToAbsent) {
    return CatalogPerfumesCompanion(
      id: Value(id),
      name: Value(name),
      brand: Value(brand),
      country: country == null && nullToAbsent
          ? const Value.absent()
          : Value(country),
      gender: gender == null && nullToAbsent
          ? const Value.absent()
          : Value(gender),
      year: year == null && nullToAbsent ? const Value.absent() : Value(year),
      ratingValue: ratingValue == null && nullToAbsent
          ? const Value.absent()
          : Value(ratingValue),
      ratingCount: Value(ratingCount),
      priceIdr: priceIdr == null && nullToAbsent
          ? const Value.absent()
          : Value(priceIdr),
      sizeMl: sizeMl == null && nullToAbsent
          ? const Value.absent()
          : Value(sizeMl),
      longevity: longevity == null && nullToAbsent
          ? const Value.absent()
          : Value(longevity),
      sillage: sillage == null && nullToAbsent
          ? const Value.absent()
          : Value(sillage),
      seasonWinter: seasonWinter == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonWinter),
      seasonSpring: seasonSpring == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonSpring),
      seasonSummer: seasonSummer == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonSummer),
      seasonAutumn: seasonAutumn == null && nullToAbsent
          ? const Value.absent()
          : Value(seasonAutumn),
      brandGroup: Value(brandGroup),
      isCurated: Value(isCurated),
      isPopular: Value(isPopular),
      accordsInferred: Value(accordsInferred),
      popularityScore: Value(popularityScore),
      searchKey: Value(searchKey),
    );
  }

  factory CatalogPerfumeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogPerfumeRow(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      brand: serializer.fromJson<String>(json['brand']),
      country: serializer.fromJson<String?>(json['country']),
      gender: serializer.fromJson<String?>(json['gender']),
      year: serializer.fromJson<int?>(json['year']),
      ratingValue: serializer.fromJson<double?>(json['ratingValue']),
      ratingCount: serializer.fromJson<int>(json['ratingCount']),
      priceIdr: serializer.fromJson<int?>(json['priceIdr']),
      sizeMl: serializer.fromJson<double?>(json['sizeMl']),
      longevity: serializer.fromJson<double?>(json['longevity']),
      sillage: serializer.fromJson<double?>(json['sillage']),
      seasonWinter: serializer.fromJson<double?>(json['seasonWinter']),
      seasonSpring: serializer.fromJson<double?>(json['seasonSpring']),
      seasonSummer: serializer.fromJson<double?>(json['seasonSummer']),
      seasonAutumn: serializer.fromJson<double?>(json['seasonAutumn']),
      brandGroup: serializer.fromJson<String>(json['brandGroup']),
      isCurated: serializer.fromJson<bool>(json['isCurated']),
      isPopular: serializer.fromJson<bool>(json['isPopular']),
      accordsInferred: serializer.fromJson<bool>(json['accordsInferred']),
      popularityScore: serializer.fromJson<double>(json['popularityScore']),
      searchKey: serializer.fromJson<String>(json['searchKey']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'brand': serializer.toJson<String>(brand),
      'country': serializer.toJson<String?>(country),
      'gender': serializer.toJson<String?>(gender),
      'year': serializer.toJson<int?>(year),
      'ratingValue': serializer.toJson<double?>(ratingValue),
      'ratingCount': serializer.toJson<int>(ratingCount),
      'priceIdr': serializer.toJson<int?>(priceIdr),
      'sizeMl': serializer.toJson<double?>(sizeMl),
      'longevity': serializer.toJson<double?>(longevity),
      'sillage': serializer.toJson<double?>(sillage),
      'seasonWinter': serializer.toJson<double?>(seasonWinter),
      'seasonSpring': serializer.toJson<double?>(seasonSpring),
      'seasonSummer': serializer.toJson<double?>(seasonSummer),
      'seasonAutumn': serializer.toJson<double?>(seasonAutumn),
      'brandGroup': serializer.toJson<String>(brandGroup),
      'isCurated': serializer.toJson<bool>(isCurated),
      'isPopular': serializer.toJson<bool>(isPopular),
      'accordsInferred': serializer.toJson<bool>(accordsInferred),
      'popularityScore': serializer.toJson<double>(popularityScore),
      'searchKey': serializer.toJson<String>(searchKey),
    };
  }

  CatalogPerfumeRow copyWith({
    int? id,
    String? name,
    String? brand,
    Value<String?> country = const Value.absent(),
    Value<String?> gender = const Value.absent(),
    Value<int?> year = const Value.absent(),
    Value<double?> ratingValue = const Value.absent(),
    int? ratingCount,
    Value<int?> priceIdr = const Value.absent(),
    Value<double?> sizeMl = const Value.absent(),
    Value<double?> longevity = const Value.absent(),
    Value<double?> sillage = const Value.absent(),
    Value<double?> seasonWinter = const Value.absent(),
    Value<double?> seasonSpring = const Value.absent(),
    Value<double?> seasonSummer = const Value.absent(),
    Value<double?> seasonAutumn = const Value.absent(),
    String? brandGroup,
    bool? isCurated,
    bool? isPopular,
    bool? accordsInferred,
    double? popularityScore,
    String? searchKey,
  }) => CatalogPerfumeRow(
    id: id ?? this.id,
    name: name ?? this.name,
    brand: brand ?? this.brand,
    country: country.present ? country.value : this.country,
    gender: gender.present ? gender.value : this.gender,
    year: year.present ? year.value : this.year,
    ratingValue: ratingValue.present ? ratingValue.value : this.ratingValue,
    ratingCount: ratingCount ?? this.ratingCount,
    priceIdr: priceIdr.present ? priceIdr.value : this.priceIdr,
    sizeMl: sizeMl.present ? sizeMl.value : this.sizeMl,
    longevity: longevity.present ? longevity.value : this.longevity,
    sillage: sillage.present ? sillage.value : this.sillage,
    seasonWinter: seasonWinter.present ? seasonWinter.value : this.seasonWinter,
    seasonSpring: seasonSpring.present ? seasonSpring.value : this.seasonSpring,
    seasonSummer: seasonSummer.present ? seasonSummer.value : this.seasonSummer,
    seasonAutumn: seasonAutumn.present ? seasonAutumn.value : this.seasonAutumn,
    brandGroup: brandGroup ?? this.brandGroup,
    isCurated: isCurated ?? this.isCurated,
    isPopular: isPopular ?? this.isPopular,
    accordsInferred: accordsInferred ?? this.accordsInferred,
    popularityScore: popularityScore ?? this.popularityScore,
    searchKey: searchKey ?? this.searchKey,
  );
  CatalogPerfumeRow copyWithCompanion(CatalogPerfumesCompanion data) {
    return CatalogPerfumeRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      brand: data.brand.present ? data.brand.value : this.brand,
      country: data.country.present ? data.country.value : this.country,
      gender: data.gender.present ? data.gender.value : this.gender,
      year: data.year.present ? data.year.value : this.year,
      ratingValue: data.ratingValue.present
          ? data.ratingValue.value
          : this.ratingValue,
      ratingCount: data.ratingCount.present
          ? data.ratingCount.value
          : this.ratingCount,
      priceIdr: data.priceIdr.present ? data.priceIdr.value : this.priceIdr,
      sizeMl: data.sizeMl.present ? data.sizeMl.value : this.sizeMl,
      longevity: data.longevity.present ? data.longevity.value : this.longevity,
      sillage: data.sillage.present ? data.sillage.value : this.sillage,
      seasonWinter: data.seasonWinter.present
          ? data.seasonWinter.value
          : this.seasonWinter,
      seasonSpring: data.seasonSpring.present
          ? data.seasonSpring.value
          : this.seasonSpring,
      seasonSummer: data.seasonSummer.present
          ? data.seasonSummer.value
          : this.seasonSummer,
      seasonAutumn: data.seasonAutumn.present
          ? data.seasonAutumn.value
          : this.seasonAutumn,
      brandGroup: data.brandGroup.present
          ? data.brandGroup.value
          : this.brandGroup,
      isCurated: data.isCurated.present ? data.isCurated.value : this.isCurated,
      isPopular: data.isPopular.present ? data.isPopular.value : this.isPopular,
      accordsInferred: data.accordsInferred.present
          ? data.accordsInferred.value
          : this.accordsInferred,
      popularityScore: data.popularityScore.present
          ? data.popularityScore.value
          : this.popularityScore,
      searchKey: data.searchKey.present ? data.searchKey.value : this.searchKey,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogPerfumeRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('country: $country, ')
          ..write('gender: $gender, ')
          ..write('year: $year, ')
          ..write('ratingValue: $ratingValue, ')
          ..write('ratingCount: $ratingCount, ')
          ..write('priceIdr: $priceIdr, ')
          ..write('sizeMl: $sizeMl, ')
          ..write('longevity: $longevity, ')
          ..write('sillage: $sillage, ')
          ..write('seasonWinter: $seasonWinter, ')
          ..write('seasonSpring: $seasonSpring, ')
          ..write('seasonSummer: $seasonSummer, ')
          ..write('seasonAutumn: $seasonAutumn, ')
          ..write('brandGroup: $brandGroup, ')
          ..write('isCurated: $isCurated, ')
          ..write('isPopular: $isPopular, ')
          ..write('accordsInferred: $accordsInferred, ')
          ..write('popularityScore: $popularityScore, ')
          ..write('searchKey: $searchKey')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    brand,
    country,
    gender,
    year,
    ratingValue,
    ratingCount,
    priceIdr,
    sizeMl,
    longevity,
    sillage,
    seasonWinter,
    seasonSpring,
    seasonSummer,
    seasonAutumn,
    brandGroup,
    isCurated,
    isPopular,
    accordsInferred,
    popularityScore,
    searchKey,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CatalogPerfumeRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.brand == this.brand &&
          other.country == this.country &&
          other.gender == this.gender &&
          other.year == this.year &&
          other.ratingValue == this.ratingValue &&
          other.ratingCount == this.ratingCount &&
          other.priceIdr == this.priceIdr &&
          other.sizeMl == this.sizeMl &&
          other.longevity == this.longevity &&
          other.sillage == this.sillage &&
          other.seasonWinter == this.seasonWinter &&
          other.seasonSpring == this.seasonSpring &&
          other.seasonSummer == this.seasonSummer &&
          other.seasonAutumn == this.seasonAutumn &&
          other.brandGroup == this.brandGroup &&
          other.isCurated == this.isCurated &&
          other.isPopular == this.isPopular &&
          other.accordsInferred == this.accordsInferred &&
          other.popularityScore == this.popularityScore &&
          other.searchKey == this.searchKey);
}

class CatalogPerfumesCompanion extends UpdateCompanion<CatalogPerfumeRow> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> brand;
  final Value<String?> country;
  final Value<String?> gender;
  final Value<int?> year;
  final Value<double?> ratingValue;
  final Value<int> ratingCount;
  final Value<int?> priceIdr;
  final Value<double?> sizeMl;
  final Value<double?> longevity;
  final Value<double?> sillage;
  final Value<double?> seasonWinter;
  final Value<double?> seasonSpring;
  final Value<double?> seasonSummer;
  final Value<double?> seasonAutumn;
  final Value<String> brandGroup;
  final Value<bool> isCurated;
  final Value<bool> isPopular;
  final Value<bool> accordsInferred;
  final Value<double> popularityScore;
  final Value<String> searchKey;
  const CatalogPerfumesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.brand = const Value.absent(),
    this.country = const Value.absent(),
    this.gender = const Value.absent(),
    this.year = const Value.absent(),
    this.ratingValue = const Value.absent(),
    this.ratingCount = const Value.absent(),
    this.priceIdr = const Value.absent(),
    this.sizeMl = const Value.absent(),
    this.longevity = const Value.absent(),
    this.sillage = const Value.absent(),
    this.seasonWinter = const Value.absent(),
    this.seasonSpring = const Value.absent(),
    this.seasonSummer = const Value.absent(),
    this.seasonAutumn = const Value.absent(),
    this.brandGroup = const Value.absent(),
    this.isCurated = const Value.absent(),
    this.isPopular = const Value.absent(),
    this.accordsInferred = const Value.absent(),
    this.popularityScore = const Value.absent(),
    this.searchKey = const Value.absent(),
  });
  CatalogPerfumesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String brand,
    this.country = const Value.absent(),
    this.gender = const Value.absent(),
    this.year = const Value.absent(),
    this.ratingValue = const Value.absent(),
    this.ratingCount = const Value.absent(),
    this.priceIdr = const Value.absent(),
    this.sizeMl = const Value.absent(),
    this.longevity = const Value.absent(),
    this.sillage = const Value.absent(),
    this.seasonWinter = const Value.absent(),
    this.seasonSpring = const Value.absent(),
    this.seasonSummer = const Value.absent(),
    this.seasonAutumn = const Value.absent(),
    required String brandGroup,
    this.isCurated = const Value.absent(),
    this.isPopular = const Value.absent(),
    this.accordsInferred = const Value.absent(),
    this.popularityScore = const Value.absent(),
    required String searchKey,
  }) : name = Value(name),
       brand = Value(brand),
       brandGroup = Value(brandGroup),
       searchKey = Value(searchKey);
  static Insertable<CatalogPerfumeRow> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? brand,
    Expression<String>? country,
    Expression<String>? gender,
    Expression<int>? year,
    Expression<double>? ratingValue,
    Expression<int>? ratingCount,
    Expression<int>? priceIdr,
    Expression<double>? sizeMl,
    Expression<double>? longevity,
    Expression<double>? sillage,
    Expression<double>? seasonWinter,
    Expression<double>? seasonSpring,
    Expression<double>? seasonSummer,
    Expression<double>? seasonAutumn,
    Expression<String>? brandGroup,
    Expression<bool>? isCurated,
    Expression<bool>? isPopular,
    Expression<bool>? accordsInferred,
    Expression<double>? popularityScore,
    Expression<String>? searchKey,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (brand != null) 'brand': brand,
      if (country != null) 'country': country,
      if (gender != null) 'gender': gender,
      if (year != null) 'year': year,
      if (ratingValue != null) 'rating_value': ratingValue,
      if (ratingCount != null) 'rating_count': ratingCount,
      if (priceIdr != null) 'price_idr': priceIdr,
      if (sizeMl != null) 'size_ml': sizeMl,
      if (longevity != null) 'longevity': longevity,
      if (sillage != null) 'sillage': sillage,
      if (seasonWinter != null) 'season_winter': seasonWinter,
      if (seasonSpring != null) 'season_spring': seasonSpring,
      if (seasonSummer != null) 'season_summer': seasonSummer,
      if (seasonAutumn != null) 'season_autumn': seasonAutumn,
      if (brandGroup != null) 'brand_group': brandGroup,
      if (isCurated != null) 'is_curated': isCurated,
      if (isPopular != null) 'is_popular': isPopular,
      if (accordsInferred != null) 'accords_inferred': accordsInferred,
      if (popularityScore != null) 'popularity_score': popularityScore,
      if (searchKey != null) 'search_key': searchKey,
    });
  }

  CatalogPerfumesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? brand,
    Value<String?>? country,
    Value<String?>? gender,
    Value<int?>? year,
    Value<double?>? ratingValue,
    Value<int>? ratingCount,
    Value<int?>? priceIdr,
    Value<double?>? sizeMl,
    Value<double?>? longevity,
    Value<double?>? sillage,
    Value<double?>? seasonWinter,
    Value<double?>? seasonSpring,
    Value<double?>? seasonSummer,
    Value<double?>? seasonAutumn,
    Value<String>? brandGroup,
    Value<bool>? isCurated,
    Value<bool>? isPopular,
    Value<bool>? accordsInferred,
    Value<double>? popularityScore,
    Value<String>? searchKey,
  }) {
    return CatalogPerfumesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      country: country ?? this.country,
      gender: gender ?? this.gender,
      year: year ?? this.year,
      ratingValue: ratingValue ?? this.ratingValue,
      ratingCount: ratingCount ?? this.ratingCount,
      priceIdr: priceIdr ?? this.priceIdr,
      sizeMl: sizeMl ?? this.sizeMl,
      longevity: longevity ?? this.longevity,
      sillage: sillage ?? this.sillage,
      seasonWinter: seasonWinter ?? this.seasonWinter,
      seasonSpring: seasonSpring ?? this.seasonSpring,
      seasonSummer: seasonSummer ?? this.seasonSummer,
      seasonAutumn: seasonAutumn ?? this.seasonAutumn,
      brandGroup: brandGroup ?? this.brandGroup,
      isCurated: isCurated ?? this.isCurated,
      isPopular: isPopular ?? this.isPopular,
      accordsInferred: accordsInferred ?? this.accordsInferred,
      popularityScore: popularityScore ?? this.popularityScore,
      searchKey: searchKey ?? this.searchKey,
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
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (year.present) {
      map['year'] = Variable<int>(year.value);
    }
    if (ratingValue.present) {
      map['rating_value'] = Variable<double>(ratingValue.value);
    }
    if (ratingCount.present) {
      map['rating_count'] = Variable<int>(ratingCount.value);
    }
    if (priceIdr.present) {
      map['price_idr'] = Variable<int>(priceIdr.value);
    }
    if (sizeMl.present) {
      map['size_ml'] = Variable<double>(sizeMl.value);
    }
    if (longevity.present) {
      map['longevity'] = Variable<double>(longevity.value);
    }
    if (sillage.present) {
      map['sillage'] = Variable<double>(sillage.value);
    }
    if (seasonWinter.present) {
      map['season_winter'] = Variable<double>(seasonWinter.value);
    }
    if (seasonSpring.present) {
      map['season_spring'] = Variable<double>(seasonSpring.value);
    }
    if (seasonSummer.present) {
      map['season_summer'] = Variable<double>(seasonSummer.value);
    }
    if (seasonAutumn.present) {
      map['season_autumn'] = Variable<double>(seasonAutumn.value);
    }
    if (brandGroup.present) {
      map['brand_group'] = Variable<String>(brandGroup.value);
    }
    if (isCurated.present) {
      map['is_curated'] = Variable<bool>(isCurated.value);
    }
    if (isPopular.present) {
      map['is_popular'] = Variable<bool>(isPopular.value);
    }
    if (accordsInferred.present) {
      map['accords_inferred'] = Variable<bool>(accordsInferred.value);
    }
    if (popularityScore.present) {
      map['popularity_score'] = Variable<double>(popularityScore.value);
    }
    if (searchKey.present) {
      map['search_key'] = Variable<String>(searchKey.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CatalogPerfumesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('brand: $brand, ')
          ..write('country: $country, ')
          ..write('gender: $gender, ')
          ..write('year: $year, ')
          ..write('ratingValue: $ratingValue, ')
          ..write('ratingCount: $ratingCount, ')
          ..write('priceIdr: $priceIdr, ')
          ..write('sizeMl: $sizeMl, ')
          ..write('longevity: $longevity, ')
          ..write('sillage: $sillage, ')
          ..write('seasonWinter: $seasonWinter, ')
          ..write('seasonSpring: $seasonSpring, ')
          ..write('seasonSummer: $seasonSummer, ')
          ..write('seasonAutumn: $seasonAutumn, ')
          ..write('brandGroup: $brandGroup, ')
          ..write('isCurated: $isCurated, ')
          ..write('isPopular: $isPopular, ')
          ..write('accordsInferred: $accordsInferred, ')
          ..write('popularityScore: $popularityScore, ')
          ..write('searchKey: $searchKey')
          ..write(')'))
        .toString();
  }
}

class $CatalogAccordsTable extends CatalogAccords
    with TableInfo<$CatalogAccordsTable, CatalogAccord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogAccordsTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES catalog_perfumes (id)',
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
  static const String $name = 'catalog_accords';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogAccord> instance, {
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
  CatalogAccord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogAccord(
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
  $CatalogAccordsTable createAlias(String alias) {
    return $CatalogAccordsTable(attachedDatabase, alias);
  }
}

class CatalogAccord extends DataClass implements Insertable<CatalogAccord> {
  final int perfumeId;
  final String accord;
  final double weight;
  const CatalogAccord({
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

  CatalogAccordsCompanion toCompanion(bool nullToAbsent) {
    return CatalogAccordsCompanion(
      perfumeId: Value(perfumeId),
      accord: Value(accord),
      weight: Value(weight),
    );
  }

  factory CatalogAccord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogAccord(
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

  CatalogAccord copyWith({int? perfumeId, String? accord, double? weight}) =>
      CatalogAccord(
        perfumeId: perfumeId ?? this.perfumeId,
        accord: accord ?? this.accord,
        weight: weight ?? this.weight,
      );
  CatalogAccord copyWithCompanion(CatalogAccordsCompanion data) {
    return CatalogAccord(
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      accord: data.accord.present ? data.accord.value : this.accord,
      weight: data.weight.present ? data.weight.value : this.weight,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogAccord(')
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
      (other is CatalogAccord &&
          other.perfumeId == this.perfumeId &&
          other.accord == this.accord &&
          other.weight == this.weight);
}

class CatalogAccordsCompanion extends UpdateCompanion<CatalogAccord> {
  final Value<int> perfumeId;
  final Value<String> accord;
  final Value<double> weight;
  final Value<int> rowid;
  const CatalogAccordsCompanion({
    this.perfumeId = const Value.absent(),
    this.accord = const Value.absent(),
    this.weight = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogAccordsCompanion.insert({
    required int perfumeId,
    required String accord,
    required double weight,
    this.rowid = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       accord = Value(accord),
       weight = Value(weight);
  static Insertable<CatalogAccord> custom({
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

  CatalogAccordsCompanion copyWith({
    Value<int>? perfumeId,
    Value<String>? accord,
    Value<double>? weight,
    Value<int>? rowid,
  }) {
    return CatalogAccordsCompanion(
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
    return (StringBuffer('CatalogAccordsCompanion(')
          ..write('perfumeId: $perfumeId, ')
          ..write('accord: $accord, ')
          ..write('weight: $weight, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogNotesTable extends CatalogNotes
    with TableInfo<$CatalogNotesTable, CatalogNote> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogNotesTable(this.attachedDatabase, [this._alias]);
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
      'REFERENCES catalog_perfumes (id)',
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
  static const String $name = 'catalog_notes';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogNote> instance, {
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
  CatalogNote map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogNote(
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
  $CatalogNotesTable createAlias(String alias) {
    return $CatalogNotesTable(attachedDatabase, alias);
  }
}

class CatalogNote extends DataClass implements Insertable<CatalogNote> {
  final int perfumeId;
  final String note;
  final String layer;
  const CatalogNote({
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

  CatalogNotesCompanion toCompanion(bool nullToAbsent) {
    return CatalogNotesCompanion(
      perfumeId: Value(perfumeId),
      note: Value(note),
      layer: Value(layer),
    );
  }

  factory CatalogNote.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogNote(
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

  CatalogNote copyWith({int? perfumeId, String? note, String? layer}) =>
      CatalogNote(
        perfumeId: perfumeId ?? this.perfumeId,
        note: note ?? this.note,
        layer: layer ?? this.layer,
      );
  CatalogNote copyWithCompanion(CatalogNotesCompanion data) {
    return CatalogNote(
      perfumeId: data.perfumeId.present ? data.perfumeId.value : this.perfumeId,
      note: data.note.present ? data.note.value : this.note,
      layer: data.layer.present ? data.layer.value : this.layer,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogNote(')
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
      (other is CatalogNote &&
          other.perfumeId == this.perfumeId &&
          other.note == this.note &&
          other.layer == this.layer);
}

class CatalogNotesCompanion extends UpdateCompanion<CatalogNote> {
  final Value<int> perfumeId;
  final Value<String> note;
  final Value<String> layer;
  final Value<int> rowid;
  const CatalogNotesCompanion({
    this.perfumeId = const Value.absent(),
    this.note = const Value.absent(),
    this.layer = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogNotesCompanion.insert({
    required int perfumeId,
    required String note,
    required String layer,
    this.rowid = const Value.absent(),
  }) : perfumeId = Value(perfumeId),
       note = Value(note),
       layer = Value(layer);
  static Insertable<CatalogNote> custom({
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

  CatalogNotesCompanion copyWith({
    Value<int>? perfumeId,
    Value<String>? note,
    Value<String>? layer,
    Value<int>? rowid,
  }) {
    return CatalogNotesCompanion(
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
    return (StringBuffer('CatalogNotesCompanion(')
          ..write('perfumeId: $perfumeId, ')
          ..write('note: $note, ')
          ..write('layer: $layer, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CatalogMetaTable extends CatalogMeta
    with TableInfo<$CatalogMetaTable, CatalogMetaData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CatalogMetaTable(this.attachedDatabase, [this._alias]);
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
  static const String $name = 'catalog_meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<CatalogMetaData> instance, {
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
  CatalogMetaData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CatalogMetaData(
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
  $CatalogMetaTable createAlias(String alias) {
    return $CatalogMetaTable(attachedDatabase, alias);
  }
}

class CatalogMetaData extends DataClass implements Insertable<CatalogMetaData> {
  final String key;
  final String value;
  const CatalogMetaData({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  CatalogMetaCompanion toCompanion(bool nullToAbsent) {
    return CatalogMetaCompanion(key: Value(key), value: Value(value));
  }

  factory CatalogMetaData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CatalogMetaData(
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

  CatalogMetaData copyWith({String? key, String? value}) =>
      CatalogMetaData(key: key ?? this.key, value: value ?? this.value);
  CatalogMetaData copyWithCompanion(CatalogMetaCompanion data) {
    return CatalogMetaData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CatalogMetaData(')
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
      (other is CatalogMetaData &&
          other.key == this.key &&
          other.value == this.value);
}

class CatalogMetaCompanion extends UpdateCompanion<CatalogMetaData> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const CatalogMetaCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CatalogMetaCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<CatalogMetaData> custom({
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

  CatalogMetaCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return CatalogMetaCompanion(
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
    return (StringBuffer('CatalogMetaCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CatalogDatabase extends GeneratedDatabase {
  _$CatalogDatabase(QueryExecutor e) : super(e);
  $CatalogDatabaseManager get managers => $CatalogDatabaseManager(this);
  late final $CatalogPerfumesTable catalogPerfumes = $CatalogPerfumesTable(
    this,
  );
  late final $CatalogAccordsTable catalogAccords = $CatalogAccordsTable(this);
  late final $CatalogNotesTable catalogNotes = $CatalogNotesTable(this);
  late final $CatalogMetaTable catalogMeta = $CatalogMetaTable(this);
  late final Index idxCatalogSearch = Index(
    'idx_catalog_search',
    'CREATE INDEX idx_catalog_search ON catalog_perfumes (search_key)',
  );
  late final Index idxCatalogAccordsPerfume = Index(
    'idx_catalog_accords_perfume',
    'CREATE INDEX idx_catalog_accords_perfume ON catalog_accords (perfume_id)',
  );
  late final Index idxCatalogNotesPerfume = Index(
    'idx_catalog_notes_perfume',
    'CREATE INDEX idx_catalog_notes_perfume ON catalog_notes (perfume_id)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    catalogPerfumes,
    catalogAccords,
    catalogNotes,
    catalogMeta,
    idxCatalogSearch,
    idxCatalogAccordsPerfume,
    idxCatalogNotesPerfume,
  ];
}

typedef $$CatalogPerfumesTableCreateCompanionBuilder =
    CatalogPerfumesCompanion Function({
      Value<int> id,
      required String name,
      required String brand,
      Value<String?> country,
      Value<String?> gender,
      Value<int?> year,
      Value<double?> ratingValue,
      Value<int> ratingCount,
      Value<int?> priceIdr,
      Value<double?> sizeMl,
      Value<double?> longevity,
      Value<double?> sillage,
      Value<double?> seasonWinter,
      Value<double?> seasonSpring,
      Value<double?> seasonSummer,
      Value<double?> seasonAutumn,
      required String brandGroup,
      Value<bool> isCurated,
      Value<bool> isPopular,
      Value<bool> accordsInferred,
      Value<double> popularityScore,
      required String searchKey,
    });
typedef $$CatalogPerfumesTableUpdateCompanionBuilder =
    CatalogPerfumesCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<String> brand,
      Value<String?> country,
      Value<String?> gender,
      Value<int?> year,
      Value<double?> ratingValue,
      Value<int> ratingCount,
      Value<int?> priceIdr,
      Value<double?> sizeMl,
      Value<double?> longevity,
      Value<double?> sillage,
      Value<double?> seasonWinter,
      Value<double?> seasonSpring,
      Value<double?> seasonSummer,
      Value<double?> seasonAutumn,
      Value<String> brandGroup,
      Value<bool> isCurated,
      Value<bool> isPopular,
      Value<bool> accordsInferred,
      Value<double> popularityScore,
      Value<String> searchKey,
    });

final class $$CatalogPerfumesTableReferences
    extends
        BaseReferences<
          _$CatalogDatabase,
          $CatalogPerfumesTable,
          CatalogPerfumeRow
        > {
  $$CatalogPerfumesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$CatalogAccordsTable, List<CatalogAccord>>
  _catalogAccordsRefsTable(_$CatalogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.catalogAccords,
        aliasName: 'catalog_perfumes__id__catalog_accords__perfume_id',
      );

  $$CatalogAccordsTableProcessedTableManager get catalogAccordsRefs {
    final manager = $$CatalogAccordsTableTableManager(
      $_db,
      $_db.catalogAccords,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_catalogAccordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CatalogNotesTable, List<CatalogNote>>
  _catalogNotesRefsTable(_$CatalogDatabase db) => MultiTypedResultKey.fromTable(
    db.catalogNotes,
    aliasName: 'catalog_perfumes__id__catalog_notes__perfume_id',
  );

  $$CatalogNotesTableProcessedTableManager get catalogNotesRefs {
    final manager = $$CatalogNotesTableTableManager(
      $_db,
      $_db.catalogNotes,
    ).filter((f) => f.perfumeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_catalogNotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CatalogPerfumesTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogPerfumesTable> {
  $$CatalogPerfumesTableFilterComposer({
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

  ColumnFilters<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get ratingValue => $composableBuilder(
    column: $table.ratingValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get priceIdr => $composableBuilder(
    column: $table.priceIdr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sizeMl => $composableBuilder(
    column: $table.sizeMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longevity => $composableBuilder(
    column: $table.longevity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get sillage => $composableBuilder(
    column: $table.sillage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seasonWinter => $composableBuilder(
    column: $table.seasonWinter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seasonSpring => $composableBuilder(
    column: $table.seasonSpring,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seasonSummer => $composableBuilder(
    column: $table.seasonSummer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get seasonAutumn => $composableBuilder(
    column: $table.seasonAutumn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCurated => $composableBuilder(
    column: $table.isCurated,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPopular => $composableBuilder(
    column: $table.isPopular,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get accordsInferred => $composableBuilder(
    column: $table.accordsInferred,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get popularityScore => $composableBuilder(
    column: $table.popularityScore,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> catalogAccordsRefs(
    Expression<bool> Function($$CatalogAccordsTableFilterComposer f) f,
  ) {
    final $$CatalogAccordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catalogAccords,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogAccordsTableFilterComposer(
            $db: $db,
            $table: $db.catalogAccords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> catalogNotesRefs(
    Expression<bool> Function($$CatalogNotesTableFilterComposer f) f,
  ) {
    final $$CatalogNotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catalogNotes,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogNotesTableFilterComposer(
            $db: $db,
            $table: $db.catalogNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogPerfumesTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogPerfumesTable> {
  $$CatalogPerfumesTableOrderingComposer({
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

  ColumnOrderings<String> get country => $composableBuilder(
    column: $table.country,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get year => $composableBuilder(
    column: $table.year,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get ratingValue => $composableBuilder(
    column: $table.ratingValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get priceIdr => $composableBuilder(
    column: $table.priceIdr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sizeMl => $composableBuilder(
    column: $table.sizeMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longevity => $composableBuilder(
    column: $table.longevity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get sillage => $composableBuilder(
    column: $table.sillage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seasonWinter => $composableBuilder(
    column: $table.seasonWinter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seasonSpring => $composableBuilder(
    column: $table.seasonSpring,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seasonSummer => $composableBuilder(
    column: $table.seasonSummer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get seasonAutumn => $composableBuilder(
    column: $table.seasonAutumn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCurated => $composableBuilder(
    column: $table.isCurated,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPopular => $composableBuilder(
    column: $table.isPopular,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get accordsInferred => $composableBuilder(
    column: $table.accordsInferred,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get popularityScore => $composableBuilder(
    column: $table.popularityScore,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchKey => $composableBuilder(
    column: $table.searchKey,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CatalogPerfumesTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogPerfumesTable> {
  $$CatalogPerfumesTableAnnotationComposer({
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

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<int> get year =>
      $composableBuilder(column: $table.year, builder: (column) => column);

  GeneratedColumn<double> get ratingValue => $composableBuilder(
    column: $table.ratingValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get ratingCount => $composableBuilder(
    column: $table.ratingCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get priceIdr =>
      $composableBuilder(column: $table.priceIdr, builder: (column) => column);

  GeneratedColumn<double> get sizeMl =>
      $composableBuilder(column: $table.sizeMl, builder: (column) => column);

  GeneratedColumn<double> get longevity =>
      $composableBuilder(column: $table.longevity, builder: (column) => column);

  GeneratedColumn<double> get sillage =>
      $composableBuilder(column: $table.sillage, builder: (column) => column);

  GeneratedColumn<double> get seasonWinter => $composableBuilder(
    column: $table.seasonWinter,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seasonSpring => $composableBuilder(
    column: $table.seasonSpring,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seasonSummer => $composableBuilder(
    column: $table.seasonSummer,
    builder: (column) => column,
  );

  GeneratedColumn<double> get seasonAutumn => $composableBuilder(
    column: $table.seasonAutumn,
    builder: (column) => column,
  );

  GeneratedColumn<String> get brandGroup => $composableBuilder(
    column: $table.brandGroup,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCurated =>
      $composableBuilder(column: $table.isCurated, builder: (column) => column);

  GeneratedColumn<bool> get isPopular =>
      $composableBuilder(column: $table.isPopular, builder: (column) => column);

  GeneratedColumn<bool> get accordsInferred => $composableBuilder(
    column: $table.accordsInferred,
    builder: (column) => column,
  );

  GeneratedColumn<double> get popularityScore => $composableBuilder(
    column: $table.popularityScore,
    builder: (column) => column,
  );

  GeneratedColumn<String> get searchKey =>
      $composableBuilder(column: $table.searchKey, builder: (column) => column);

  Expression<T> catalogAccordsRefs<T extends Object>(
    Expression<T> Function($$CatalogAccordsTableAnnotationComposer a) f,
  ) {
    final $$CatalogAccordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catalogAccords,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogAccordsTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogAccords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> catalogNotesRefs<T extends Object>(
    Expression<T> Function($$CatalogNotesTableAnnotationComposer a) f,
  ) {
    final $$CatalogNotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.catalogNotes,
      getReferencedColumn: (t) => t.perfumeId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogNotesTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogNotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CatalogPerfumesTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogPerfumesTable,
          CatalogPerfumeRow,
          $$CatalogPerfumesTableFilterComposer,
          $$CatalogPerfumesTableOrderingComposer,
          $$CatalogPerfumesTableAnnotationComposer,
          $$CatalogPerfumesTableCreateCompanionBuilder,
          $$CatalogPerfumesTableUpdateCompanionBuilder,
          (CatalogPerfumeRow, $$CatalogPerfumesTableReferences),
          CatalogPerfumeRow,
          PrefetchHooks Function({
            bool catalogAccordsRefs,
            bool catalogNotesRefs,
          })
        > {
  $$CatalogPerfumesTableTableManager(
    _$CatalogDatabase db,
    $CatalogPerfumesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogPerfumesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogPerfumesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogPerfumesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> brand = const Value.absent(),
                Value<String?> country = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<double?> ratingValue = const Value.absent(),
                Value<int> ratingCount = const Value.absent(),
                Value<int?> priceIdr = const Value.absent(),
                Value<double?> sizeMl = const Value.absent(),
                Value<double?> longevity = const Value.absent(),
                Value<double?> sillage = const Value.absent(),
                Value<double?> seasonWinter = const Value.absent(),
                Value<double?> seasonSpring = const Value.absent(),
                Value<double?> seasonSummer = const Value.absent(),
                Value<double?> seasonAutumn = const Value.absent(),
                Value<String> brandGroup = const Value.absent(),
                Value<bool> isCurated = const Value.absent(),
                Value<bool> isPopular = const Value.absent(),
                Value<bool> accordsInferred = const Value.absent(),
                Value<double> popularityScore = const Value.absent(),
                Value<String> searchKey = const Value.absent(),
              }) => CatalogPerfumesCompanion(
                id: id,
                name: name,
                brand: brand,
                country: country,
                gender: gender,
                year: year,
                ratingValue: ratingValue,
                ratingCount: ratingCount,
                priceIdr: priceIdr,
                sizeMl: sizeMl,
                longevity: longevity,
                sillage: sillage,
                seasonWinter: seasonWinter,
                seasonSpring: seasonSpring,
                seasonSummer: seasonSummer,
                seasonAutumn: seasonAutumn,
                brandGroup: brandGroup,
                isCurated: isCurated,
                isPopular: isPopular,
                accordsInferred: accordsInferred,
                popularityScore: popularityScore,
                searchKey: searchKey,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String brand,
                Value<String?> country = const Value.absent(),
                Value<String?> gender = const Value.absent(),
                Value<int?> year = const Value.absent(),
                Value<double?> ratingValue = const Value.absent(),
                Value<int> ratingCount = const Value.absent(),
                Value<int?> priceIdr = const Value.absent(),
                Value<double?> sizeMl = const Value.absent(),
                Value<double?> longevity = const Value.absent(),
                Value<double?> sillage = const Value.absent(),
                Value<double?> seasonWinter = const Value.absent(),
                Value<double?> seasonSpring = const Value.absent(),
                Value<double?> seasonSummer = const Value.absent(),
                Value<double?> seasonAutumn = const Value.absent(),
                required String brandGroup,
                Value<bool> isCurated = const Value.absent(),
                Value<bool> isPopular = const Value.absent(),
                Value<bool> accordsInferred = const Value.absent(),
                Value<double> popularityScore = const Value.absent(),
                required String searchKey,
              }) => CatalogPerfumesCompanion.insert(
                id: id,
                name: name,
                brand: brand,
                country: country,
                gender: gender,
                year: year,
                ratingValue: ratingValue,
                ratingCount: ratingCount,
                priceIdr: priceIdr,
                sizeMl: sizeMl,
                longevity: longevity,
                sillage: sillage,
                seasonWinter: seasonWinter,
                seasonSpring: seasonSpring,
                seasonSummer: seasonSummer,
                seasonAutumn: seasonAutumn,
                brandGroup: brandGroup,
                isCurated: isCurated,
                isPopular: isPopular,
                accordsInferred: accordsInferred,
                popularityScore: popularityScore,
                searchKey: searchKey,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogPerfumesTable, CatalogPerfumeRow>(table),
                  $$CatalogPerfumesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({catalogAccordsRefs = false, catalogNotesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (catalogAccordsRefs) db.catalogAccords,
                    if (catalogNotesRefs) db.catalogNotes,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (catalogAccordsRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogPerfumeRow,
                          $CatalogPerfumesTable,
                          CatalogAccord,
                          $CatalogAccordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPerfumesTableReferences
                              ._catalogAccordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).catalogAccordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'perfume_id',
                          typedResults: items,
                        ),
                      if (catalogNotesRefs)
                        await $_getPrefetchedDataByColumns<
                          CatalogPerfumeRow,
                          $CatalogPerfumesTable,
                          CatalogNote,
                          $CatalogNotesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CatalogPerfumesTableReferences
                              ._catalogNotesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CatalogPerfumesTableReferences(
                                db,
                                table,
                                p0,
                              ).catalogNotesRefs,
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

typedef $$CatalogPerfumesTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogPerfumesTable,
      CatalogPerfumeRow,
      $$CatalogPerfumesTableFilterComposer,
      $$CatalogPerfumesTableOrderingComposer,
      $$CatalogPerfumesTableAnnotationComposer,
      $$CatalogPerfumesTableCreateCompanionBuilder,
      $$CatalogPerfumesTableUpdateCompanionBuilder,
      (CatalogPerfumeRow, $$CatalogPerfumesTableReferences),
      CatalogPerfumeRow,
      PrefetchHooks Function({bool catalogAccordsRefs, bool catalogNotesRefs})
    >;
typedef $$CatalogAccordsTableCreateCompanionBuilder =
    CatalogAccordsCompanion Function({
      required int perfumeId,
      required String accord,
      required double weight,
      Value<int> rowid,
    });
typedef $$CatalogAccordsTableUpdateCompanionBuilder =
    CatalogAccordsCompanion Function({
      Value<int> perfumeId,
      Value<String> accord,
      Value<double> weight,
      Value<int> rowid,
    });

final class $$CatalogAccordsTableReferences
    extends
        BaseReferences<_$CatalogDatabase, $CatalogAccordsTable, CatalogAccord> {
  $$CatalogAccordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CatalogPerfumesTable _perfumeIdTable(_$CatalogDatabase db) => db
      .catalogPerfumes
      .createAlias('catalog_accords__perfume_id__catalog_perfumes__id');

  $$CatalogPerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$CatalogPerfumesTableTableManager(
      $_db,
      $_db.catalogPerfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CatalogAccordsTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogAccordsTable> {
  $$CatalogAccordsTableFilterComposer({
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

  $$CatalogPerfumesTableFilterComposer get perfumeId {
    final $$CatalogPerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableFilterComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogAccordsTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogAccordsTable> {
  $$CatalogAccordsTableOrderingComposer({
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

  $$CatalogPerfumesTableOrderingComposer get perfumeId {
    final $$CatalogPerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogAccordsTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogAccordsTable> {
  $$CatalogAccordsTableAnnotationComposer({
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

  $$CatalogPerfumesTableAnnotationComposer get perfumeId {
    final $$CatalogPerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogAccordsTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogAccordsTable,
          CatalogAccord,
          $$CatalogAccordsTableFilterComposer,
          $$CatalogAccordsTableOrderingComposer,
          $$CatalogAccordsTableAnnotationComposer,
          $$CatalogAccordsTableCreateCompanionBuilder,
          $$CatalogAccordsTableUpdateCompanionBuilder,
          (CatalogAccord, $$CatalogAccordsTableReferences),
          CatalogAccord,
          PrefetchHooks Function({bool perfumeId})
        > {
  $$CatalogAccordsTableTableManager(
    _$CatalogDatabase db,
    $CatalogAccordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogAccordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogAccordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogAccordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> perfumeId = const Value.absent(),
                Value<String> accord = const Value.absent(),
                Value<double> weight = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogAccordsCompanion(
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
              }) => CatalogAccordsCompanion.insert(
                perfumeId: perfumeId,
                accord: accord,
                weight: weight,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogAccordsTable, CatalogAccord>(table),
                  $$CatalogAccordsTableReferences(db, table, e),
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
                                referencedTable: $$CatalogAccordsTableReferences
                                    ._perfumeIdTable(db),
                                referencedColumn:
                                    $$CatalogAccordsTableReferences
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

typedef $$CatalogAccordsTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogAccordsTable,
      CatalogAccord,
      $$CatalogAccordsTableFilterComposer,
      $$CatalogAccordsTableOrderingComposer,
      $$CatalogAccordsTableAnnotationComposer,
      $$CatalogAccordsTableCreateCompanionBuilder,
      $$CatalogAccordsTableUpdateCompanionBuilder,
      (CatalogAccord, $$CatalogAccordsTableReferences),
      CatalogAccord,
      PrefetchHooks Function({bool perfumeId})
    >;
typedef $$CatalogNotesTableCreateCompanionBuilder =
    CatalogNotesCompanion Function({
      required int perfumeId,
      required String note,
      required String layer,
      Value<int> rowid,
    });
typedef $$CatalogNotesTableUpdateCompanionBuilder =
    CatalogNotesCompanion Function({
      Value<int> perfumeId,
      Value<String> note,
      Value<String> layer,
      Value<int> rowid,
    });

final class $$CatalogNotesTableReferences
    extends BaseReferences<_$CatalogDatabase, $CatalogNotesTable, CatalogNote> {
  $$CatalogNotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CatalogPerfumesTable _perfumeIdTable(_$CatalogDatabase db) => db
      .catalogPerfumes
      .createAlias('catalog_notes__perfume_id__catalog_perfumes__id');

  $$CatalogPerfumesTableProcessedTableManager get perfumeId {
    final $_column = $_itemColumn<int>('perfume_id')!;

    final manager = $$CatalogPerfumesTableTableManager(
      $_db,
      $_db.catalogPerfumes,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_perfumeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CatalogNotesTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogNotesTable> {
  $$CatalogNotesTableFilterComposer({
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

  $$CatalogPerfumesTableFilterComposer get perfumeId {
    final $$CatalogPerfumesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableFilterComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogNotesTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogNotesTable> {
  $$CatalogNotesTableOrderingComposer({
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

  $$CatalogPerfumesTableOrderingComposer get perfumeId {
    final $$CatalogPerfumesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableOrderingComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogNotesTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogNotesTable> {
  $$CatalogNotesTableAnnotationComposer({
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

  $$CatalogPerfumesTableAnnotationComposer get perfumeId {
    final $$CatalogPerfumesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.perfumeId,
      referencedTable: $db.catalogPerfumes,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CatalogPerfumesTableAnnotationComposer(
            $db: $db,
            $table: $db.catalogPerfumes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CatalogNotesTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogNotesTable,
          CatalogNote,
          $$CatalogNotesTableFilterComposer,
          $$CatalogNotesTableOrderingComposer,
          $$CatalogNotesTableAnnotationComposer,
          $$CatalogNotesTableCreateCompanionBuilder,
          $$CatalogNotesTableUpdateCompanionBuilder,
          (CatalogNote, $$CatalogNotesTableReferences),
          CatalogNote,
          PrefetchHooks Function({bool perfumeId})
        > {
  $$CatalogNotesTableTableManager(
    _$CatalogDatabase db,
    $CatalogNotesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogNotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogNotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogNotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> perfumeId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<String> layer = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogNotesCompanion(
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
              }) => CatalogNotesCompanion.insert(
                perfumeId: perfumeId,
                note: note,
                layer: layer,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogNotesTable, CatalogNote>(table),
                  $$CatalogNotesTableReferences(db, table, e),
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
                                referencedTable: $$CatalogNotesTableReferences
                                    ._perfumeIdTable(db),
                                referencedColumn: $$CatalogNotesTableReferences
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

typedef $$CatalogNotesTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogNotesTable,
      CatalogNote,
      $$CatalogNotesTableFilterComposer,
      $$CatalogNotesTableOrderingComposer,
      $$CatalogNotesTableAnnotationComposer,
      $$CatalogNotesTableCreateCompanionBuilder,
      $$CatalogNotesTableUpdateCompanionBuilder,
      (CatalogNote, $$CatalogNotesTableReferences),
      CatalogNote,
      PrefetchHooks Function({bool perfumeId})
    >;
typedef $$CatalogMetaTableCreateCompanionBuilder =
    CatalogMetaCompanion Function({
      required String key,
      required String value,
      Value<int> rowid,
    });
typedef $$CatalogMetaTableUpdateCompanionBuilder =
    CatalogMetaCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<int> rowid,
    });

class $$CatalogMetaTableFilterComposer
    extends Composer<_$CatalogDatabase, $CatalogMetaTable> {
  $$CatalogMetaTableFilterComposer({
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

class $$CatalogMetaTableOrderingComposer
    extends Composer<_$CatalogDatabase, $CatalogMetaTable> {
  $$CatalogMetaTableOrderingComposer({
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

class $$CatalogMetaTableAnnotationComposer
    extends Composer<_$CatalogDatabase, $CatalogMetaTable> {
  $$CatalogMetaTableAnnotationComposer({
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

class $$CatalogMetaTableTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          $CatalogMetaTable,
          CatalogMetaData,
          $$CatalogMetaTableFilterComposer,
          $$CatalogMetaTableOrderingComposer,
          $$CatalogMetaTableAnnotationComposer,
          $$CatalogMetaTableCreateCompanionBuilder,
          $$CatalogMetaTableUpdateCompanionBuilder,
          (
            CatalogMetaData,
            BaseReferences<
              _$CatalogDatabase,
              $CatalogMetaTable,
              CatalogMetaData
            >,
          ),
          CatalogMetaData,
          PrefetchHooks Function()
        > {
  $$CatalogMetaTableTableManager(_$CatalogDatabase db, $CatalogMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CatalogMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CatalogMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CatalogMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CatalogMetaCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                Value<int> rowid = const Value.absent(),
              }) => CatalogMetaCompanion.insert(
                key: key,
                value: value,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CatalogMetaTable, CatalogMetaData>(table),
                  BaseReferences<
                    _$CatalogDatabase,
                    $CatalogMetaTable,
                    CatalogMetaData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CatalogMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      $CatalogMetaTable,
      CatalogMetaData,
      $$CatalogMetaTableFilterComposer,
      $$CatalogMetaTableOrderingComposer,
      $$CatalogMetaTableAnnotationComposer,
      $$CatalogMetaTableCreateCompanionBuilder,
      $$CatalogMetaTableUpdateCompanionBuilder,
      (
        CatalogMetaData,
        BaseReferences<_$CatalogDatabase, $CatalogMetaTable, CatalogMetaData>,
      ),
      CatalogMetaData,
      PrefetchHooks Function()
    >;

class $CatalogDatabaseManager {
  final _$CatalogDatabase _db;
  $CatalogDatabaseManager(this._db);
  $$CatalogPerfumesTableTableManager get catalogPerfumes =>
      $$CatalogPerfumesTableTableManager(_db, _db.catalogPerfumes);
  $$CatalogAccordsTableTableManager get catalogAccords =>
      $$CatalogAccordsTableTableManager(_db, _db.catalogAccords);
  $$CatalogNotesTableTableManager get catalogNotes =>
      $$CatalogNotesTableTableManager(_db, _db.catalogNotes);
  $$CatalogMetaTableTableManager get catalogMeta =>
      $$CatalogMetaTableTableManager(_db, _db.catalogMeta);
}
