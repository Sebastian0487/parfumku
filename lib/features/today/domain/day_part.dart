import '../../../core/domain/scent.dart';
import '../../insights/domain/scent_dna.dart';

enum DayPart {
  siang('siang'),
  sore('sore'),
  malam('malam');

  const DayPart(this.label);
  final String label;
}

const kDayStartHour = 5;
const kDayEndHour = 16;
const kNightStartHourToday = 19;

/// Pagi dan siang digabung: sama-sama waktu hangat.
DayPart dayPartOf(DateTime t) {
  if (t.hour >= kNightStartHourToday || t.hour < kDayStartHour) {
    return DayPart.malam;
  }
  return t.hour < kDayEndHour ? DayPart.siang : DayPart.sore;
}

const _dayFamilies = {ScentFamily.segar, ScentFamily.bunga};
const _nightFamilies = {
  ScentFamily.manis,
  ScentFamily.hangat,
  ScentFamily.kayu,
};

/// 0–1 seberapa cocok parfum dengan [part]; null bila tidak ada data atau
/// waktunya netral (sore). Memakai porsi musim katalog; bila kosong, keluarga
/// aroma dari accord.
double? dayAffinity(
  DayPart part,
  Seasons? seasons,
  List<AccordWeight> accords,
) {
  if (part == DayPart.sore) return null;
  final day = part == DayPart.siang;
  if (seasons != null) {
    return day
        ? seasons.spring + seasons.summer
        : seasons.autumn + seasons.winter;
  }
  final shares = familyShares({for (final a in accords) a.accord: a.weight});
  if (shares.isEmpty) return null;
  final wanted = day ? _dayFamilies : _nightFamilies;
  return shares.entries
      .where((e) => wanted.contains(e.key))
      .fold<double>(0, (s, e) => s + e.value);
}
