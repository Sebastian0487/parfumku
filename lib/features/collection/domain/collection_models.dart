import '../../../core/domain/scent.dart';

enum BottleStatus {
  active('Aktif'),
  empty('Habis'),
  sold('Terjual');

  const BottleStatus(this.label);
  final String label;

  static BottleStatus fromName(String name) =>
      BottleStatus.values.firstWhere((s) => s.name == name);
}

/// Jenis wadah: botol penuh, dekan (isi ulang kecil), atau sampel (vial/tester).
enum BottleKind {
  full('Botol penuh'),
  decant('Dekan'),
  sample('Sampel');

  const BottleKind(this.label);
  final String label;

  static BottleKind fromName(String name) => BottleKind.values.firstWhere(
    (k) => k.name == name,
    orElse: () => BottleKind.full,
  );
}

class BottleSnapshot {
  const BottleSnapshot({
    required this.bottleId,
    required this.perfumeId,
    required this.perfumeName,
    required this.brand,
    required this.brandGroup,
    this.catalogId,
    this.gender,
    required this.sizeMl,
    required this.remainingMl,
    required this.mlPerSpray,
    required this.status,
    this.kind = BottleKind.full,
    required this.startedAt,
    this.lastUsedAt,
    this.ignoredUntil,
    this.purchasePrice,
    this.purchaseDate,
    this.store,
    required this.accords,
    required this.notes,
  });

  final int bottleId;
  final int perfumeId;
  final String perfumeName;
  final String brand;
  final BrandGroup brandGroup;
  final int? catalogId;
  final String? gender;
  final double sizeMl;
  final double remainingMl;
  final double mlPerSpray;
  final BottleStatus status;
  final BottleKind kind;
  final DateTime startedAt;
  final DateTime? lastUsedAt;
  final DateTime? ignoredUntil;
  final int? purchasePrice;
  final DateTime? purchaseDate;
  final String? store;
  final List<AccordWeight> accords;
  final Map<NoteLayer, List<String>> notes;

  bool get isActive => status == BottleStatus.active;

  bool get isFull => kind == BottleKind.full;

  /// Dekan atau sampel.
  bool get isSmall => kind != BottleKind.full;

  double get remainingFraction => sizeMl <= 0 ? 0 : remainingMl / sizeMl;

  String? get mainAccord {
    if (accords.isEmpty) return null;
    return accords.reduce((a, b) => b.weight > a.weight ? b : a).accord;
  }

  String get label => '$brand $perfumeName';
}
