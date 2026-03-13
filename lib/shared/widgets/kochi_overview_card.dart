import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class KochiOverviewCard extends StatelessWidget {
  const KochiOverviewCard({
    super.key,
    required this.pickupPosition,
    required this.destinationPosition,
    this.driverPosition,
  });

  final LatLng pickupPosition;
  final LatLng destinationPosition;
  final LatLng? driverPosition;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: 156,
        height: 176,
        child: LuxuryPanel(
          radius: 28,
          padding: const EdgeInsets.all(12),
          gradient: const LinearGradient(
            colors: [Color(0xE5111821), Color(0xE10C1118)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.map_outlined,
                    size: 14,
                    color: AppPalette.ink,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Kochi map',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppPalette.ink,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: DecoratedBox(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF102435), Color(0xFF0A121A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: CustomPaint(
                      painter: _KochiOverviewPainter(
                        pickupPosition: pickupPosition,
                        destinationPosition: destinationPosition,
                        driverPosition: driverPosition,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KochiOverviewPainter extends CustomPainter {
  const _KochiOverviewPainter({
    required this.pickupPosition,
    required this.destinationPosition,
    this.driverPosition,
  });

  final LatLng pickupPosition;
  final LatLng destinationPosition;
  final LatLng? driverPosition;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1;

    for (var i = 1; i < 5; i++) {
      final x = size.width * (i / 5);
      final y = size.height * (i / 5);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final points = [
      ...?driverPosition == null ? null : [driverPosition!],
      pickupPosition,
      destinationPosition,
    ];
    final offsets = _normalize(points, size);

    final routePaint = Paint()
      ..color = AppPalette.route
      ..strokeWidth = 2.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    if (offsets.length >= 2) {
      final path = Path()..moveTo(offsets.first.dx, offsets.first.dy);
      for (final point in offsets.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(path, routePaint);
    }

    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.18, size.height * 0.12),
      Offset(size.width * 0.82, size.height * 0.9),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.76, size.height * 0.18),
      Offset(size.width * 0.2, size.height * 0.76),
      roadPaint,
    );

    if (driverPosition != null) {
      _drawMarker(
        canvas,
        offsets.first,
        fill: AppPalette.primary,
        outline: AppPalette.background,
        radius: 5,
      );
    }

    final pickupIndex = driverPosition != null ? 1 : 0;
    _drawMarker(
      canvas,
      offsets[pickupIndex],
      fill: AppPalette.success,
      outline: AppPalette.background,
    );
    _drawMarker(
      canvas,
      offsets.last,
      fill: AppPalette.route,
      outline: AppPalette.ink,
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
      final dx = 16 + ((point.longitude - minLng) / lngRange) * (size.width - 32);
      final dy = 16 + ((maxLat - point.latitude) / latRange) * (size.height - 32);
      return Offset(dx, dy);
    }).toList(growable: false);
  }

  static void _drawMarker(
    Canvas canvas,
    Offset center, {
    required Color fill,
    required Color outline,
    double radius = 6,
  }) {
    final outer = Paint()..color = outline.withValues(alpha: 0.16);
    final ring = Paint()
      ..color = outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    final inner = Paint()..color = fill;

    canvas.drawCircle(center, radius + 4, outer);
    canvas.drawCircle(center, radius + 1.5, ring);
    canvas.drawCircle(center, radius, inner);
  }

  @override
  bool shouldRepaint(covariant _KochiOverviewPainter oldDelegate) {
    return oldDelegate.pickupPosition != pickupPosition ||
        oldDelegate.destinationPosition != destinationPosition ||
        oldDelegate.driverPosition != driverPosition;
  }
}
