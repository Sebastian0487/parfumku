import '../../insights/domain/scent_dna.dart';

/// Stage background art, keyed by main accord, then by scent family.
/// Files live in `assets/scent/<key, spaces as _>.webp`; a missing file
/// falls back to the plain tinted stage.
const kScentArtLabels = <String, String>{
  'citrus': 'Citrus',
  'fruity': 'Buah',
  'aromatic': 'Herbal',
  'green': 'Hijau',
  'fresh spicy': 'Rempah segar',
  'floral': 'Bunga',
  'white floral': 'Bunga putih',
  'rose': 'Mawar',
  'powdery': 'Powdery',
  'sweet': 'Manis',
  'vanilla': 'Vanila',
  'woody': 'Kayu',
  'oud': 'Oud',
  'amber': 'Amber',
  'warm spicy': 'Rempah hangat',
  'musky': 'Musk',
  'segar': 'Segar (umum)',
  'manis': 'Manis (umum)',
  'bunga': 'Bunga (umum)',
  'kayu': 'Kayu (umum)',
  'hangat': 'Hangat (umum)',
};

/// Stored override meaning "no art, plain stage".
const kNoArt = 'none';

String? autoArtKey(String? mainAccord) {
  if (mainAccord == null) return null;
  if (kScentArtLabels.containsKey(mainAccord)) return mainAccord;
  return familyOf(mainAccord)?.name;
}

String scentArtPath(String key) =>
    'assets/scent/${key.replaceAll(' ', '_')}.webp';
