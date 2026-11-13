class UsageEntry {
  const UsageEntry({
    required this.id,
    required this.sprays,
    required this.ml,
    required this.usedAt,
  });

  final int id;
  final int sprays;
  final double ml;
  final DateTime usedAt;
}

class UsageEntryWithBottle {
  const UsageEntryWithBottle({
    required this.entry,
    required this.bottleId,
    required this.perfumeId,
  });

  final UsageEntry entry;
  final int bottleId;
  final int perfumeId;
}
