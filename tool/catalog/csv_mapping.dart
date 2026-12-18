enum CatalogSource { fragrantica, fragranticaFull, local }

abstract final class FragranticaColumns {
  static const name = 'Name';
  static const gender = 'Gender';
  static const ratingValue = 'Rating Value';
  static const ratingCount = 'Rating Count';
  static const accords = 'Main Accords';
  static const description = 'Description';
  static const url = 'url';
}

/// Dataset Kaggle ledecanteur/fragrantica-perfumes (perfumes.csv).
abstract final class FragranticaFullColumns {
  static const slug = 'slug';
  static const name = 'name';
  static const brand = 'brand';
  static const year = 'year';
  static const gender = 'gender';
  static const ratingAvg = 'rating_avg';
  static const voteCount = 'vote_count';
  static const longevityAvg = 'longevity_avg';
  static const sillageAvg = 'sillage_avg';
  static const accords = 'accords';
  static const notesTop = 'notes_top';
  static const notesMiddle = 'notes_middle';
  static const notesBase = 'notes_base';
  static const longevityBuckets = [
    'longevity_b1',
    'longevity_b2',
    'longevity_b3',
    'longevity_b4',
    'longevity_b5',
  ];
  static const sillageBuckets = [
    'sillage_b1',
    'sillage_b2',
    'sillage_b3',
    'sillage_b4',
  ];

  /// Urutan sama dengan `Seasons`: winter, spring, summer, autumn.
  static const seasons = ['winter', 'spring', 'summer', 'autumn'];
}

abstract final class LocalColumns {
  static const name = 'perfume';
  static const brand = 'brand';
  static const price = 'price';
  static const size = 'size';
  static const top = 'top notes';
  static const middle = 'mid notes';
  static const base = 'base notes';
  static const gender = 'gender';
}

const kFragranticaGender = {
  'for men': 'male',
  'for women': 'female',
  'for women and men': 'unisex',
};

const kFragranticaFullGender = {
  'male': 'male',
  'female': 'female',
  'unisex': 'unisex',
};

/// Suara minimum agar rata-rata daya tahan/sillage dan porsi musim dipercaya.
const kMinAggregateVotes = 5;
const kMinSeasonVotes = 10;

const kLocalGender = {'male': 'male', 'female': 'female', 'unisex': 'unisex'};

const kMiddleEastCountries = {
  'United Arab Emirates',
  'Saudi Arabia',
  'Kuwait',
  'Oman',
  'Qatar',
  'Bahrain',
};

const kMaxAccords = 5;
