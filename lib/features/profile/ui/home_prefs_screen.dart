import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/glow_card.dart';
import '../../../core/widgets/section_header.dart';
import '../../bottle/domain/bottle_shape.dart';
import '../../bottle/domain/scent_art.dart';
import '../../bottle/ui/animated_bottle.dart';
import '../../collection/domain/collection_models.dart';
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
          HomeSlot(
            perfumeId: e.bottle.perfumeId,
            shape: e.shape,
            color: e.color,
            art: e.art,
          ),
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
    _persist();
  }

  void _edit(HomeSlot slot) => setState(
    () => _slots = [
      for (final s in _current()) s.perfumeId == slot.perfumeId ? slot : s,
    ],
  );

  Future<void> _persist() async {
    await ref
        .read(settingsRepositoryProvider)
        .setHomeSlotsJson(encodeSlots(_current()));
    ref.read(heroIndexProvider.notifier).show(0);
  }

  Future<void> _save(String label) async {
    await _persist();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('$label tersimpan')));
  }

  Future<void> _pickShape(HomeSlot slot, Color color) async {
    final shape = await showModalBottomSheet<BottleShape>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (c) => _ShapeSheet(current: slot.shape, color: color),
    );
    if (shape != null) {
      _edit(
        HomeSlot(
          perfumeId: slot.perfumeId,
          shape: shape,
          color: slot.color,
          art: slot.art,
        ),
      );
    }
  }

  Future<void> _pickColor(HomeSlot slot) async {
    final picked = await showModalBottomSheet<_ColorChoice>(
      context: context,
      showDragHandle: true,
      builder: (c) => _ColorSheet(current: slot.color),
    );
    if (picked != null) {
      _edit(
        HomeSlot(
          perfumeId: slot.perfumeId,
          shape: slot.shape,
          color: picked.argb,
          art: slot.art,
        ),
      );
    }
  }

  Future<void> _pickArt(HomeSlot slot, String? autoKey) async {
    final picked = await showModalBottomSheet<_ArtChoice>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (c) => _ArtSheet(current: slot.art, autoKey: autoKey),
    );
    if (picked != null) {
      _edit(
        HomeSlot(
          perfumeId: slot.perfumeId,
          shape: slot.shape,
          color: slot.color,
          art: picked.key,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(homeEntriesProvider);
    final bottles = ref.watch(bottleSnapshotsProvider).value ?? const [];
    final perfumes = <int, String>{
      for (final b in bottles)
        if (b.isActive) b.perfumeId: b.label,
    };
    final firstBottle = <int, BottleSnapshot>{
      for (final b in bottles.reversed)
        if (b.isActive) b.perfumeId: b,
    };
    final slots = _current();
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Preferensi Beranda')),
      body: perfumes.isEmpty
          ? const EmptyState(message: 'Tambah parfum ke koleksi dulu.')
          : ListView(
              padding: const EdgeInsets.all(AppTokens.gutter),
              children: [
                Text(
                  'Pilih sampai 3 parfum untuk Beranda, lalu atur botol dan warnanya.',
                  style: text.bodyLarge,
                ),
                const SectionHeader('Tampil di Beranda'),
                if (slots.isEmpty)
                  const Text(
                    'Belum ada pilihan — Beranda memakai 3 parfum yang paling sering dipakai.',
                  ),
                for (var i = 0; i < slots.length; i++)
                  if (perfumes[slots[i].perfumeId] case final label?)
                    Builder(
                      builder: (context) {
                        final slot = slots[i];
                        final color = slot.color != null
                            ? Color(slot.color!)
                            : heroLiquidColor(
                                HomeEntry(
                                  bottle: firstBottle[slot.perfumeId]!,
                                  shape: slot.shape,
                                ),
                              );
                        return _SlotTile(
                          index: i,
                          label: label,
                          slot: slot,
                          color: color,
                          onPickShape: () => _pickShape(slot, color),
                          onPickColor: () => _pickColor(slot),
                          onPickArt: () => _pickArt(
                            slot,
                            autoArtKey(firstBottle[slot.perfumeId]!.mainAccord),
                          ),
                          onSave: () => _save(label),
                          onRemove: () => _toggle(slot.perfumeId),
                        );
                      },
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
              ],
            ),
    );
  }
}

class _SlotTile extends StatelessWidget {
  const _SlotTile({
    required this.index,
    required this.label,
    required this.slot,
    required this.color,
    required this.onPickShape,
    required this.onPickColor,
    required this.onPickArt,
    required this.onSave,
    required this.onRemove,
  });

  final int index;
  final String label;
  final HomeSlot slot;
  final Color color;
  final VoidCallback onPickShape;
  final VoidCallback onPickColor;
  final VoidCallback onPickArt;
  final VoidCallback onSave;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppTokens.spacing12),
      child: GlowCard(
        padding: const EdgeInsets.all(AppTokens.spacing12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnimatedBottle(
                  shape: slot.shape,
                  fraction: 0.7,
                  color: color,
                  height: 64,
                  showPercent: false,
                ),
                const SizedBox(width: AppTokens.spacingSm),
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
            const SizedBox(height: AppTokens.spacingSm),
            Row(
              children: [
                _ActionBox(
                  icon: Icons.local_drink_outlined,
                  label: 'Pilih\nbotol',
                  onTap: onPickShape,
                ),
                const SizedBox(width: AppTokens.spacingSm),
                _ActionBox(
                  icon: Icons.palette_outlined,
                  label: 'Pilih\nwarna',
                  onTap: onPickColor,
                ),
                const SizedBox(width: AppTokens.spacingSm),
                _ActionBox(
                  icon: Icons.wallpaper_outlined,
                  label: 'Pilih\nlatar',
                  onTap: onPickArt,
                ),
                const SizedBox(width: AppTokens.spacingSm),
                _ActionBox(
                  icon: Icons.check_rounded,
                  label: 'Simpan\nubahan',
                  onTap: onSave,
                  primary: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionBox extends StatelessWidget {
  const _ActionBox({
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final fg = primary ? AppTokens.onBrand : AppTokens.brandDeep;
    final radius = BorderRadius.circular(AppTokens.radiusMd);
    return Expanded(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: primary ? null : AppTokens.surfaceTint,
          gradient: primary ? AppTokens.gBrandDeep : null,
          borderRadius: radius,
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppTokens.spacingSm + 2,
                horizontal: AppTokens.spacingXs,
              ),
              child: Column(
                children: [
                  Icon(icon, size: 22, color: fg),
                  const SizedBox(height: AppTokens.spacingXs),
                  Text(
                    label,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: fg),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ShapeSheet extends StatelessWidget {
  const _ShapeSheet({required this.current, required this.color});

  final BottleShape current;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.75,
        ),
        child: GridView.count(
          shrinkWrap: true,
          crossAxisCount: 4,
          mainAxisSpacing: AppTokens.spacingSm,
          crossAxisSpacing: AppTokens.spacingSm,
          childAspectRatio: 0.62,
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spacingMd,
            0,
            AppTokens.spacingMd,
            AppTokens.spacingMd,
          ),
          children: [
            for (final s in BottleShape.values)
              InkWell(
                borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                onTap: () => Navigator.pop(context, s),
                child: Container(
                  padding: const EdgeInsets.all(AppTokens.spacingXs),
                  decoration: BoxDecoration(
                    color: s == current
                        ? AppTokens.surface
                        : AppTokens.surfaceTint,
                    borderRadius: BorderRadius.circular(AppTokens.radiusMd),
                    border: s == current
                        ? Border.all(color: AppTokens.brand, width: 2.5)
                        : null,
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: FittedBox(
                          child: AnimatedBottle(
                            shape: s,
                            fraction: 0.6,
                            color: color,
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
          ],
        ),
      ),
    );
  }
}

/// Wrapper so "automatic" (null) is distinguishable from a dismissed sheet.
class _ColorChoice {
  const _ColorChoice(this.argb);
  final int? argb;
}

const _liquidSwatches = <int>[
  0xFFF5C451,
  0xFFF29E4C,
  0xFFE76F51,
  0xFFD94F70,
  0xFFE89AC7,
  0xFFB57EDC,
  0xFF6C7BD9,
  0xFF5AB2E0,
  0xFF5CC8B5,
  0xFF7BC67E,
  0xFFA3B86C,
  0xFF8A6A4F,
  0xFF5E3B2E,
  0xFF9AA0A6,
  0xFF2B2F3A,
  0xFFEDE6D6,
];

class _ColorSheet extends StatelessWidget {
  const _ColorSheet({required this.current});

  final int? current;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppTokens.spacingMd,
          0,
          AppTokens.spacingMd,
          AppTokens.spacingMd,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Warna cairan di botol',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppTokens.spacingMd),
            Wrap(
              spacing: AppTokens.spacingSm,
              runSpacing: AppTokens.spacingSm,
              children: [
                for (final c in _liquidSwatches)
                  Semantics(
                    button: true,
                    selected: c == current,
                    label: 'Warna ${_liquidSwatches.indexOf(c) + 1}',
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.pop(context, _ColorChoice(c)),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Color(c),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: c == current
                                ? AppTokens.ink
                                : AppTokens.inkFaint,
                            width: c == current ? 3 : 1,
                          ),
                        ),
                        child: c == current
                            ? Icon(
                                Icons.check_rounded,
                                color: Color(c).computeLuminance() > 0.5
                                    ? AppTokens.ink
                                    : Colors.white,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppTokens.spacingMd),
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context, const _ColorChoice(null)),
              icon: const Icon(Icons.auto_awesome_outlined),
              label: const Text('Otomatis (ikuti aroma parfum)'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Wrapper so "automatic" (null) is distinguishable from a dismissed sheet.
class _ArtChoice {
  const _ArtChoice(this.key);
  final String? key;
}

class _ArtSheet extends StatelessWidget {
  const _ArtSheet({required this.current, required this.autoKey});

  final String? current;
  final String? autoKey;

  @override
  Widget build(BuildContext context) {
    final auto = autoKey;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: GridView.count(
          shrinkWrap: true,
          crossAxisCount: 3,
          mainAxisSpacing: AppTokens.spacingSm,
          crossAxisSpacing: AppTokens.spacingSm,
          childAspectRatio: 0.72,
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spacingMd,
            0,
            AppTokens.spacingMd,
            AppTokens.spacingMd,
          ),
          children: [
            _ArtTile(
              label: auto == null
                  ? 'Otomatis'
                  : 'Otomatis · ${kScentArtLabels[auto]}',
              path: auto == null ? null : scentArtPath(auto),
              selected: current == null,
              onTap: () => Navigator.pop(context, const _ArtChoice(null)),
            ),
            _ArtTile(
              label: 'Polos',
              path: null,
              selected: current == kNoArt,
              onTap: () => Navigator.pop(context, const _ArtChoice(kNoArt)),
            ),
            for (final e in kScentArtLabels.entries)
              _ArtTile(
                label: e.value,
                path: scentArtPath(e.key),
                selected: current == e.key,
                onTap: () => Navigator.pop(context, _ArtChoice(e.key)),
              ),
          ],
        ),
      ),
    );
  }
}

class _ArtTile extends StatelessWidget {
  const _ArtTile({
    required this.label,
    required this.path,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String? path;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const placeholder = ColoredBox(color: AppTokens.surfaceTint);
    final path = this.path;
    return Semantics(
      button: true,
      selected: selected,
      label: 'Latar $label',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppTokens.spacingXs),
          decoration: BoxDecoration(
            color: selected ? AppTokens.surface : AppTokens.surfaceTint,
            borderRadius: BorderRadius.circular(AppTokens.radiusMd),
            border: selected
                ? Border.all(color: AppTokens.brand, width: 2.5)
                : null,
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppTokens.radiusSm),
                  child: SizedBox.expand(
                    child: path == null
                        ? placeholder
                        : Image.asset(
                            path,
                            fit: BoxFit.cover,
                            cacheWidth: 240,
                            errorBuilder: (_, _, _) => placeholder,
                          ),
                  ),
                ),
              ),
              const SizedBox(height: AppTokens.spacingXs),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
