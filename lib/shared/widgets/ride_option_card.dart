import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/shared/models/ride_option.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class RideOptionCard extends StatelessWidget {
  const RideOptionCard({
    super.key,
    required this.ride,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final RideOption ride;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final width = compact ? 194.0 : double.infinity;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: (selected ? ride.accentColor : Colors.black).withValues(
                alpha: selected ? 0.18 : 0.14,
              ),
              blurRadius: selected ? 26 : 16,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: LuxuryPanel(
          radius: 30,
          padding: EdgeInsets.all(compact ? 14 : 18),
          gradient: LinearGradient(
            colors: [
              selected
                  ? ride.accentColor.withValues(alpha: 0.20)
                  : const Color(0xFF13171C),
              const Color(0xFF1A1F27),
              const Color(0xFF101318),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          child: compact
              ? _CompactRideOptionContent(ride: ride, selected: selected)
              : _ExpandedRideOptionContent(ride: ride, selected: selected),
        ),
      ),
    );
  }
}

class _CompactRideOptionContent extends StatelessWidget {
  const _CompactRideOptionContent({required this.ride, required this.selected});

  final RideOption ride;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ride.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontSize: 15.0),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.directions_car_filled_rounded,
                        size: 13,
                        color: ride.accentColor,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          ride.vehicleModel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 10.2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _SelectionOrb(selected: selected),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppPalette.panelRaised,
                border: Border.all(color: AppPalette.lineSoft),
              ),
              child: _RideImageAsset(
                assetPath: ride.imageAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                formatCurrency(ride.priceEstimate),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(
                  color: AppPalette.ink,
                  fontSize: 14.0,
                ),
              ),
            ),
            const SizedBox(width: 6),
            _IconMetaChip(
              icon: Icons.star_rounded,
              label: ride.driverRating.toStringAsFixed(1),
              iconColor: AppPalette.yellow,
              compact: true,
            ),
            const SizedBox(width: 4),
            _IconMetaChip(
              icon: Icons.schedule_rounded,
              label: '${ride.arrivalMinutes}m',
              compact: true,
            ),
          ],
        ),
      ],
    );
  }
}

class _ExpandedRideOptionContent extends StatelessWidget {
  const _ExpandedRideOptionContent({
    required this.ride,
    required this.selected,
  });

  final RideOption ride;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ride.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ride.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _PricePill(ride: ride),
                const SizedBox(height: 10),
                _SelectionOrb(selected: selected),
              ],
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          height: 164,
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppPalette.panelRaised,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppPalette.lineSoft),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _RideImageAsset(assetPath: ride.imageAsset, fit: BoxFit.cover),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.08),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Icon(
              Icons.directions_car_filled_rounded,
              size: 18,
              color: ride.accentColor,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                ride.vehicleModel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(
                  context,
                ).textTheme.bodyLarge?.copyWith(color: AppPalette.ink),
              ),
            ),
            const SizedBox(width: 10),
            LuxuryBadge(
              label: _tierLabel(ride.tier),
              accent: ride.accentColor,
              solid: true,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _IconMetaChip(
              icon: Icons.star_rounded,
              label: '${ride.driverRating.toStringAsFixed(1)} rating',
              iconColor: AppPalette.yellow,
            ),
            _IconMetaChip(
              icon: Icons.schedule_rounded,
              label: '${ride.arrivalMinutes} min ETA',
            ),
            _MetaChip(label: '${ride.seatCount} seats'),
            _MetaChip(label: '${ride.luggageCount} bags'),
            _MetaChip(label: 'AC cab'),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Text(
              'Arrival in ${ride.arrivalMinutes} min',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppPalette.ink),
            ),
            const Spacer(),
            Text(
              formatCurrency(ride.priceEstimate),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: AppPalette.ink),
            ),
          ],
        ),
      ],
    );
  }

  String _tierLabel(RideTier tier) {
    return switch (tier) {
      RideTier.business => 'Standard',
      RideTier.comfort => 'City',
      RideTier.premium => 'Family',
    };
  }
}

class _RideImageAsset extends StatelessWidget {
  const _RideImageAsset({required this.assetPath, required this.fit});

  final String assetPath;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    if (assetPath.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(assetPath, fit: fit);
    }

    return Image.asset(
      assetPath,
      fit: fit,
      width: double.infinity,
      filterQuality: FilterQuality.high,
    );
  }
}

class _PricePill extends StatelessWidget {
  const _PricePill({required this.ride});

  final RideOption ride;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: ride.accentColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: ride.accentColor.withValues(alpha: 0.24)),
      ),
      child: Text(
        formatCurrency(ride.priceEstimate),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: ride.accentColor,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppPalette.panelRaised,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppPalette.lineSoft),
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.bodySmall,
      ),
    );
  }
}

class _IconMetaChip extends StatelessWidget {
  const _IconMetaChip({
    required this.icon,
    required this.label,
    this.iconColor,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final Color? iconColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppPalette.panelRaised,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppPalette.lineSoft),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: compact ? 10 : 14,
            color: iconColor ?? AppPalette.primary,
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              fontSize: compact ? 9.2 : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectionOrb extends StatelessWidget {
  const _SelectionOrb({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        color: selected ? AppPalette.primary : AppPalette.panelMuted,
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppPalette.primary : AppPalette.lineSoft,
        ),
      ),
      child: Icon(
        Icons.check_rounded,
        size: 15,
        color: selected ? AppPalette.background : AppPalette.muted,
      ),
    );
  }
}
