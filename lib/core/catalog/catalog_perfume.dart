import '../domain/scent.dart';

class CatalogPerfume {
  const CatalogPerfume({
    required this.id,
    required this.name,
    required this.brand,
    this.gender,
    required this.brandGroup,
    required this.ratingCount,
    this.priceIdr,
    this.sizeMl,
    this.year,
    this.longevity,
    this.sillage,
    this.seasons,
    required this.popularityScore,
    required this.isPopular,
    required this.accords,
    required this.notes,
    this.accordsInferred = false,
  });

  final int id;
  final String name;
  final String brand;
  final String? gender;
  final BrandGroup brandGroup;
  final int ratingCount;
  final int? priceIdr;
  final double? sizeMl;
  final int? year;
  final double? longevity;
  final double? sillage;
  final Seasons? seasons;
  final double popularityScore;
  final bool isPopular;
  final List<AccordWeight> accords;
  final Map<NoteLayer, List<String>> notes;
  final bool accordsInferred;

  List<String> get accordNames => [for (final a in accords) a.accord];
}
