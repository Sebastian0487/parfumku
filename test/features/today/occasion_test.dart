import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/today/domain/occasion.dart';

import '../../helpers/snapshots.dart';

void main() {
  test('infers occasions from the top two accords', () {
    expect(inferOccasions(rankedAccords(['citrus', 'fresh'])), {
      Occasion.kerja,
      Occasion.santai,
    });
    expect(inferOccasions(rankedAccords(['vanilla', 'floral'])), {
      Occasion.kencan,
      Occasion.malam,
      Occasion.kerja,
    });
    expect(inferOccasions(rankedAccords(['citrus', 'fresh', 'vanilla'])), {
      Occasion.kerja,
      Occasion.santai,
    });
  });

  test('woody, no accords, or unmapped accords fit every occasion', () {
    expect(inferOccasions(rankedAccords(['woody'])), Occasion.values.toSet());
    expect(inferOccasions(const []), Occasion.values.toSet());
    expect(
      inferOccasions(rankedAccords(['metallic'])),
      Occasion.values.toSet(),
    );
  });

  test('the user choice wins over the inferred occasions', () {
    final b = snap(perfumeId: 9, accords: ['citrus']);
    expect(
      effectiveOccasions(b, {
        9: {Occasion.malam},
      }),
      {Occasion.malam},
    );
    expect(effectiveOccasions(b, const {}), {Occasion.kerja, Occasion.santai});
  });
}
