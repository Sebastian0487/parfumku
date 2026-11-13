import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';

final catalogSearchProvider = FutureProvider.autoDispose
    .family<List<CatalogPerfume>, String>((ref, query) async {
      final repo = await ref.watch(catalogRepositoryProvider.future);
      return repo.search(query);
    });

final accordOptionsProvider = FutureProvider<List<String>>((ref) async {
  final repo = await ref.watch(catalogRepositoryProvider.future);
  final fromCatalog = await repo.allAccords();
  return {...kCommonAccords, ...fromCatalog.take(40)}.toList();
});
