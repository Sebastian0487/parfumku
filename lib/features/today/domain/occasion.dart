import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';

enum Occasion {
  kerja('Kerja'),
  santai('Santai'),
  kencan('Kencan'),
  malam('Malam');

  const Occasion(this.label);
  final String label;

  static Occasion fromName(String name) =>
      Occasion.values.firstWhere((o) => o.name == name);
}

const _work = Occasion.kerja;
const _relax = Occasion.santai;
const _date = Occasion.kencan;
const _night = Occasion.malam;

const Map<String, Set<Occasion>> kAccordOccasions = {
  'citrus': {_work, _relax},
  'fresh': {_work, _relax},
  'aquatic': {_work, _relax},
  'green': {_work, _relax},
  'aromatic': {_work, _relax},
  'fresh spicy': {_work, _relax},
  'lavender': {_work, _relax},
  'sweet': {_date, _night},
  'vanilla': {_date, _night},
  'amber': {_date, _night},
  'warm spicy': {_date, _night},
  'oud': {_date, _night},
  'leather': {_date, _night},
  'tobacco': {_date, _night},
  'floral': {_work, _date},
  'white floral': {_work, _date},
  'rose': {_work, _date},
  'powdery': {_work, _date},
  'musky': {_work, _date},
  'fruity': {_relax, _date},
  'woody': {_work, _relax, _date, _night},
  'earthy': {_work, _relax, _date, _night},
};

Set<Occasion> inferOccasions(List<AccordWeight> accords) {
  final sorted = [...accords]..sort((a, b) => b.weight.compareTo(a.weight));
  final result = <Occasion>{
    for (final a in sorted.take(2)) ...?kAccordOccasions[a.accord],
  };
  return result.isEmpty ? Occasion.values.toSet() : result;
}

Set<Occasion> effectiveOccasions(
  BottleSnapshot bottle,
  Map<int, Set<Occasion>> userChoices,
) {
  final chosen = userChoices[bottle.perfumeId];
  return chosen != null && chosen.isNotEmpty
      ? chosen
      : inferOccasions(bottle.accords);
}
