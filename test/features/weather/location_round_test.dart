import 'package:flutter_test/flutter_test.dart';
import 'package:parfum_application_1/features/weather/data/location_service.dart';
import 'package:parfum_application_1/features/weather/domain/weather_models.dart';

void main() {
  test('coordinates are rounded to two decimals', () {
    expect(roundCoarse(-6.2088, 106.8456), const GeoPoint(-6.21, 106.85));
  });
}
