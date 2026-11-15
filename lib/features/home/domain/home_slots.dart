import 'dart:convert';

import '../../bottle/domain/bottle_shape.dart';
import '../../bottle/domain/scent_art.dart';
import '../../collection/domain/collection_models.dart';
import '../../usage/domain/usage_entry.dart';
import 'home_logic.dart';

const kMaxHomeSlots = 3;

class HomeSlot {
  const HomeSlot({
    required this.perfumeId,
    required this.shape,
    this.color,
    this.art,
  });

  final int perfumeId;
  final BottleShape shape;

  /// ARGB liquid colour; null = follow the perfume's scent family.
  final int? color;

  /// Stage art key, [kNoArt] for plain; null = follow the main accord.
  final String? art;
}

class HomeEntry {
  const HomeEntry({
    required this.bottle,
    required this.shape,
    this.color,
    this.art,
  });

  final BottleSnapshot bottle;
  final BottleShape shape;
  final int? color;
  final String? art;
}

String encodeSlots(List<HomeSlot> slots) => jsonEncode([
  for (final s in slots.take(kMaxHomeSlots))
    {
      'perfumeId': s.perfumeId,
      'shape': s.shape.name,
      if (s.color != null) 'color': s.color,
      if (s.art != null) 'art': s.art,
    },
]);

List<HomeSlot>? decodeSlots(String? json) {
  if (json == null || json.trim().isEmpty) return null;
  try {
    final list = jsonDecode(json);
    if (list is! List) return null;
    final slots = <HomeSlot>[
      for (final item in list)
        if (item is Map && item['perfumeId'] is int)
          HomeSlot(
            perfumeId: item['perfumeId'] as int,
            shape: BottleShape.fromName(item['shape'] as String?),
            color: item['color'] is int ? item['color'] as int : null,
            art: item['art'] is String ? item['art'] as String : null,
          ),
    ];
    return slots.isEmpty ? null : slots.take(kMaxHomeSlots).toList();
  } on FormatException {
    return null;
  }
}

List<HomeEntry> resolveHomeEntries({
  required List<HomeSlot>? slots,
  required List<BottleSnapshot> bottles,
  required List<UsageEntryWithBottle> last30Days,
}) {
  final ordered = quickSprayOrder(bottles, last30Days);
  BottleSnapshot? firstActive(int perfumeId) =>
      ordered.where((b) => b.perfumeId == perfumeId).firstOrNull;

  final chosen = <HomeEntry>[
    for (final s in slots ?? const <HomeSlot>[])
      if (firstActive(s.perfumeId) case final b?)
        HomeEntry(bottle: b, shape: s.shape, color: s.color, art: s.art),
  ];
  if (chosen.isNotEmpty) return chosen;

  final seen = <int>{};
  return [
    for (final b in ordered)
      if (seen.add(b.perfumeId)) HomeEntry(bottle: b, shape: BottleShape.kotak),
  ].take(kMaxHomeSlots).toList();
}
