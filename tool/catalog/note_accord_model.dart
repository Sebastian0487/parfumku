import 'package:parfum_application_1/core/domain/scent.dart';

import 'catalog_builder.dart';
import 'csv_mapping.dart';

typedef _Score = ({double lift, double weight});

class NoteAccordModel {
  NoteAccordModel._(this._byNote);

  final Map<String, Map<String, _Score>> _byNote;

  factory NoteAccordModel.train(
    Iterable<RawCatalogRow> rows, {
    int minNoteCount = 3,
  }) {
    final sums = <String, Map<String, double>>{};
    final counts = <String, int>{};
    final global = <String, double>{};
    var trained = 0;
    for (final row in rows) {
      if (row.accords.isEmpty) continue;
      trained++;
      final weights = rankedAccords(row.accords);
      for (final w in weights) {
        global[w.accord] = (global[w.accord] ?? 0) + w.weight;
      }
      for (final note in row.allNotes.toSet()) {
        counts[note] = (counts[note] ?? 0) + 1;
        final target = sums.putIfAbsent(note, () => {});
        for (final w in weights) {
          target[w.accord] = (target[w.accord] ?? 0) + w.weight;
        }
      }
    }
    return NoteAccordModel._({
      for (final e in sums.entries)
        if (counts[e.key]! >= minNoteCount)
          e.key: {
            for (final a in e.value.entries)
              a.key: (
                lift: (a.value / counts[e.key]!) / (global[a.key]! / trained),
                weight: a.value / counts[e.key]!,
              ),
          },
    });
  }

  Map<String, _Score>? _lookup(String note) =>
      _byNote[note] ??
      (note.contains(' ') ? _byNote[note.split(' ').last] : null);

  List<String> inferAccords(Iterable<String> notes) {
    final lift = <String, double>{};
    final weight = <String, double>{};
    for (final note in notes) {
      final vector = _lookup(note);
      if (vector == null) continue;
      for (final e in vector.entries) {
        lift[e.key] = (lift[e.key] ?? 0) + e.value.lift * e.value.weight;
        weight[e.key] = (weight[e.key] ?? 0) + e.value.weight;
      }
    }
    final ranked = lift.keys.toList()
      ..sort((a, b) {
        final byLift = lift[b]!.compareTo(lift[a]!);
        if (byLift != 0) return byLift;
        final byWeight = weight[b]!.compareTo(weight[a]!);
        return byWeight != 0 ? byWeight : a.compareTo(b);
      });
    return ranked.take(kMaxAccords).toList();
  }
}
