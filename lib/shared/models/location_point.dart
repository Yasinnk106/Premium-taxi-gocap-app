import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationPoint {
  const LocationPoint({
    required this.label,
    required this.placeId,
    required this.coordinates,
  });

  final String label;
  final String placeId;
  final LatLng coordinates;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is LocationPoint &&
        other.label == label &&
        other.placeId == placeId &&
        other.coordinates.latitude == coordinates.latitude &&
        other.coordinates.longitude == coordinates.longitude;
  }

  @override
  int get hashCode => Object.hash(
    label,
    placeId,
    coordinates.latitude,
    coordinates.longitude,
  );
}
