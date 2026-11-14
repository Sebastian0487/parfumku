import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/section_header.dart';
import '../../bottle/domain/bottle_shape.dart';
import '../../bottle/ui/animated_bottle.dart';
import '../../home/domain/home_slots.dart';
import 'profile_providers.dart';

class HomePrefsScreen extends ConsumerStatefulWidget {
  const HomePrefsScreen({super.key});

  @override
  ConsumerState<HomePrefsScreen> createState() => _HomePrefsScreenState();
}

class _HomePrefsScreenState extends ConsumerState<HomePrefsScreen> {
  List<HomeSlot>? _slots;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// Chosen perfumes first, topped up with others so 3 checkboxes always show.
  List<int> _quickPicks(List<HomeSlot> slots, Map<int, String> perfumes) {
    final ids = [
      for (final s in slots)
        if (perfumes.containsKey(s.perfumeId)) s.perfumeId,
    ];
    for (final id in perfumes.keys) {
      if (ids.length >= kMaxHomeSlots) break;
      if (!ids.contains(id)) ids.add(id);
    }
    return ids;
  }

  List<HomeSlot> _current() =>
      _slots ??
      [
        for (final e in ref.read(homeEntriesProvider))
          HomeSlot(perfumeId: e.bottle.perfumeId, shape: e.shape),
      ];

  void _toggle(int perfumeId) {
    final slots = [..._current()];
    final index = slots.indexWhere((s) => s.perfumeId == perfumeId);
    if (index >= 0) {
      slots.removeAt(index);
    } else if (slots.length < kMaxHomeSlots) {
      slots.add(HomeSlot(perfumeId: perfumeId, shape: BottleShape.kotak));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maksimal 3 parfum di Beranda')),
      );
      return;
    }
    setState(() => _slots = slots);
  }

  void _setShape(int perfumeId, BottleShape shape) => setState(
    () => _slots = [
      for (final s in _current())
        s.perfumeId == perfumeId
            ? HomeSlot(perfumeId: perfumeId, shape: shape)
            : s,
    ],
  );

  Future<void> _save() async {
    await ref
        .read(settingsRepositoryProvider)
        .setHomeSlotsJson(encodeSlots(_current()));
    ref.read(heroIndexProvider.notifier).show(0);
    if (mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(homeEntriesProvider);
    final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
    final perfumes = <int, String>{
      for (final b in bottles)
        if (b.isActive) b.perfumeId: b.label,
    };
    final slots = _current();
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Preferensi Beranda')),
      body: perfumes.isEmpty
          ? const EmptyState(message: 'Tambah parfum ke koleksi dulu.')
          : ListView(
              padding: const EdgeInsets.all(AppTokens.spacingMd),
              children: [
                Text(
                  'Pilih sampai 3 parfum untuk Beranda, lalu pilih bentuk botolnya.',
                  style: text.bodyLarge,
                ),
                const SectionHeader('Tampil di Beranda'),
                if (slots.isEmpty)
                  const Text(
                    'Belum ada pilihan — Beranda memakai 3 parfum yang paling sering dipakai.',
                  ),
                for (var i = 0; i < slots.length; i++)
                  if (perfumes[slots[i].perfumeId] case final label?)
                    _SlotTile(
                      index: i,
                      label: label,
                      shape: slots[i].shape,
                      onShape: (s) => _setShape(slots[i].perfumeId, s),
                      onRemove: () => _toggle(slots[i].perfumeId),
                    ),
                const SectionHeader('Koleksi aktif'),
                for (final id in _quickPicks(slots, perfumes))
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: slots.any((s) => s.perfumeId == id),
                    title: Text(perfumes[id]!),
                    onChanged: (_) => _toggle(id),
                  ),
                const SizedBox(height: AppTokens.spacingSm),
                DropdownMenu<int>(
                  controller: _search,
                  expandedInsets: EdgeInsets.zero,
                  enableFilter: true,
                  requestFocusOnTap: true,
                  menuHeight: 320,
                  leadingIcon: const Icon(Icons.search),
                  label: const Text('Cari parfum lain di koleksi'),
                  dropdownMenuEntries: [
                    for (final e in perfumes.entries)
                      if (!slots.any((s) => s.perfumeId == e.key))
                        DropdownMenuEntry(value: e.key, label: e.value),
                  ],
                  onSelected: (id) {
                    if (id == null) return;
                    _toggle(id);
                    _search.clear();
                    FocusScope.of(context).unfocus();
                  },
                ),
                const SizedBox(height: AppTokens.spacingLg),
                FilledButton(onPressed: _save, child: const Text('Simpan')),
              ],
            ),
    );
  }
}

class _SlotTile extends StatelessWidget {
  const _SlotTile({
    required this.index,
    required this.label,
    required this.shape,
    required this.onShape,
    required this.onRemove,
  });

  final int index;
  final String label;
  final BottleShape shape;
  final ValueChanged<BottleShape> onShape;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${index + 1}. $label',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: 'Keluarkan dari Beranda',
                icon: const Icon(Icons.close),
                onPressed: onRemove,
              ),
            ],
          ),
          SizedBox(
            height: 112,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                for (final s in BottleShape.values)
                  Padding(
                    padding: const EdgeInsets.only(right: AppTokens.spacingSm),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                      onTap: () => onShape(s),
                      child: Container(
                        width: 76,
                        padding: const EdgeInsets.all(AppTokens.spacingXs),
                        decoration: BoxDecoration(
                          color: s == shape ? AppTokens.pear : AppTokens.card,
                          borderRadius: BorderRadius.circular(
                            AppTokens.radiusMd,
                          ),
                          border: Border.all(
                            color: s == shape ? AppTokens.ink : AppTokens.rule,
                            width: s == shape ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: FittedBox(
                                child: AnimatedBottle(
                                  shape: s,
                                  fraction: 0.6,
                                  color: AppTokens.familyLainnya,
                                  height: 120,
                                  showPercent: false,
                                ),
                              ),
                            ),
                            Text(
                              s.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
