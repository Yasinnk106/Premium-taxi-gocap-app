import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/features/booking/application/booking_controller.dart';
import 'package:taxi_service/features/booking/data/mock_driver_profile.dart';
import 'package:taxi_service/shared/models/active_ride.dart';
import 'package:taxi_service/shared/models/ride_option.dart';

final activeRideControllerProvider =
    StateNotifierProvider<ActiveRideController, ActiveRide>((ref) {
      return ActiveRideController();
    });

class ActiveRideController extends StateNotifier<ActiveRide> {
  ActiveRideController() : super(ActiveRide.initial());

  void assignDriver({
    required BookingState booking,
    required RideOption selectedRide,
  }) {
    final driverOrigin = _nearbyDriverOrigin(booking.currentLocation.coordinates);
    final initialProgress = 0.22;

    state = ActiveRide(
      status: RideStatus.driverAssigned,
      pickupLabel: booking.currentLocationLabel,
      destinationLabel: booking.destinationLabel,
      pickupPosition: booking.currentLocation.coordinates,
      destinationPosition: booking.selectedDestination.coordinates,
      driverOrigin: driverOrigin,
      driverPosition: _interpolate(
        driverOrigin,
        booking.currentLocation.coordinates,
        initialProgress,
      ),
      etaMinutes: math.max(selectedRide.arrivalMinutes, 2),
      routeProgress: initialProgress,
      driver: khalidDriver,
      rideName: selectedRide.vehicleModel,
      fareEstimate: selectedRide.priceEstimate,
    );
  }

  void startTracking() {
    if (state.status == RideStatus.idle) {
      return;
    }

    state = state.copyWith(status: RideStatus.tracking);
  }

  void stepTracking() {
    if (state.status == RideStatus.idle) {
      return;
    }

    final nextProgress = (state.routeProgress + 0.08).clamp(0.22, 1.0);
    final nextEta = math.max(0, state.etaMinutes - 1);

    state = state.copyWith(
      status: RideStatus.tracking,
      routeProgress: nextProgress,
      etaMinutes: nextEta,
      driverPosition: _interpolate(
        state.driverOrigin,
        state.pickupPosition,
        nextProgress,
      ),
    );
  }

  void reset() {
    state = ActiveRide.initial();
  }

  static LatLng _nearbyDriverOrigin(LatLng pickup) {
    return LatLng(
      pickup.latitude + 0.018,
      pickup.longitude + 0.022,
    );
  }

  static LatLng _interpolate(LatLng from, LatLng to, double t) {
    return LatLng(
      from.latitude + (to.latitude - from.latitude) * t,
      from.longitude + (to.longitude - from.longitude) * t,
    );
  }
}
