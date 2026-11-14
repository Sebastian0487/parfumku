enum TryVerdict {
  like('Suka', '👍'),
  meh('Biasa', '😐'),
  dislike('Tidak suka', '👎');

  const TryVerdict(this.label, this.emoji);
  final String label;
  final String emoji;

  static TryVerdict? fromName(String? name) =>
      name == null ? null : TryVerdict.values.firstWhere((v) => v.name == name);
}

class TryItem {
  const TryItem({
    required this.id,
    required this.catalogId,
    required this.addedAt,
    this.verdict,
    this.note,
    this.triedAt,
    this.boughtAt,
  });

  final int id;
  final int catalogId;
  final DateTime addedAt;
  final TryVerdict? verdict;
  final String? note;
  final DateTime? triedAt;
  final DateTime? boughtAt;
}
