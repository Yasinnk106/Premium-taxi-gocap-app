import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/core/config/maps_config.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class LuxuryMapSurface extends ConsumerStatefulWidget {
  const LuxuryMapSurface({
    super.key,
    required this.cameraTarget,
    required this.userLocation,
    required this.destination,
    this.driverLocation,
    this.borderRadius = const BorderRadius.all(Radius.circular(34)),
    this.showMyLocation = false,
    this.mapPadding = EdgeInsets.zero,
    this.showStatusBanner = true,
  });

  final LatLng cameraTarget;
  final LatLng userLocation;
  final LatLng destination;
  final LatLng? driverLocation;
  final BorderRadius borderRadius;
  final bool showMyLocation;
  final EdgeInsets mapPadding;
  final bool showStatusBanner;

  @override
  ConsumerState<LuxuryMapSurface> createState() => _LuxuryMapSurfaceState();
}

class _LuxuryMapSurfaceState extends ConsumerState<LuxuryMapSurface> {
  GoogleMapController? _mapController;

  List<LatLng> get _route => [
    ...?widget.driverLocation == null ? null : [widget.driverLocation!],
    widget.userLocation,
    widget.destination,
  ];

  @override
  void didUpdateWidget(covariant LuxuryMapSurface oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_didMapInputsChange(oldWidget)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fitCameraToRoute();
      });
    }
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mapAvailability = ref.watch(appMapAvailabilityProvider);
    final mapMode = mapAvailability.mode;


    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (mapMode == AppMapMode.google)
            GoogleMap(
              onMapCreated: (controller) {
                _mapController = controller;
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _fitCameraToRoute();
                });
              },
              initialCameraPosition: CameraPosition(
                target: widget.cameraTarget,
                zoom: 12.8,
              ),
              style: kLuxuryMapStyle,
              compassEnabled: false,
              myLocationEnabled: widget.showMyLocation,
              myLocationButtonEnabled: widget.showMyLocation,
              zoomControlsEnabled: false,
              mapToolbarEnabled: false,
              scrollGesturesEnabled: true,
              zoomGesturesEnabled: true,
              rotateGesturesEnabled: true,
              tiltGesturesEnabled: false,
              padding: widget.mapPadding,
              markers: {
                Marker(
                  markerId: const MarkerId('pickup'),
                  position: widget.userLocation,
                  infoWindow: const InfoWindow(title: 'Pickup'),
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueGreen,
                  ),
                ),
                Marker(
                  markerId: const MarkerId('destination'),
                  position: widget.destination,
                  infoWindow: const InfoWindow(title: 'Drop-off'),
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueRed,
                  ),
                ),
                if (widget.driverLocation != null)
                  Marker(
                    markerId: const MarkerId('driver'),
                    position: widget.driverLocation!,
                    infoWindow: const InfoWindow(title: 'Driver'),
                    icon: BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueYellow,
                    ),
                  ),
              },
              polylines: {
                Polyline(
                  polylineId: const PolylineId('route'),
                  points: _route,
                  width: 4,
                  color: AppPalette.route,
                ),
              },
            )
          else
            _FallbackMap(
              userLocation: widget.userLocation,
              destination: widget.destination,
              driverLocation: widget.driverLocation,
            ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: mapMode == AppMapMode.mock
                    ? AppPalette.mockMapOverlayGradient
                    : AppPalette.mapOverlayGradient,
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _didMapInputsChange(LuxuryMapSurface oldWidget) {
    return oldWidget.cameraTarget != widget.cameraTarget ||
        oldWidget.userLocation != widget.userLocation ||
        oldWidget.destination != widget.destination ||
        oldWidget.driverLocation != widget.driverLocation ||
        oldWidget.mapPadding != widget.mapPadding;
  }

  Future<void> _fitCameraToRoute() async {
    final controller = _mapController;
    if (controller == null) {
      return;
    }

    final points = _route;
    if (points.length < 2) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(widget.cameraTarget, 14),
      );
      return;
    }

    final bounds = _buildBounds(points);
    final hasArea =
        bounds.northeast.latitude != bounds.southwest.latitude ||
        bounds.northeast.longitude != bounds.southwest.longitude;

    if (!hasArea) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(widget.cameraTarget, 14),
      );
      return;
    }

    try {
      await controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 72));
    } catch (_) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(widget.cameraTarget, 13.4),
      );
    }
  }

  LatLngBounds _buildBounds(List<LatLng> points) {
    var south = points.first.latitude;
    var north = points.first.latitude;
    var west = points.first.longitude;
    var east = points.first.longitude;

    for (final point in points.skip(1)) {
      south = math.min(south, point.latitude);
      north = math.max(north, point.latitude);
      west = math.min(west, point.longitude);
      east = math.max(east, point.longitude);
    }

    return LatLngBounds(
      southwest: LatLng(south, west),
      northeast: LatLng(north, east),
    );
  }
}

class _FallbackMap extends StatelessWidget {
  const _FallbackMap({
    required this.userLocation,
    required this.destination,
    this.driverLocation,
  });

  final LatLng userLocation;
  final LatLng destination;
  final LatLng? driverLocation;

  @override
  Widget build(BuildContext context) {
    final points = [
      ...?driverLocation == null ? null : [driverLocation!],
      userLocation,
      destination,
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final normalized = _normalize(points, size);
        final driverPoint = driverLocation == null ? null : normalized.first;
        final userPoint = normalized[driverLocation == null ? 0 : 1];
        final destinationPoint = normalized.last;

        return Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: AppPalette.fallbackMapGradient,
                ),
                child: CustomPaint(
                  painter: _FallbackMapPainter(
                    route: normalized,
                    glowColor: AppPalette.route,
                  ),
                ),
              ),
            ),
            if (driverPoint != null)
              _PositionedMarker(
                point: driverPoint,
                child: SvgPicture.asset(
                  'assets/images/map_chauffeur_car.svg',
                  width: 28,
                  height: 28,
                ),
              ),
            _PositionedMarker(
              point: userPoint,
              child: _MapMarker(
                fill: AppPalette.ink,
                outline: AppPalette.background,
              ),
            ),
            _PositionedMarker(
              point: destinationPoint,
              child: _MapMarker(
                fill: AppPalette.route,
                outline: AppPalette.ink,
              ),
            ),
          ],
        );
      },
    );
  }

  static List<Offset> _normalize(List<LatLng> route, Size size) {
    final minLat = route.map((point) => point.latitude).reduce(math.min);
    final maxLat = route.map((point) => point.latitude).reduce(math.max);
    final minLng = route.map((point) => point.longitude).reduce(math.min);
    final maxLng = route.map((point) => point.longitude).reduce(math.max);
    final latRange = math.max(maxLat - minLat, 0.01);
    final lngRange = math.max(maxLng - minLng, 0.01);

    return route.map((point) {
      final dx =
          36 + ((point.longitude - minLng) / lngRange) * (size.width - 72);
      final dy =
          56 + ((maxLat - point.latitude) / latRange) * (size.height - 112);
      return Offset(dx, dy);
    }).toList();
  }
}

class _PositionedMarker extends StatelessWidget {
  const _PositionedMarker({required this.point, required this.child});

  final Offset point;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Positioned(left: point.dx - 14, top: point.dy - 14, child: child);
  }
}

class _MapMarker extends StatelessWidget {
  const _MapMarker({required this.fill, required this.outline});

  final Color fill;
  final Color outline;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: outline.withValues(alpha: 0.18),
      ),
      child: Center(
        child: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: fill,
            shape: BoxShape.circle,
            border: Border.all(color: outline, width: 2),
          ),
        ),
      ),
    );
  }
}

class _FallbackMapPainter extends CustomPainter {
  const _FallbackMapPainter({required this.route, required this.glowColor});

  final List<Offset> route;
  final Color glowColor;

  @override
  void paint(Canvas canvas, Size size) {
    final minorRoadPaint = Paint()
      ..color = AppPalette.lineSoft.withValues(alpha: 0.62)
      ..strokeWidth = 1.1;

    final majorRoadPaint = Paint()
      ..color = AppPalette.ink.withValues(alpha: 0.08)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    final blockPaint = Paint()
      ..color = AppPalette.ink.withValues(alpha: 0.035)
      ..style = PaintingStyle.fill;

    for (var row = 0; row < 4; row++) {
      for (var col = 0; col < 3; col++) {
        final left = 18 + (col * (size.width / 3));
        final top = 28 + (row * (size.height / 4.6));
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(left, top, size.width / 4.8, size.height / 7.6),
            const Radius.circular(16),
          ),
          blockPaint,
        );
      }
    }

    for (var i = 0; i < 10; i++) {
      final dy = (size.height / 9) * i;
      canvas.drawLine(Offset(0, dy), Offset(size.width, dy), minorRoadPaint);
    }

    for (var i = 0; i < 7; i++) {
      final dx = (size.width / 6) * i;
      canvas.drawLine(Offset(dx, 0), Offset(dx, size.height), minorRoadPaint);
    }

    canvas.drawLine(
      Offset(size.width * 0.14, size.height * 0.06),
      Offset(size.width * 0.9, size.height * 0.74),
      majorRoadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.08, size.height * 0.72),
      Offset(size.width * 0.78, size.height * 0.18),
      majorRoadPaint,
    );

    final routeGlow = Paint()
      ..color = glowColor.withValues(alpha: 0.25)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final routePaint = Paint()
      ..color = glowColor
      ..strokeWidth = 3.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final routePointPaint = Paint()
      ..color = AppPalette.ink.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;

    final path = Path()..moveTo(route.first.dx, route.first.dy);
    for (final point in route.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }

    canvas.drawPath(path, routeGlow);
    canvas.drawPath(path, routePaint);

    for (final point in route) {
      canvas.drawCircle(point, 10, routePointPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _FallbackMapPainter oldDelegate) {
    return oldDelegate.route != route || oldDelegate.glowColor != glowColor;
  }
}
