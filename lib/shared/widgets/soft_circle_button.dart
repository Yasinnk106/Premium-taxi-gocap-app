import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class SoftCircleButton extends StatelessWidget {
  const SoftCircleButton({
    super.key,
    required this.icon,
    this.onTap,
    this.size = 46,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Ink(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, size: 19, color: AppPalette.ink),
      ),
    );
  }
}
