import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/shared/models/driver_profile.dart';

enum RideStatus { idle, driverAssigned, tracking }

class ActiveRide {
  const ActiveRide({
    required this.status,
    required this.pickupLabel,
    required this.destinationLabel,
    required this.pickupPosition,
    required this.destinationPosition,
    required this.driverOrigin,
    required this.driverPosition,
    required this.etaMinutes,
    required this.routeProgress,
    this.driver,
    this.rideName,
    this.fareEstimate,
  });

  factory ActiveRide.initial() => const ActiveRide(
    status: RideStatus.idle,
    pickupLabel: 'Panampilly Nagar, Kochi',
    destinationLabel: 'Marine Drive, Kochi',
    pickupPosition: LatLng(9.9668, 76.2973),
    destinationPosition: LatLng(9.9816, 76.2742),
    driverOrigin: LatLng(9.9923, 76.3078),
    driverPosition: LatLng(9.9923, 76.3078),
    etaMinutes: 12,
    routeProgress: 0.12,
  );

  final RideStatus status;
  final String pickupLabel;
  final String destinationLabel;
  final LatLng pickupPosition;
  final LatLng destinationPosition;
  final LatLng driverOrigin;
  final LatLng driverPosition;
  final int etaMinutes;
  final double routeProgress;
  final DriverProfile? driver;
  final String? rideName;
  final double? fareEstimate;

  ActiveRide copyWith({
    RideStatus? status,
    String? pickupLabel,
    String? destinationLabel,
    LatLng? pickupPosition,
    LatLng? destinationPosition,
    LatLng? driverOrigin,
    LatLng? driverPosition,
    int? etaMinutes,
    double? routeProgress,
    DriverProfile? driver,
    String? rideName,
    double? fareEstimate,
    bool clearDriver = false,
  }) {
    return ActiveRide(
      status: status ?? this.status,
      pickupLabel: pickupLabel ?? this.pickupLabel,
      destinationLabel: destinationLabel ?? this.destinationLabel,
      pickupPosition: pickupPosition ?? this.pickupPosition,
      destinationPosition: destinationPosition ?? this.destinationPosition,
      driverOrigin: driverOrigin ?? this.driverOrigin,
      driverPosition: driverPosition ?? this.driverPosition,
      etaMinutes: etaMinutes ?? this.etaMinutes,
      routeProgress: routeProgress ?? this.routeProgress,
      driver: clearDriver ? null : driver ?? this.driver,
      rideName: rideName ?? this.rideName,
      fareEstimate: fareEstimate ?? this.fareEstimate,
    );
  }
}
