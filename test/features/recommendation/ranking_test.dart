import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_repository.dart';
import 'package:parfum_application_1/core/catalog/catalog_perfume.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/recommendation/domain/ranking.dart';

import '../../../tool/catalog/catalog_builder.dart';
import '../../helpers/snapshots.dart';
import '../../helpers/test_app.dart';

BuiltPerfume built(
  String name, {
  List<String> accords = const ['citrus'],
  Map<NoteLayer, List<String>> notes = const {},
}) => BuiltPerfume(
  name: name,
  brand: 'Merek',
  gender: 'unisex',
  ratingCount: 50,
  brandGroup: BrandGroup.designer,
  accords: accords,
  notes: notes,
)..isPopular = true;

RankingJob job({required bool fresh, bool owned = true}) => RankingJob(
  fresh: fresh,
  bottles: owned ? [snap(name: 'Milikku', accords: ['citrus'])] : const [],
  usage: const [],
  favorites: const {},
  weekAgo: DateTime(2026, 12, 13),
  excluded: const {},
  liked: const [],
  disliked: const [],
);

Future<List<CatalogPerfume>> Function({required bool withNotes}) loaderOf(
  CatalogRepository repo,
) =>
    ({required withNotes}) =>
        repo.loadRecommendationCandidates(withNotes: withNotes);

void main() {
  Future<CatalogRepository> repoWith(List<BuiltPerfume> items) async {
    final dbs = await TestDbs.create(catalogItems: items);
    addTearDown(dbs.close);
    return CatalogRepository(dbs.catalog);
  }

  test('similar ideas are capped at kIdeasLimit', () async {
    final repo = await repoWith([
      for (var i = 0; i < kIdeasLimit + 20; i++) built('Citrus $i'),
    ]);
    final result = await rankIdeas(job(fresh: false), loaderOf(repo));
    expect(result, hasLength(kIdeasLimit));
  });

  test('similar ideas keep notes, fresh ideas skip reading them', () async {
    final repo = await repoWith([
      built('Citrus Satu', notes: {NoteLayer.top: ['bergamot']}),
      built(
        'Woody Satu',
        accords: ['woody'],
        notes: {NoteLayer.base: ['cedar']},
      ),
    ]);
    final similar = await rankIdeas(job(fresh: false), loaderOf(repo));
    expect(
      similar.firstWhere((r) => r.perfume.name == 'Citrus Satu').perfume.notes,
      isNotEmpty,
    );
    final fresh = await rankIdeas(job(fresh: true), loaderOf(repo));
    expect(fresh.map((r) => r.perfume.name), ['Woody Satu']);
    expect(fresh.single.perfume.notes, isEmpty);
  });

  test('no collection means no ideas and no catalog reading', () async {
    final repo = await repoWith([built('Citrus Satu')]);
    expect(await rankIdeas(job(fresh: false, owned: false), loaderOf(repo)), isEmpty);
    expect(await rankIdeas(job(fresh: true, owned: false), loaderOf(repo)), isEmpty);
  });
}
