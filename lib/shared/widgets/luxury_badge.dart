import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class LuxuryBadge extends StatelessWidget {
  const LuxuryBadge({
    super.key,
    required this.label,
    this.icon,
    this.accent = AppPalette.primary,
    this.solid = false,
  });

  final String label;
  final IconData? icon;
  final Color accent;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    final background = solid
        ? accent.withValues(alpha: 0.18)
        : AppPalette.panelRaised.withValues(alpha: 0.9);
    final borderColor = solid
        ? accent.withValues(alpha: 0.28)
        : AppPalette.lineSoft;
    final foreground = solid ? accent : AppPalette.ink;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}
