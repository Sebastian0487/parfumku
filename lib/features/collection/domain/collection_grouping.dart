import 'collection_models.dart';

class PerfumeGroup {
  const PerfumeGroup(this.perfumeId, this.bottles);

  final int perfumeId;
  final List<BottleSnapshot> bottles;

  BottleSnapshot get first => bottles.first;
}

List<PerfumeGroup> groupByPerfume(
  List<BottleSnapshot> bottles, {
  required bool active,
}) {
  final grouped = <int, List<BottleSnapshot>>{};
  for (final b in bottles.where((b) => b.isActive == active)) {
    grouped.putIfAbsent(b.perfumeId, () => []).add(b);
  }
  final groups = [
    for (final e in grouped.entries) PerfumeGroup(e.key, e.value),
  ];
  groups.sort(
    (a, b) =>
        a.first.label.toLowerCase().compareTo(b.first.label.toLowerCase()),
  );
  return groups;
}
