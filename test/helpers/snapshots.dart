import 'package:parfum_application_1/core/domain/scent.dart';
import 'package:parfum_application_1/features/collection/domain/collection_models.dart';

int _nextId = 1;

BottleSnapshot snap({
  int? bottleId,
  int? perfumeId,
  String name = 'P',
  String brand = 'B',
  BrandGroup group = BrandGroup.designer,
  int? catalogId,
  String? gender,
  double sizeMl = 100,
  double? remainingMl,
  BottleStatus status = BottleStatus.active,
  BottleKind kind = BottleKind.full,
  DateTime? startedAt,
  DateTime? lastUsedAt,
  DateTime? ignoredUntil,
  DateTime? purchaseDate,
  int? purchasePrice,
  List<String> accords = const ['woody'],
  Map<NoteLayer, List<String>> notes = const {},
}) {
  final id = bottleId ?? _nextId++;
  return BottleSnapshot(
    bottleId: id,
    perfumeId: perfumeId ?? id,
    perfumeName: name,
    brand: brand,
    brandGroup: group,
    catalogId: catalogId,
    gender: gender,
    sizeMl: sizeMl,
    remainingMl: remainingMl ?? sizeMl,
    mlPerSpray: 0.1,
    status: status,
    kind: kind,
    startedAt: startedAt ?? DateTime(2025, 1, 1),
    lastUsedAt: lastUsedAt,
    ignoredUntil: ignoredUntil,
    purchaseDate: purchaseDate,
    purchasePrice: purchasePrice,
    accords: rankedAccords(accords),
    notes: notes,
  );
}
