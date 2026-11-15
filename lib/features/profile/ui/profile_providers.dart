import 'dart:ui' show Color;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../bottle/domain/bottle_shape.dart' show liquidColor;
import '../../bottle/domain/scent_art.dart';
import '../../home/domain/home_slots.dart';
import '../../insights/domain/scent_dna.dart';
import '../../recommendation/ui/recommendation_providers.dart';

final profileNameProvider = StreamProvider<String>(
  (ref) => ref.watch(settingsRepositoryProvider).watchProfileName(),
);

final profilePhotoProvider = StreamProvider<String?>(
  (ref) => ref.watch(settingsRepositoryProvider).watchProfilePhotoPath(),
);

final homeSlotsProvider = StreamProvider<List<HomeSlot>?>(
  (ref) => ref
      .watch(settingsRepositoryProvider)
      .watchHomeSlotsJson()
      .map(decodeSlots),
);

final homeEntriesProvider = Provider<List<HomeEntry>>(
  (ref) => resolveHomeEntries(
    slots: ref.watch(homeSlotsProvider).value,
    bottles: ref.watch(bottleSnapshotsProvider).value ?? const [],
    last30Days: ref.watch(recentUsageProvider).value ?? const [],
  ),
);

class HeroIndex extends Notifier<int> {
  @override
  int build() => 0;

  void show(int index) => state = index;
}

final heroIndexProvider = NotifierProvider<HeroIndex, int>(HeroIndex.new);

final currentHeroEntryProvider = Provider<HomeEntry?>((ref) {
  final entries = ref.watch(homeEntriesProvider);
  if (entries.isEmpty) return null;
  return entries[ref.watch(heroIndexProvider) % entries.length];
});

Color heroLiquidColor(HomeEntry entry) {
  if (entry.color case final c?) return Color(c);
  final main = entry.bottle.mainAccord;
  return liquidColor(main == null ? null : familyOf(main));
}

/// Asset path of the stage art, or null for the plain tinted stage.
String? heroArtPath(HomeEntry entry) {
  final key = entry.art ?? autoArtKey(entry.bottle.mainAccord);
  return key == null || key == kNoArt ? null : scentArtPath(key);
}

String initialsOf(String name) {
  final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
  final letters = parts.take(2).map((p) => p[0].toUpperCase()).join();
  return letters.isEmpty ? '?' : letters;
}
