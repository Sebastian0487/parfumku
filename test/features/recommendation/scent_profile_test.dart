import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/recommendation/domain/scent_profile.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

UsageEntryWithBottle _use(int bottleId, double ml) => UsageEntryWithBottle(
  entry: UsageEntry(id: 0, sprays: 1, ml: ml, usedAt: DateTime(2026, 11, 1)),
  bottleId: bottleId,
  perfumeId: bottleId,
);

void main() {
  final a = snap(bottleId: 101, accords: ['citrus']);
  final b = snap(bottleId: 102, accords: ['woody']);

  test('without usage the profile is the collection only', () {
    final p = buildScentProfile(bottles: [a, b], recentUsage: const []);
    expect(p.accords['citrus'], closeTo(0.5, 1e-9));
    expect(p.accords['woody'], closeTo(0.5, 1e-9));
  });

  test('recent usage weighs 60%', () {
    final p = buildScentProfile(bottles: [a, b], recentUsage: [_use(102, 2)]);
    expect(p.accords['woody'], closeTo(0.8, 1e-9));
    expect(p.accords['citrus'], closeTo(0.2, 1e-9));
  });

  test('sold bottles are not part of the profile', () {
    final sold = snap(
      bottleId: 103,
      accords: ['oud'],
      status: BottleStatus.sold,
    );
    final p = buildScentProfile(
      bottles: [a, b, sold],
      recentUsage: [_use(103, 5)],
    );
    expect(p.accords.containsKey('oud'), isFalse);
    expect(p.accords['citrus'], closeTo(0.5, 1e-9));
  });

  test('notes are part of the profile', () {
    final withNotes = snap(bottleId: 104, accords: ['citrus'], notes: const {});
    final p = buildScentProfile(bottles: [withNotes], recentUsage: const []);
    expect(p.notes, isEmpty);
    expect(p.isEmpty, isFalse);
  });
}
