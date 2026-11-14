import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/db/db_providers.dart';
import '../domain/try_item.dart';

class TryEntry {
  const TryEntry({required this.item, this.perfume});

  final TryItem item;
  final CatalogPerfume? perfume;
}

final tryItemsProvider = StreamProvider<List<TryItem>>(
  (ref) => ref.watch(tryRepositoryProvider).watchAll(),
);

final tryEntriesProvider = FutureProvider<List<TryEntry>>((ref) async {
  final items = await ref.watch(tryItemsProvider.future);
  final catalog = await ref.watch(catalogRepositoryProvider.future);
  final perfumes = await catalog.getByIds(items.map((i) => i.catalogId));
  return [
    for (final i in items) TryEntry(item: i, perfume: perfumes[i.catalogId]),
  ];
});
