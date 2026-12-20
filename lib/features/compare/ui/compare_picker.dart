import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/search_field.dart';
import '../../collection/domain/collection_models.dart';
import '../../collection/ui/collection_providers.dart';
import '../domain/compare.dart';

Future<CompareSide> compareSideForBottle(
  WidgetRef ref,
  BottleSnapshot bottle,
) async {
  final id = bottle.catalogId;
  final catalog = id == null
      ? null
      : await (await ref.read(catalogRepositoryProvider.future)).getById(id);
  return sideFromBottle(bottle, catalog);
}

Future<CompareSide?> showComparePicker(BuildContext context) {
  return showModalBottomSheet<CompareSide>(
    context: context,
    isScrollControlled: true,
    builder: (_) => const _ComparePicker(),
  );
}

class _ComparePicker extends ConsumerStatefulWidget {
  const _ComparePicker();

  @override
  ConsumerState<_ComparePicker> createState() => _ComparePickerState();
}

class _ComparePickerState extends ConsumerState<_ComparePicker> {
  bool _fromCollection = true;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Padding(
        padding: EdgeInsets.only(
          left: AppTokens.gutter,
          right: AppTokens.gutter,
          top: AppTokens.spacingSm,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Column(
          children: [
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: true, label: Text('Koleksi')),
                ButtonSegment(value: false, label: Text('Katalog')),
              ],
              selected: {_fromCollection},
              onSelectionChanged: (s) =>
                  setState(() => _fromCollection = s.first),
            ),
            const SizedBox(height: AppTokens.spacingSm),
            if (!_fromCollection) ...[
              SearchField(
                autofocus: true,
                hintText: 'Cari parfum di katalog',
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: AppTokens.spacingSm),
            ],
            Expanded(
              child: _fromCollection
                  ? _CollectionList(onPick: _pickBottle)
                  : _CatalogList(query: _query),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickBottle(BottleSnapshot b) async {
    final side = await compareSideForBottle(ref, b);
    if (mounted) Navigator.of(context).pop(side);
  }
}

class _CollectionList extends ConsumerWidget {
  const _CollectionList({required this.onPick});

  final ValueChanged<BottleSnapshot> onPick;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
    final seen = <int>{};
    final perfumes = [
      for (final b in bottles)
        if (seen.add(b.perfumeId)) b,
    ];
    if (perfumes.isEmpty) {
      return const Center(child: Text('Koleksi masih kosong'));
    }
    return ListView(
      children: [
        for (final b in perfumes)
          ListTile(
            title: Text(b.perfumeName),
            subtitle: Text('${b.brand} · ${b.brandGroup.label}'),
            onTap: () => onPick(b),
          ),
      ],
    );
  }
}

class _CatalogList extends ConsumerWidget {
  const _CatalogList({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (query.trim().length < 2) {
      return const Center(child: Text('Ketik minimal 2 huruf'));
    }
    return ref
        .watch(catalogSearchProvider(query))
        .when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Gagal mencari: $e')),
          data: (items) => ListView(
            children: [
              for (final p in items)
                ListTile(
                  title: Text(p.name),
                  subtitle: Text('${p.brand} · ${p.brandGroup.label}'),
                  onTap: () => Navigator.of(context).pop(sideFromCatalog(p)),
                ),
            ],
          ),
        );
  }
}
