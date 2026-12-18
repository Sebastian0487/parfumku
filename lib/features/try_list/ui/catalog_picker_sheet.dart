import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/search_field.dart';
import '../../collection/ui/collection_providers.dart';

Future<void> showCatalogPickerSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _CatalogPicker(),
  );
}

class _CatalogPicker extends ConsumerStatefulWidget {
  const _CatalogPicker();

  @override
  ConsumerState<_CatalogPicker> createState() => _CatalogPickerState();
}

class _CatalogPickerState extends ConsumerState<_CatalogPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = _query.trim().length < 2
        ? const AsyncValue.data(<Never>[])
        : ref.watch(catalogSearchProvider(_query));
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Padding(
        padding: EdgeInsets.only(
          left: AppTokens.spacingMd,
          right: AppTokens.spacingMd,
          top: AppTokens.spacingMd,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            SearchField(
              autofocus: true,
              hintText: 'Cari parfum yang mau dicoba',
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: AppTokens.spacingSm),
            Expanded(
              child: results.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Gagal mencari: $e')),
                data: (items) => ListView(
                  children: [
                    for (final p in items)
                      ListTile(
                        title: Text(p.name),
                        subtitle: Text('${p.brand} · ${p.brandGroup.label}'),
                        trailing: const Icon(Icons.add),
                        onTap: () async {
                          await ref.read(tryRepositoryProvider).add(p.id);
                          if (context.mounted) Navigator.of(context).pop();
                        },
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
