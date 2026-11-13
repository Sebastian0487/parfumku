import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/data/collection_repository.dart';
import 'package:parfum_application_1/features/recommendation/ui/recommendation_providers.dart';

import '../../../tool/catalog/catalog_builder.dart';
import '../../helpers/test_app.dart';

void main() {
  test('recommendationsProvider computes results end-to-end', () async {
    final dbs = await TestDbs.create(
      catalogItems: [
        BuiltPerfume(
          name: 'Citrus Local',
          brand: 'Lokalan',
          ratingCount: 50,
          brandGroup: BrandGroup.lokal,
          accords: const ['citrus', 'fresh'],
          notes: const {},
        )..isPopular = true,
        BuiltPerfume(
            name: 'Oud Bomb',
            brand: 'Arabia',
            ratingCount: 50,
            brandGroup: BrandGroup.timurTengah,
            accords: const ['woody', 'oud'],
            notes: const {},
          )
          ..isPopular = true
          ..popularityScore = 1,
      ],
    );
    addTearDown(dbs.close);
    await CollectionRepository(dbs.app)
        .addPerfume(
          name: 'Sauvage',
          brand: 'Dior',
          brandGroup: BrandGroup.designer,
          accordsOrdered: ['citrus', 'aromatic'],
          notes: const {},
        )
        .then(
          (id) => CollectionRepository(dbs.app).addBottle(
            perfumeId: id,
            sizeMl: 100,
            initialMl: 100,
            startedAt: DateTime(2026, 1, 1),
          ),
        );

    final container = ProviderContainer(overrides: dbs.overrides);
    addTearDown(container.dispose);

    final sub = container.listen(
      recommendationsProvider((gender: null, group: null)),
      (_, _) {},
    );
    addTearDown(sub.close);
    final result = await container.read(
      recommendationsProvider((gender: null, group: null)).future,
    );

    expect(result.similar.first.perfume.name, 'Citrus Local');
    expect(result.fresh.map((r) => r.perfume.name), contains('Oud Bomb'));
  });
}
