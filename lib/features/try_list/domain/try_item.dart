import 'package:flutter/widgets.dart' show IconData;
import 'package:flutter/material.dart' show Icons;

enum TryVerdict {
  like('Suka', Icons.thumb_up_alt_outlined),
  meh('Biasa', Icons.thumbs_up_down_outlined),
  dislike('Tidak suka', Icons.thumb_down_alt_outlined);

  const TryVerdict(this.label, this.icon);
  final String label;
  final IconData icon;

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
