import 'weather_thresholds.dart';

class GeoPoint {
  const GeoPoint(this.lat, this.lon);

  final double lat;
  final double lon;

  Map<String, dynamic> toJson() => {'lat': lat, 'lon': lon};

  factory GeoPoint.fromJson(Map<String, dynamic> json) => GeoPoint(
    (json['lat'] as num).toDouble(),
    (json['lon'] as num).toDouble(),
  );

  @override
  bool operator ==(Object other) =>
      other is GeoPoint && other.lat == lat && other.lon == lon;

  @override
  int get hashCode => Object.hash(lat, lon);

  @override
  String toString() => 'GeoPoint($lat, $lon)';
}

/// Satu jam prakiraan. [time] adalah waktu lokal tanpa zona, apa adanya dari API.
class HourlyWeather {
  const HourlyWeather({
    required this.time,
    required this.tempC,
    required this.humidity,
    required this.precipMm,
  });

  final DateTime time;
  final double tempC;
  final double humidity;
  final double precipMm;

  Map<String, dynamic> toJson() => {
    't': time.toIso8601String(),
    'temp': tempC,
    'hum': humidity,
    'rain': precipMm,
  };

  factory HourlyWeather.fromJson(Map<String, dynamic> json) => HourlyWeather(
    time: DateTime.parse(json['t'] as String),
    tempC: (json['temp'] as num).toDouble(),
    humidity: (json['hum'] as num).toDouble(),
    precipMm: (json['rain'] as num).toDouble(),
  );
}

enum WeatherProfile {
  hujan('Hujan', 'hari hujan', 1.0),
  panas('Panas', 'hari panas', 1.0),
  mendung('Mendung', 'hari mendung', 0.0),
  cerah('Cerah', 'hari cerah', 0.5);

  const WeatherProfile(this.label, this.reasonLabel, this.strength);

  final String label;
  final String reasonLabel;

  /// Seberapa kuat profil ini menggeser urutan parfum (0 = tidak sama sekali).
  final double strength;
}

class DaySummary {
  const DaySummary({
    required this.date,
    required this.avgTempC,
    required this.rainFraction,
    required this.avgHumidity,
    required this.profile,
  });

  final DateTime date;
  final double avgTempC;
  final double rainFraction;
  final double avgHumidity;
  final WeatherProfile profile;

  String get headline {
    final text = switch (profile) {
      WeatherProfile.hujan =>
        rainFraction >= kAlmostAllDayRainFraction
            ? 'Hujan hampir seharian'
            : 'Sering hujan',
      WeatherProfile.panas => 'Panas dan lembap',
      WeatherProfile.cerah => 'Cerah',
      WeatherProfile.mendung => 'Mendung, sempat hujan',
    };
    return '$text · ${avgTempC.round()} °C';
  }
}

class WeatherState {
  const WeatherState({
    required this.enabled,
    this.location,
    this.fetchedAt,
    this.hours = const [],
  });

  static const off = WeatherState(enabled: false);

  final bool enabled;
  final GeoPoint? location;
  final DateTime? fetchedAt;
  final List<HourlyWeather> hours;

  WeatherState copyWith({
    bool? enabled,
    GeoPoint? location,
    DateTime? fetchedAt,
    List<HourlyWeather>? hours,
  }) => WeatherState(
    enabled: enabled ?? this.enabled,
    location: location ?? this.location,
    fetchedAt: fetchedAt ?? this.fetchedAt,
    hours: hours ?? this.hours,
  );

  Map<String, dynamic> toJson() => {
    'enabled': enabled,
    'location': location?.toJson(),
    'fetchedAt': fetchedAt?.toIso8601String(),
    'hours': [for (final h in hours) h.toJson()],
  };

  factory WeatherState.fromJson(Map<String, dynamic> json) => WeatherState(
    enabled: json['enabled'] as bool? ?? false,
    location: json['location'] == null
        ? null
        : GeoPoint.fromJson(json['location'] as Map<String, dynamic>),
    fetchedAt: json['fetchedAt'] == null
        ? null
        : DateTime.parse(json['fetchedAt'] as String),
    hours: [
      for (final h in (json['hours'] as List? ?? const []))
        HourlyWeather.fromJson(h as Map<String, dynamic>),
    ],
  );
}
