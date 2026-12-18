import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/catalog/catalog_perfume.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/domain/scent.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/search_field.dart';
import '../../../core/widgets/section_header.dart';
import 'accord_picker.dart';
import 'bottle_form.dart';
import 'collection_providers.dart';
import 'perfume_badge.dart';

class AddPerfumeScreen extends ConsumerStatefulWidget {
  const AddPerfumeScreen({super.key, this.onSaved, this.initial});

  final VoidCallback? onSaved;
  final CatalogPerfume? initial;

  @override
  ConsumerState<AddPerfumeScreen> createState() => _AddPerfumeScreenState();
}

class _AddPerfumeScreenState extends ConsumerState<AddPerfumeScreen> {
  String _query = '';
  late CatalogPerfume? _selected = widget.initial;
  bool _manual = false;
  final _manualKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _brand = TextEditingController();
  BrandGroup _group = BrandGroup.lokal;
  String? _gender;
  List<String> _accords = [];

  @override
  void dispose() {
    _name.dispose();
    _brand.dispose();
    super.dispose();
  }

  Future<void> _save(BottleFormData bottle) async {
    if (_manual && !(_manualKey.currentState?.validate() ?? false)) return;
    final repo = ref.read(collectionRepositoryProvider);
    final selected = _selected;
    final perfumeId = selected != null
        ? await repo.addPerfume(
            name: selected.name,
            brand: selected.brand,
            catalogId: selected.id,
            gender: selected.gender,
            brandGroup: selected.brandGroup,
            accordsOrdered: selected.accordNames,
            notes: selected.notes,
          )
        : await repo.addPerfume(
            name: _name.text.trim(),
            brand: _brand.text.trim(),
            gender: _gender,
            brandGroup: _group,
            accordsOrdered: _accords,
            notes: const {},
          );
    await repo.addBottle(
      perfumeId: perfumeId,
      sizeMl: bottle.sizeMl,
      initialMl: bottle.initialMl,
      mlPerSpray: bottle.mlPerSpray,
      startedAt: bottle.startedAt,
      purchasePrice: bottle.purchasePrice,
      purchaseDate: bottle.purchaseDate,
      store: bottle.store,
    );
    if (!mounted) return;
    if (widget.onSaved != null) {
      widget.onSaved!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah parfum')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTokens.gutter),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_selected == null && !_manual) ..._buildSearch(),
            if (_selected != null) ..._buildSelected(_selected!),
            if (_manual) ..._buildManual(),
            if (_selected != null || _manual) ...[
              const SectionHeader('Botol'),
              BottleForm(onSubmit: _save),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSearch() {
    final results = _query.trim().length < 2
        ? const AsyncValue<List<CatalogPerfume>>.data([])
        : ref.watch(catalogSearchProvider(_query));
    return [
      SearchField(
        fieldKey: const Key('catalogSearchField'),
        autofocus: true,
        hintText: 'Cari nama atau merek parfum',
        onChanged: (v) => setState(() => _query = v),
      ),
      const SizedBox(height: AppTokens.spacingSm),
      ...results.when(
        data: (items) => [
          for (final p in items) ...[
            GlowCard(
              onTap: () => setState(() => _selected = p),
              padding: const EdgeInsets.all(AppTokens.spacing12),
              child: Row(
                children: [
                  PerfumeBadge(
                    color: perfumeColor(
                      p.accordNames.isEmpty ? null : p.accordNames.first,
                    ),
                  ),
                  const SizedBox(width: AppTokens.spacing12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          p.name,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          '${p.brand} · ${p.brandGroup.label}',
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppTokens.inkMuted),
                        ),
                        if (p.accordNames.isNotEmpty)
                          Text(
                            p.accordNames.take(2).join(', '),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spacing12),
          ],
          if (_query.trim().length >= 2 && items.isEmpty)
            const ListTile(title: Text('Tidak ada hasil')),
        ],
        loading: () => [const LinearProgressIndicator()],
        error: (e, _) => [ListTile(title: Text('Gagal mencari: $e'))],
      ),
      const SizedBox(height: AppTokens.spacingSm),
      TextButton.icon(
        onPressed: () => setState(() {
          _manual = true;
          _name.text = _query.trim();
        }),
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Tidak ketemu? Tambah manual'),
      ),
    ];
  }

  List<Widget> _buildSelected(CatalogPerfume p) => [
    ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(p.name, style: Theme.of(context).textTheme.titleLarge),
      subtitle: Text('${p.brand} · ${p.brandGroup.label}'),
      trailing: TextButton(
        onPressed: () => setState(() => _selected = null),
        child: const Text('Ganti'),
      ),
    ),
    Wrap(
      spacing: AppTokens.spacingSm,
      runSpacing: AppTokens.spacingSm,
      children: [for (final a in p.accordNames) Chip(label: Text(a))],
    ),
  ];

  List<Widget> _buildManual() {
    final options = ref.watch(accordOptionsProvider).value ?? kCommonAccords;
    return [
      Form(
        key: _manualKey,
        child: Column(
          children: [
            TextFormField(
              key: const Key('manualNameField'),
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nama parfum'),
              validator: (v) => (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
            ),
            const SizedBox(height: AppTokens.spacingMd),
            TextFormField(
              key: const Key('manualBrandField'),
              controller: _brand,
              decoration: const InputDecoration(labelText: 'Merek'),
              validator: (v) => (v ?? '').trim().isEmpty ? 'Wajib diisi' : null,
            ),
          ],
        ),
      ),
      const SectionHeader('Asal merek'),
      Wrap(
        spacing: AppTokens.spacingSm,
        children: [
          for (final g in BrandGroup.values)
            ChoiceChip(
              label: Text(g.label),
              selected: _group == g,
              onSelected: (_) => setState(() => _group = g),
            ),
        ],
      ),
      const SectionHeader('Untuk'),
      Wrap(
        spacing: AppTokens.spacingSm,
        children: [
          for (final (value, label) in const [
            ('male', 'Pria'),
            ('female', 'Wanita'),
            ('unisex', 'Unisex'),
          ])
            ChoiceChip(
              label: Text(label),
              selected: _gender == value,
              onSelected: (on) => setState(() => _gender = on ? value : null),
            ),
        ],
      ),
      const SectionHeader('Aroma utama (pilih berurutan, maks 5)'),
      AccordPicker(
        options: options,
        selected: _accords,
        onChanged: (v) => setState(() => _accords = v),
      ),
    ];
  }
}
