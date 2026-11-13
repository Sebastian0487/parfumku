const kCsvDelimiter = ';';

abstract final class CsvColumns {
  static const name = 'Perfume';
  static const brand = 'Brand';
  static const country = 'Country';
  static const gender = 'Gender';
  static const ratingValue = 'Rating Value';
  static const ratingCount = 'Rating Count';
  static const year = 'Year';
  static const top = 'Top';
  static const middle = 'Middle';
  static const base = 'Base';
  static const accords = [
    'mainaccord1',
    'mainaccord2',
    'mainaccord3',
    'mainaccord4',
    'mainaccord5',
  ];
}

const kGenderMap = {
  'men': 'male',
  'women': 'female',
  'unisex': 'unisex',
};

const kMiddleEastCountries = {
  'United Arab Emirates',
  'Saudi Arabia',
  'Kuwait',
  'Oman',
  'Qatar',
  'Bahrain',
};
