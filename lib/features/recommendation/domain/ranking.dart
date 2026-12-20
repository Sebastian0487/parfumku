import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/domain/scent.dart';
import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';
import 'recommender.dart';
import 'scent_profile.dart';

/// Pemasok kandidat rekomendasi (parfum populer). [withNotes] false boleh
/// melewati pembacaan notes bila penilaiannya tidak memakainya.
typedef CandidateLoader =
    Future<List<CatalogPerfume>> Function({required bool withNotes});

/// Ide yang dihitung per tab; sesudah ini peringkat dianggap tidak relevan.
const kIdeasLimit = 100;

/// Banyak ide yang tampil sekali muat di tab Ide.
const kIdeasPageSize = 5;

/// Semua masukan satu perhitungan ide. Hanya berisi data kecil dan polos supaya
/// aman dikirim ke isolate; katalog dibaca di tempat perhitungan berjalan.
class RankingJob {
  const RankingJob({
    required this.fresh,
    required this.bottles,
    required this.usage,
    required this.favorites,
    required this.weekAgo,
    required this.excluded,
    required this.liked,
    required this.disliked,
    this.gender,
    this.group,
  });

  /// true: "Keluar dari kebiasaan"; false: "Sesuai seleramu".
  final bool fresh;
  final List<BottleSnapshot> bottles;
  final List<UsageEntryWithBottle> usage;
  final Set<BrandGroup> favorites;
  final DateTime weekAgo;
  final Set<int> excluded;
  final List<CatalogPerfume> liked;
  final List<CatalogPerfume> disliked;
  final String? gender;
  final BrandGroup? group;
}

/// Membuang dari hasil tersimpan ide yang kini tidak layak lagi (sudah
/// dimiliki atau masuk daftar Coba) agar tidak sempat tampil.
List<Recommendation> stillEligible(
  List<Recommendation> items,
  RankingJob job,
) {
  final ok = eligibleFor(
    owned: job.bottles,
    excluded: job.excluded,
    gender: job.gender,
    groupFilter: job.group,
  );
  return [
    for (final r in items)
      if (ok(r.perfume)) r,
  ];
}

/// Membaca kandidat lewat [load] lalu mengurutkannya; maksimal [kIdeasLimit].
/// Tab "Keluar dari kebiasaan" tidak memakai notes, jadi tidak dibaca (notes
/// pada hasilnya kosong). [log] menerima waktu tiap tahap (untuk diagnosis).
Future<List<Recommendation>> rankIdeas(
  RankingJob job,
  CandidateLoader load, {
  void Function(String message)? log,
}) async {
  final clock = Stopwatch()..start();
  final profile = buildScentProfile(
    bottles: job.bottles,
    recentUsage: job.usage,
  );
  if (profile.isEmpty) return const [];
  final candidates = await load(withNotes: !job.fresh);
  final loadedMs = clock.elapsedMilliseconds;
  List<Recommendation> done(List<Recommendation> r) {
    log?.call(
      'Ide ${job.fresh ? 'fresh' : 'similar'}: muat ${candidates.length} '
      'kandidat $loadedMs ms, nilai ${clock.elapsedMilliseconds - loadedMs} ms',
    );
    return r;
  }

  if (job.fresh) {
    return done(recommendNew(
      profile: profile,
      candidates: candidates,
      owned: job.bottles,
      favorites: job.favorites,
      rareAccords: rareAccords(profile),
      gender: job.gender,
      groupFilter: job.group,
      excludedCatalogIds: job.excluded,
      liked: job.liked,
      disliked: job.disliked,
      limit: kIdeasLimit,
    ));
  }
  return done(recommendSimilar(
    profile: profile,
    candidates: candidates,
    owned: job.bottles,
    last7Days: [
      for (final u in job.usage)
        if (u.entry.usedAt.isAfter(job.weekAgo)) u,
    ],
    favorites: job.favorites,
    gender: job.gender,
    groupFilter: job.group,
    excludedCatalogIds: job.excluded,
    liked: job.liked,
    disliked: job.disliked,
    limit: kIdeasLimit,
  ));
}
