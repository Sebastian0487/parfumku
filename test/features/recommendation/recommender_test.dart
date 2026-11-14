import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/core/catalog/catalog_perfume.dart';
import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';
import 'package:parfum_application_1/features/recommendation/domain/recommender.dart';
import 'package:parfum_application_1/features/recommendation/domain/scent_profile.dart';
import 'package:parfum_application_1/features/usage/domain/usage_entry.dart';

import '../../helpers/snapshots.dart';

int _id = 1000;

CatalogPerfume _cand(
  String name, {
  String brand = 'X',
  List<String> accords = const ['citrus'],
  BrandGroup group = BrandGroup.designer,
  String? gender = 'unisex',
  double popularity = 0.5,
  int? id,
}) => CatalogPerfume(
  id: id ?? _id++,
  name: name,
  brand: brand,
  gender: gender,
  brandGroup: group,
  ratingCount: 100,
  popularityScore: popularity,
  isPopular: true,
  accords: rankedAccords(accords),
  notes: const {},
);

const _fav = {BrandGroup.lokal, BrandGroup.timurTengah};

void main() {
  final owned = [
    snap(
      bottleId: 1,
      perfumeId: 1,
      name: 'Sauvage',
      brand: 'Dior',
      catalogId: 7,
      accords: ['citrus', 'aromatic'],
    ),
  ];
  final profile = buildScentProfile(bottles: owned, recentUsage: const []);

  List<Recommendation> similar(
    List<CatalogPerfume> c, {
    List<BottleSnapshot>? own,
    List<UsageEntryWithBottle> last7 = const [],
    String? gender,
    BrandGroup? group,
  }) => recommendSimilar(
    profile: profile,
    candidates: c,
    owned: own ?? owned,
    last7Days: last7,
    favorites: _fav,
    gender: gender,
    groupFilter: group,
  );

  test('owned catalog ids are excluded', () {
    final r = similar([_cand('Sauvage', brand: 'Dior', id: 7), _cand('Other')]);
    expect(r.map((x) => x.perfume.name), ['Other']);
  });

  test('manual owned perfume excludes catalog entry with same name+brand', () {
    final own = [
      ...owned,
      snap(
        bottleId: 2,
        perfumeId: 2,
        name: 'Orgsm',
        brand: 'HMNS',
        status: BottleStatus.sold,
      ),
    ];
    final r = similar([
      _cand('ORGSM', brand: 'hmns'),
      _cand('Other'),
    ], own: own);
    expect(r.map((x) => x.perfume.name), ['Other']);
  });

  test('favorite group ranks above identical non-favorite', () {
    final r = similar([
      _cand('Designer', group: BrandGroup.designer),
      _cand('Local', group: BrandGroup.lokal),
    ]);
    expect(r.first.perfume.name, 'Local');
  });

  test('a much better non-favorite match still beats a weak favorite', () {
    final r = similar([
      _cand(
        'Weak Local',
        group: BrandGroup.lokal,
        accords: ['oud', 'leather', 'citrus'],
      ),
      _cand('Strong Designer', accords: ['citrus', 'aromatic']),
    ]);
    expect(r.first.perfume.name, 'Strong Designer');
  });

  test('gender filter keeps matching and unisex', () {
    final r = similar([
      _cand('Him', gender: 'male'),
      _cand('Her', gender: 'female'),
      _cand('Both', gender: 'unisex'),
    ], gender: 'male');
    expect(r.map((x) => x.perfume.name).toSet(), {'Him', 'Both'});
  });

  test('group filter keeps only that group', () {
    final r = similar([
      _cand('L', group: BrandGroup.lokal),
      _cand('D'),
    ], group: BrandGroup.lokal);
    expect(r.map((x) => x.perfume.name), ['L']);
  });

  test('similar reason invites to smell, based on shared profile accords', () {
    expect(
      similar([
        _cand('Fresh', accords: ['citrus', 'aromatic']),
      ]).single.reason,
      'Kamu sering pakai aroma citrus & aromatic — layak dicium',
    );
    expect(
      similar([
        _cand('Mono', accords: ['citrus']),
      ]).single.reason,
      'Kamu sering pakai aroma citrus — layak dicium',
    );
    expect(
      similar([
        _cand('Far', accords: ['oud']),
      ]).single.reason,
      'Cocok dengan profil aromamu — layak dicium',
    );
  });

  group('feedback from the try list', () {
    final a = _cand('Alpha', accords: ['oud', 'leather'], id: 501);
    final b = _cand('Beta', accords: ['rose', 'powdery'], id: 502);
    final likedOud = _cand('Liked', accords: ['oud'], id: 601);
    final dislikedOud = _cand('Disliked', accords: ['oud'], id: 602);

    List<String> rank({
      List<CatalogPerfume> liked = const [],
      List<CatalogPerfume> disliked = const [],
      Set<int> excluded = const {},
    }) => recommendSimilar(
      profile: profile,
      candidates: [b, a],
      owned: owned,
      last7Days: const [],
      favorites: _fav,
      liked: liked,
      disliked: disliked,
      excludedCatalogIds: excluded,
    ).map((r) => r.perfume.name).toList();

    test('excluded catalog ids never appear', () {
      expect(rank(excluded: {501}), ['Beta']);
      expect(
        recommendNew(
          profile: profile,
          candidates: [
            _cand('W', accords: ['woody'], id: 700),
          ],
          owned: owned,
          favorites: _fav,
          rareAccords: rareAccords(profile),
          excludedCatalogIds: {700},
        ),
        isEmpty,
      );
    });

    test('a liked look-alike moves up, a disliked look-alike moves down', () {
      expect(rank(liked: [likedOud]).first, 'Alpha');
      expect(rank(disliked: [dislikedOud]).last, 'Alpha');
    });

    test('no feedback leaves scores unchanged', () {
      final plain = recommendSimilar(
        profile: profile,
        candidates: [a, b],
        owned: owned,
        last7Days: const [],
        favorites: _fav,
      );
      final empty = recommendSimilar(
        profile: profile,
        candidates: [a, b],
        owned: owned,
        last7Days: const [],
        favorites: _fav,
        liked: const [],
        disliked: const [],
      );
      expect(empty.map((r) => r.score), plain.map((r) => r.score));
    });

    test('feedbackProfile normalises accord weights', () {
      final f = feedbackProfile([likedOud, a]);
      expect(f.values.fold<double>(0, (s, v) => s + v), closeTo(1, 1e-9));
      expect(feedbackProfile(const []), isEmpty);
    });
  });

  test('empty collection gives no recommendations', () {
    final empty = buildScentProfile(bottles: const [], recentUsage: const []);
    expect(
      recommendSimilar(
        profile: empty,
        candidates: [_cand('A')],
        owned: const [],
        last7Days: const [],
        favorites: _fav,
      ),
      isEmpty,
    );
  });

  test('rareAccords picks accords missing from the profile', () {
    expect(rareAccords(profile), ['woody', 'fresh spicy', 'warm spicy']);
  });

  test('recommendNew only returns candidates led by a rare accord', () {
    final r = recommendNew(
      profile: profile,
      candidates: [
        _cand('Wood', accords: ['woody', 'citrus'], group: BrandGroup.lokal),
        _cand('Cit', accords: ['citrus', 'woody']),
        _cand('Spice', accords: ['warm spicy'], popularity: 0.9),
      ],
      owned: owned,
      favorites: _fav,
      rareAccords: rareAccords(profile),
    );
    expect(r.map((x) => x.perfume.name), ['Spice', 'Wood']);
    expect(r.last.reason, 'Keluar dari kebiasaan: aroma woody');
  });
}
