import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';

import '../domain/weather_models.dart';
import '../domain/weather_thresholds.dart';

enum LocationFailure {
  serviceOff,
  denied,
  deniedForever,
  timeout,
  unavailable,
  error,
}

typedef LocationOutcome = ({GeoPoint? point, LocationFailure? failure});

abstract class LocationService {
  Future<LocationOutcome> locate();
}

/// Membulatkan koordinat ke area kota; hanya ini yang disimpan dan dikirim.
GeoPoint roundCoarse(double lat, double lon) {
  final f = pow(10, kLocationDecimals).toDouble();
  return GeoPoint((lat * f).round() / f, (lon * f).round() / f);
}

class GeolocatorLocationService implements LocationService {
  @override
  Future<LocationOutcome> locate() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        return (point: null, failure: LocationFailure.serviceOff);
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        return (point: null, failure: LocationFailure.deniedForever);
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        return (point: null, failure: LocationFailure.denied);
      }
      final position =
          await _lastKnown() ??
          await Geolocator.getCurrentPosition(
            locationSettings: const LocationSettings(
              accuracy: LocationAccuracy.low,
              timeLimit: Duration(seconds: 15),
            ),
          );
      return (
        point: roundCoarse(position.latitude, position.longitude),
        failure: null,
      );
    } on TimeoutException {
      return (point: null, failure: LocationFailure.timeout);
    } on MissingPluginException {
      return (point: null, failure: LocationFailure.unavailable);
    } catch (e, st) {
      debugPrint('Lokasi gagal dibaca: $e\n$st');
      return (point: null, failure: LocationFailure.error);
    }
  }

  /// Lokasi terakhir yang diketahui cukup untuk tingkat kota dan jauh lebih
  /// cepat; null bila belum ada atau tidak didukung.
  Future<Position?> _lastKnown() async {
    try {
      return await Geolocator.getLastKnownPosition();
    } catch (_) {
      return null;
    }
  }
}
