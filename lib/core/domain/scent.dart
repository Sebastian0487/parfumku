enum BrandGroup {
  lokal('Lokal'),
  timurTengah('Timur Tengah'),
  designer('Designer'),
  niche('Niche');

  const BrandGroup(this.label);
  final String label;

  static BrandGroup fromName(String name) => BrandGroup.values.firstWhere(
    (g) => g.name == name,
    orElse: () => BrandGroup.designer,
  );
}

/// Porsi suara komunitas per musim (0-1, jumlahnya 1).
typedef Seasons = ({
  double winter,
  double spring,
  double summer,
  double autumn,
});

enum NoteLayer {
  top,
  middle,
  base;

  static NoteLayer fromName(String name) =>
      NoteLayer.values.firstWhere((l) => l.name == name);
}

class AccordWeight {
  const AccordWeight(this.accord, this.weight);
  final String accord;
  final double weight;

  @override
  bool operator ==(Object other) =>
      other is AccordWeight && other.accord == accord && other.weight == weight;

  @override
  int get hashCode => Object.hash(accord, weight);

  @override
  String toString() => 'AccordWeight($accord, $weight)';
}

const kAccordRankWeights = [1.0, 0.8, 0.6, 0.4, 0.2];

List<AccordWeight> rankedAccords(List<String> accordsOrdered) => [
  for (
    var i = 0;
    i < accordsOrdered.length && i < kAccordRankWeights.length;
    i++
  )
    AccordWeight(accordsOrdered[i], kAccordRankWeights[i]),
];

const List<String> kCommonAccords = [
  'citrus',
  'woody',
  'aromatic',
  'fresh spicy',
  'warm spicy',
  'sweet',
  'fruity',
  'floral',
  'white floral',
  'powdery',
  'amber',
  'vanilla',
  'musky',
  'leather',
  'oud',
  'fresh',
  'aquatic',
  'green',
  'earthy',
  'rose',
  'tobacco',
  'lavender',
];
