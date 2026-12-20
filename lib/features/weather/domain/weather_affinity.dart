import '../../../core/domain/scent.dart';
import '../../today/domain/day_part.dart';
import 'weather_models.dart';

/// 0–1 seberapa cocok parfum dengan cuaca; null bila mendung atau tidak ada
/// data. Hujan condong ke aroma hangat (seperti malam), panas dan cerah ke
/// aroma segar (seperti siang).
double? weatherAffinity(
  WeatherProfile profile,
  Seasons? seasons,
  List<AccordWeight> accords,
) {
  if (profile.strength == 0) return null;
  final part = profile == WeatherProfile.hujan ? DayPart.malam : DayPart.siang;
  final share = dayAffinity(part, seasons, accords);
  if (share == null) return null;
  return 0.5 + (share - 0.5) * profile.strength;
}
