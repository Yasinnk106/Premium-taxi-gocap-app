import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/shared/widgets/luxury_map_surface.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({
    super.key,
    required this.cameraTarget,
    required this.pickupPosition,
    required this.dropoffPosition,
    this.driverLocation,
    this.showCurrentLocation = false,
    this.mapPadding = EdgeInsets.zero,
    this.overlay,
    this.borderRadius = BorderRadius.zero,
    this.overlayGradient,
  });

  final LatLng cameraTarget;
  final LatLng pickupPosition;
  final LatLng dropoffPosition;
  final LatLng? driverLocation;
  final bool showCurrentLocation;
  final EdgeInsets mapPadding;
  final Widget? overlay;
  final BorderRadius borderRadius;
  final Gradient? overlayGradient;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppPalette.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: LuxuryMapSurface(
              cameraTarget: cameraTarget,
              userLocation: pickupPosition,
              destination: dropoffPosition,
              driverLocation: driverLocation,
              borderRadius: borderRadius,
              showMyLocation: showCurrentLocation,
              mapPadding: mapPadding,
              showStatusBanner: false,
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: overlayGradient ?? AppPalette.mapOverlayGradient,
                ),
              ),
            ),
          ),
          if (overlay != null) Positioned.fill(child: overlay!),
        ],
      ),
    );
  }
}
