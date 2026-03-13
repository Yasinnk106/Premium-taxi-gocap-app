import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class IconOrbButton extends StatelessWidget {
  const IconOrbButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 48,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(size),
        child: Ink(
          width: size,
          height: size,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppPalette.panelRaised.withValues(alpha: 0.98),
                AppPalette.backgroundElevated.withValues(alpha: 0.98),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(size),
            border: Border.all(color: AppPalette.lineSoft),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.24),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(icon, color: AppPalette.ink, size: 20),
        ),
      ),
    );
  }
}
