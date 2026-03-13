import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/features/history/presentation/history_data.dart';
import 'package:taxi_service/shared/widgets/app_backdrop.dart';
import 'package:taxi_service/shared/widgets/premium_container.dart';
import 'package:taxi_service/shared/widgets/section_title.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final totalSpend = tripHistory.fold<double>(
      0,
      (sum, item) => sum + item.amount,
    );
    final totalCarbonSaved = tripHistory.fold<double>(
      0,
      (sum, item) => sum + item.carbonSavedKg,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Trip History')),
      body: AppBackdrop(
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PremiumContainer(
                  gradient: AppPalette.accentGradient,
                  borderColor: const Color(0x4DFFFFFF),
                  child: Row(
                    children: [
                      Expanded(
                        child: _Stat(
                          label: 'Total Spend',
                          value: formatCurrency(totalSpend),
                          textColor: Colors.white,
                        ),
                      ),
                      Expanded(
                        child: _Stat(
                          label: 'CO2 Saved',
                          value: '${totalCarbonSaved.toStringAsFixed(1)} kg',
                          textColor: Colors.white,
                        ),
                      ),
                      Expanded(
                        child: _Stat(
                          label: 'Trips',
                          value: '${tripHistory.length}',
                          textColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const SectionTitle(
                  title: 'Recent rides',
                  subtitle: 'Past bookings, fares, and ratings',
                ),
                const SizedBox(height: 10),
                ...tripHistory.map(
                  (ride) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: PremiumContainer(
                      borderRadius: 18,
                      color: Colors.white.withValues(alpha: 0.84),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF2F5FB),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  ride.tag,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                ride.id,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${ride.pickup} → ${ride.dropoff}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            formatRideDate(ride.date),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                formatCurrency(ride.amount),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '⭐ ${ride.rating.toStringAsFixed(1)}',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: AppPalette.ink),
                              ),
                              const Spacer(),
                              Text(
                                '${ride.carbonSavedKg.toStringAsFixed(1)}kg saved',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    required this.label,
    required this.value,
    required this.textColor,
  });

  final String label;
  final String value;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: textColor,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: textColor.withValues(alpha: 0.9),
          ),
        ),
      ],
    );
  }
}
