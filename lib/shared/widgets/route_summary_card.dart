import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class RouteSummaryCard extends StatelessWidget {
  const RouteSummaryCard({
    super.key,
    required this.pickupLabel,
    required this.destinationLabel,
    this.trailing,
    this.gradient,
  });

  final String pickupLabel;
  final String destinationLabel;
  final Widget? trailing;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return LuxuryPanel(
      radius: 26,
      padding: const EdgeInsets.all(16),
      gradient: gradient ?? AppPalette.elevatedCardGradient,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              children: [
                _RouteStop(
                  label: 'Pickup',
                  value: pickupLabel,
                  dotColor: AppPalette.primary,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: 1,
                      height: 20,
                      color: AppPalette.lineSoft,
                    ),
                  ),
                ),
                _RouteStop(
                  label: 'Dropoff',
                  value: destinationLabel,
                  dotColor: AppPalette.route,
                ),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
  }
}

class _RouteStop extends StatelessWidget {
  const _RouteStop({
    required this.label,
    required this.value,
    required this.dotColor,
  });

  final String label;
  final String value;
  final Color dotColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
              border: Border.all(color: AppPalette.background, width: 2),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppPalette.ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
