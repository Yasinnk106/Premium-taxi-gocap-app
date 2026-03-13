import 'package:flutter/material.dart';

class PremiumContainer extends StatelessWidget {
  const PremiumContainer({
    super.key,
    required this.child,
    this.gradient,
    this.color,
    this.padding = const EdgeInsets.all(18),
    this.borderRadius = 24,
    this.borderColor = const Color(0x26FFFFFF),
  });

  final Widget child;
  final Gradient? gradient;
  final Color? color;
  final EdgeInsets padding;
  final double borderRadius;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: gradient,
        color: gradient == null
            ? (color ?? Colors.white.withValues(alpha: 0.90))
            : null,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120A213A),
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: child,
    );
  }
}
