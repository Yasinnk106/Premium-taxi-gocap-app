import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class AppBackdrop extends StatelessWidget {
  const AppBackdrop({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppPalette.shellGradient),
      child: Stack(
        children: [
          const Positioned(
            top: -58,
            left: -26,
            child: _GlowOrb(
              size: 220,
              colors: [Color(0x08D6B174), Color(0x00D6B174)],
            ),
          ),
          const Positioned(
            top: 80,
            right: -48,
            child: _GlowOrb(
              size: 180,
              colors: [Color(0x0516232D), Color(0x0016232D)],
            ),
          ),
          const Positioned(
            bottom: -74,
            left: 24,
            child: _GlowOrb(
              size: 240,
              colors: [Color(0x06201914), Color(0x00201914)],
            ),
          ),
          const Positioned(
            bottom: -80,
            right: -16,
            child: _GlowOrb(
              size: 220,
              colors: [Color(0x04FFFFFF), Color(0x00FFFFFF)],
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.colors});

  final double size;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: colors),
      ),
    );
  }
}
