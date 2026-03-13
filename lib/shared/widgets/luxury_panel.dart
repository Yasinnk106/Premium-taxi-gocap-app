import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class LuxuryPanel extends StatelessWidget {
  const LuxuryPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 28,
    this.gradient,
    this.showHighlight = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Gradient? gradient;
  final bool showHighlight;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            gradient: gradient ?? AppPalette.cardGradient,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: AppPalette.lineSoft),
            boxShadow: const [
              BoxShadow(
                color: AppPalette.shadow,
                blurRadius: 38,
                offset: Offset(0, 18),
              ),
              BoxShadow(
                color: Color(0x1AFFFFFF),
                blurRadius: 2,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (showHighlight)
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppPalette.shimmer,
                            Colors.transparent,
                            Colors.transparent,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          stops: const [0, 0.28, 1],
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(padding: padding, child: child),
            ],
          ),
        ),
      ),
    );
  }
}
