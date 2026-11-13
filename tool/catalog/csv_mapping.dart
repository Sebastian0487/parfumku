enum CatalogSource { fragrantica, local }

abstract final class FragranticaColumns {
  static const name = 'Name';
  static const gender = 'Gender';
  static const ratingValue = 'Rating Value';
  static const ratingCount = 'Rating Count';
  static const accords = 'Main Accords';
  static const description = 'Description';
  static const url = 'url';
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
