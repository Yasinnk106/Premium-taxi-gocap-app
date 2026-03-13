import 'dart:math' as math;

import 'package:flutter/material.dart';

class VehicleSideArt extends StatelessWidget {
  const VehicleSideArt({
    super.key,
    this.height = 180,
    this.color = Colors.white,
  });

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final width = height * 1.45;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Positioned(
            bottom: 6,
            child: Container(
              width: width * 0.72,
              height: height * 0.10,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.22,
            child: Container(
              width: width * 0.98,
              height: height * 0.29,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.white, color.withValues(alpha: 0.92)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.circular(height * 0.15),
                border: Border.all(color: Colors.black.withValues(alpha: 0.07)),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.38,
            child: Container(
              width: width * 0.60,
              height: height * 0.21,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.98),
                    const Color(0xFFE6E6E6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(height * 0.18),
                  topRight: Radius.circular(height * 0.14),
                  bottomLeft: Radius.circular(height * 0.08),
                  bottomRight: Radius.circular(height * 0.08),
                ),
                border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.43,
            left: width * 0.27,
            child: Transform.rotate(
              angle: -0.15,
              child: Container(
                width: width * 0.20,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: const Color(0xFF242424).withValues(alpha: 0.84),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.43,
            right: width * 0.23,
            child: Transform.rotate(
              angle: 0.12,
              child: Container(
                width: width * 0.22,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: const Color(0xFF242424).withValues(alpha: 0.84),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: height * 0.17,
            left: width * 0.13,
            child: _Wheel(diameter: height * 0.19),
          ),
          Positioned(
            bottom: height * 0.17,
            right: width * 0.13,
            child: _Wheel(diameter: height * 0.19),
          ),
          Positioned(
            left: width * 0.03,
            bottom: height * 0.33,
            child: Container(
              width: width * 0.04,
              height: height * 0.05,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          Positioned(
            right: width * 0.03,
            bottom: height * 0.31,
            child: Container(
              width: width * 0.05,
              height: height * 0.05,
              decoration: BoxDecoration(
                color: const Color(0xFFEDEDED),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VehicleTopArt extends StatelessWidget {
  const VehicleTopArt({
    super.key,
    required this.color,
    this.width = 64,
    this.height = 120,
    this.angle = 0,
  });

  final Color color;
  final double width;
  final double height;
  final double angle;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: angle,
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 10,
              bottom: 10,
              child: Container(
                width: width * 0.55,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color.withValues(alpha: 0.95), color],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(width * 0.28),
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.08),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 24,
              child: Container(
                width: width * 0.32,
                height: height * 0.18,
                decoration: BoxDecoration(
                  color: const Color(0xFF222222).withValues(alpha: 0.70),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              child: Container(
                width: width * 0.32,
                height: height * 0.18,
                decoration: BoxDecoration(
                  color: const Color(0xFF222222).withValues(alpha: 0.70),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            ...[
              const Offset(-1, -1),
              const Offset(1, -1),
              const Offset(-1, 1),
              const Offset(1, 1),
            ].map(
              (pos) => Positioned(
                left: pos.dx < 0 ? 4 : null,
                right: pos.dx > 0 ? 4 : null,
                top: pos.dy < 0 ? 20 : null,
                bottom: pos.dy > 0 ? 20 : null,
                child: Container(
                  width: width * 0.12,
                  height: height * 0.22,
                  decoration: BoxDecoration(
                    color: const Color(0xFF171717),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MiniVehicleMarker extends StatelessWidget {
  const MiniVehicleMarker({super.key, required this.color, this.angle = 0});

  final Color color;
  final double angle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 30,
      height: 18,
      child: Transform.rotate(
        angle: angle,
        child: Stack(
          children: [
            Center(
              child: Container(
                width: 24,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x16000000),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 8,
              right: 8,
              top: 5,
              bottom: 5,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WaveBars extends StatelessWidget {
  const WaveBars({super.key, required this.heights, this.color});

  final List<double> heights;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(heights.length, (index) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 1.5),
            child: Container(
              height: heights[index],
              decoration: BoxDecoration(
                color: color ?? const Color(0xFF67D78F),
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class RadialTicks extends StatelessWidget {
  const RadialTicks({super.key, this.size = 150});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _TickPainter()),
    );
  }
}

class _TickPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    final paint = Paint()
      ..color = const Color(0xFFE4E4E4)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 60; i++) {
      final angle = -math.pi / 2 + (math.pi * 2 * i / 60);
      final outer = Offset(
        center.dx + math.cos(angle) * radius,
        center.dy + math.sin(angle) * radius,
      );
      final inner = Offset(
        center.dx + math.cos(angle) * (radius - (i % 5 == 0 ? 8 : 4)),
        center.dy + math.sin(angle) * (radius - (i % 5 == 0 ? 8 : 4)),
      );
      canvas.drawLine(inner, outer, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _Wheel extends StatelessWidget {
  const _Wheel({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: diameter * 0.42,
          height: diameter * 0.42,
          decoration: const BoxDecoration(
            color: Color(0xFFD7D7D7),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
