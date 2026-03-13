import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class PremiumFleetGallery extends StatelessWidget {
  const PremiumFleetGallery({
    super.key,
    this.title = 'Kochi Taxi Fleet',
    this.subtitle =
        'Reliable city taxis for daily rides, airport transfers, and family travel in Kochi.',
    this.compact = false,
    this.items = taxiFleetItems,
  });

  final String title;
  final String subtitle;
  final bool compact;
  final List<FleetGalleryItem> items;

  @override
  Widget build(BuildContext context) {
    final cardHeight = compact ? 286.0 : 318.0;
    final cardWidth = compact ? 224.0 : 252.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 14),
        SizedBox(
          height: cardHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return _FleetCard(
                item: items[index],
                width: cardWidth,
                compact: compact,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FleetCard extends StatelessWidget {
  const _FleetCard({
    required this.item,
    required this.width,
    required this.compact,
  });

  final FleetGalleryItem item;
  final double width;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final imageHeight = compact ? 92.0 : 112.0;

          return LuxuryPanel(
            radius: 28,
            padding: const EdgeInsets.all(12),
            gradient: LinearGradient(
              colors: [
                item.accent.withValues(alpha: 0.16),
                const Color(0xFF12161C),
                const Color(0xFF101318),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    height: imageHeight,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          item.imageAsset,
                          fit: BoxFit.cover,
                          filterQuality: FilterQuality.high,
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.16),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: LuxuryBadge(
                    label: item.category,
                    accent: item.accent,
                    solid: true,
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.model,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: AppPalette.ink),
                      ),
                      const Spacer(),
                      _FareChip(fareAmount: item.fareAmount, accent: item.accent),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FleetGalleryItem {
  const FleetGalleryItem({
    required this.imageAsset,
    required this.category,
    required this.model,
    required this.fareAmount,
    required this.accent,
  });

  final String imageAsset;
  final String category;
  final String model;
  final int fareAmount;
  final Color accent;
}

class _FareChip extends StatelessWidget {
  const _FareChip({required this.fareAmount, required this.accent});

  final int fareAmount;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: accent.withValues(alpha: 0.20)),
      ),
      child: Text(
        formatCurrency(fareAmount.toDouble()),
        style: Theme.of(
          context,
        ).textTheme.labelMedium?.copyWith(color: AppPalette.ink),
      ),
    );
  }
}

const taxiFleetItems = [
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_standard_modern.jpg',
    category: 'Standard Taxi',
    model: 'City Sedan',
    fareAmount: 280,
    accent: AppPalette.primary,
  ),
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_city_modern.jpg',
    category: 'City Taxi',
    model: 'AC Sedan',
    fareAmount: 340,
    accent: AppPalette.success,
  ),
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_family_modern.jpg',
    category: 'Family Taxi',
    model: 'Innova Family Cab',
    fareAmount: 520,
    accent: AppPalette.blue,
  ),
];

const normalCarFleetItems = [
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_standard_quality.jpg',
    category: 'Hatchback Cab',
    model: 'Swift City Cab',
    fareAmount: 240,
    accent: AppPalette.primary,
  ),
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_city_quality.jpg',
    category: 'Sedan Cab',
    model: 'Hyundai Aura',
    fareAmount: 320,
    accent: AppPalette.success,
  ),
  FleetGalleryItem(
    imageAsset: 'assets/images/taxi_family_quality.jpg',
    category: 'Family Van',
    model: 'Kia Carnival',
    fareAmount: 460,
    accent: AppPalette.blue,
  ),
];
