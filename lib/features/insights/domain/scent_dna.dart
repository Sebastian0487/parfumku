import '../../recommendation/domain/scent_profile.dart';
import '../../usage/domain/usage_entry.dart';

const kDnaMaxSlices = 6;
const kOtherSlice = 'lainnya';
const kWearTimeThreshold = 0.6;
const kNightStartHour = 17;
const kNightEndHour = 5;

enum ScentFamily {
  segar('segar'),
  manis('manis'),
  bunga('bunga'),
  kayu('kayu'),
  hangat('hangat');

  const ScentFamily(this.label);
  final String label;
}

const Map<String, ScentFamily> kAccordFamilies = {
  'citrus': ScentFamily.segar,
  'fresh': ScentFamily.segar,
  'aquatic': ScentFamily.segar,
  'green': ScentFamily.segar,
  'aromatic': ScentFamily.segar,
  'fresh spicy': ScentFamily.segar,
  'lavender': ScentFamily.segar,
  'sweet': ScentFamily.manis,
  'vanilla': ScentFamily.manis,
  'caramel': ScentFamily.manis,
  'fruity': ScentFamily.manis,
  'gourmand': ScentFamily.manis,
  'floral': ScentFamily.bunga,
  'white floral': ScentFamily.bunga,
  'rose': ScentFamily.bunga,
  'powdery': ScentFamily.bunga,
  'woody': ScentFamily.kayu,
  'earthy': ScentFamily.kayu,
  'oud': ScentFamily.kayu,
  'leather': ScentFamily.kayu,
  'tobacco': ScentFamily.kayu,
  'warm spicy': ScentFamily.hangat,
  'amber': ScentFamily.hangat,
  'musky': ScentFamily.hangat,
};

ScentFamily? familyOf(String accord) => kAccordFamilies[accord];

typedef DnaSlice = ({String accord, double share, ScentFamily? family});

List<DnaSlice> dnaSlices(
  Map<String, double> accords, {
  int max = kDnaMaxSlices,
}) {
  final sorted = accords.entries.toList()
    ..sort((a, b) {
      final byShare = b.value.compareTo(a.value);
      return byShare != 0 ? byShare : a.key.compareTo(b.key);
    });
  final slices = <DnaSlice>[
    for (final e in sorted.take(max))
      (accord: e.key, share: e.value, family: familyOf(e.key)),
  ];
  final rest = sorted.skip(max).fold<double>(0, (s, e) => s + e.value);
  if (rest > 0) slices.add((accord: kOtherSlice, share: rest, family: null));
  return slices;
}

Map<ScentFamily, double> familyShares(Map<String, double> accords) {
  final raw = <ScentFamily, double>{};
  for (final e in accords.entries) {
    final family = familyOf(e.key);
    if (family != null) raw[family] = (raw[family] ?? 0) + e.value;
  }
  final total = raw.values.fold<double>(0, (s, v) => s + v);
  if (total <= 0) return {};
  return {for (final e in raw.entries) e.key: e.value / total};
}

enum WearTime { siang, malam, kapanSaja }

bool _isNight(DateTime t) =>
    t.hour >= kNightStartHour || t.hour < kNightEndHour;

WearTime wearTime(List<UsageEntryWithBottle> usage) {
  final total = usage.fold<int>(0, (s, u) => s + u.entry.sprays);
  if (total == 0) return WearTime.kapanSaja;
  final night = usage
      .where((u) => _isNight(u.entry.usedAt))
      .fold<int>(0, (s, u) => s + u.entry.sprays);
  if (night / total >= kWearTimeThreshold) return WearTime.malam;
  if ((total - night) / total >= kWearTimeThreshold) return WearTime.siang;
  return WearTime.kapanSaja;
}

String dnaSentence(Map<ScentFamily, double> families, WearTime time) {
  final top =
      (families.entries.where((e) => e.value > 0).toList()
            ..sort((a, b) => b.value.compareTo(a.value)))
          .take(2)
          .map((e) => e.key.label)
          .join(' & ');
  final when = switch (time) {
    WearTime.malam => 'paling sering memakai parfum di malam hari',
    WearTime.siang => 'paling sering memakai parfum di siang hari',
    WearTime.kapanSaja => 'memakai parfum kapan saja',
  };
  return 'Kamu pencinta aroma $top, $when.';
}

typedef ScentDna = ({List<DnaSlice> slices, String sentence});

ScentDna? buildScentDna(
  ScentProfile profile,
  List<UsageEntryWithBottle> usage,
) {
  if (profile.isEmpty) return null;
  final families = familyShares(profile.accords);
  return (
    slices: dnaSlices(profile.accords),
    sentence: families.isEmpty
        ? 'Aroma koleksimu unik — belum masuk keluarga aroma umum.'
        : dnaSentence(families, wearTime(usage)),
  );
}
