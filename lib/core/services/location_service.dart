import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/features/booking/data/mock_location_points.dart';
import 'package:taxi_service/shared/models/location_point.dart';

final locationServiceProvider = Provider<LocationService>(
  (ref) => const DeviceLocationService(),
);

abstract class LocationService {
  Future<LocationPoint> fetchCurrentLocation();

  Future<List<LocationPoint>> searchDestinations(String query);

  List<LocationPoint> featuredDestinations();

  LocationPoint get homeLocation;

  LocationPoint get workLocation;

  LocationPoint get defaultDestination;
}

class DeviceLocationService implements LocationService {
  const DeviceLocationService();

  @override
  LocationPoint get defaultDestination => defaultDestinationPoint;

  @override
  List<LocationPoint> featuredDestinations() => const [
    defaultDestinationPoint,
    workLocationPoint,
    homeLocationPoint,
  ];

  @override
  Future<LocationPoint> fetchCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return fallbackCurrentLocation;
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return fallbackCurrentLocation;
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      return LocationPoint(
        label: 'Current location',
        placeId: 'device-current-location',
        coordinates: LatLng(position.latitude, position.longitude),
      );
    } catch (_) {
      return fallbackCurrentLocation;
    }
  }

  @override
  LocationPoint get homeLocation => homeLocationPoint;

  @override
  Future<List<LocationPoint>> searchDestinations(String query) async {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return featuredDestinations();
    }

    return mockDestinationCatalog.where((location) {
      final label = location.label.toLowerCase();
      final placeId = location.placeId.toLowerCase();
      return label.contains(normalized) || placeId.contains(normalized);
    }).toList();
  }

  @override
  LocationPoint get workLocation => workLocationPoint;
}
