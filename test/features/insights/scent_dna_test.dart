import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/insights/domain/scent_dna.dart';
import 'package:parfum_application_1/features/recommendation/domain/scent_profile.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

List<UsageEntryWithBottle> spraysAt(List<int> hours) => [
  for (final h in hours)
    UsageEntryWithBottle(
      entry: UsageEntry(
        id: 0,
        sprays: 1,
        ml: 0.1,
        usedAt: DateTime(2026, 11, 10, h),
      ),
      bottleId: 1,
      perfumeId: 1,
    ),
];

void main() {
  test('familyOf maps accords to families', () {
    expect(familyOf('vanilla'), ScentFamily.manis);
    expect(familyOf('citrus'), ScentFamily.segar);
    expect(familyOf('oud'), ScentFamily.kayu);
    expect(familyOf('metallic'), isNull);
  });

  test('dnaSlices keeps six slices and merges the rest into "lainnya"', () {
    final slices = dnaSlices({for (var i = 0; i < 8; i++) 'a$i': 1 / 8});
    expect(slices, hasLength(7));
    expect(slices.last.accord, 'lainnya');
    expect(slices.last.share, closeTo(2 / 8, 1e-9));
    expect(dnaSlices({'vanilla': 0.6, 'citrus': 0.4}).map((s) => s.accord), [
      'vanilla',
      'citrus',
    ]);
  });

  test('familyShares normalises and ignores unknown accords', () {
    final f = familyShares({
      'vanilla': 0.3,
      'sweet': 0.3,
      'citrus': 0.2,
      'metallic': 0.2,
    });
    expect(f[ScentFamily.manis], closeTo(0.75, 1e-9));
    expect(f[ScentFamily.segar], closeTo(0.25, 1e-9));
  });

  test('wearTime uses a 60% threshold weighted by sprays', () {
    expect(wearTime(spraysAt([20, 21, 22, 10])), WearTime.malam);
    expect(wearTime(spraysAt([10, 11, 20])), WearTime.siang);
    expect(wearTime(spraysAt([10, 20])), WearTime.kapanSaja);
    expect(wearTime(const []), WearTime.kapanSaja);
    expect(wearTime(spraysAt([4])), WearTime.malam);
    expect(wearTime(spraysAt([5])), WearTime.siang);
  });

  test('dnaSentence', () {
    expect(
      dnaSentence({
        ScentFamily.hangat: 0.5,
        ScentFamily.manis: 0.3,
        ScentFamily.segar: 0.2,
      }, WearTime.malam),
      'Kamu pencinta aroma hangat & manis, paling sering memakai parfum di malam hari.',
    );
    expect(
      dnaSentence({ScentFamily.segar: 1}, WearTime.kapanSaja),
      'Kamu pencinta aroma segar, memakai parfum kapan saja.',
    );
    expect(
      dnaSentence({ScentFamily.bunga: 1}, WearTime.siang),
      'Kamu pencinta aroma bunga, paling sering memakai parfum di siang hari.',
    );
  });

  test('buildScentDna', () {
    expect(
      buildScentDna(const ScentProfile(accords: {}, notes: {}), const []),
      isNull,
    );
    final dna = buildScentDna(
      const ScentProfile(accords: {'vanilla': 0.6, 'citrus': 0.4}, notes: {}),
      spraysAt([21, 22]),
    )!;
    expect(dna.slices.first.accord, 'vanilla');
    expect(dna.sentence, contains('manis & segar'));
    expect(dna.sentence, contains('malam hari'));
  });
}
