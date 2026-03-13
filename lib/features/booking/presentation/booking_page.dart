import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/features/booking/application/booking_controller.dart';
import 'package:taxi_service/shared/widgets/icon_orb_button.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_map_surface.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';
import 'package:taxi_service/shared/models/ride_option.dart';
import 'package:taxi_service/shared/widgets/premium_fleet_gallery.dart';
import 'package:taxi_service/shared/widgets/ride_option_card.dart';
import 'package:taxi_service/shared/widgets/route_summary_card.dart';
import 'package:taxi_service/shared/widgets/ride_cta_button.dart';

class BookingPage extends ConsumerWidget {
  const BookingPage({
    super.key,
    required this.onBack,
    required this.onContinue,
  });

  final VoidCallback onBack;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingControllerProvider);
    final bookingController = ref.read(bookingControllerProvider.notifier);
    final rides = ref.watch(rideOptionsProvider);
    final selectedRide = bookingController.selectedRide;

    return Scaffold(
      backgroundColor: AppPalette.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconOrbButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    onTap: onBack,
                  ),
                  const Spacer(),
                  Text(
                    'Taxi Selection',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  IconOrbButton(
                    icon: Icons.tune_rounded,
                    onTap: () => _showFilterSheet(
                      context,
                      bookingController: bookingController,
                      rides: rides,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView(
                  children: [
                    SizedBox(
                      height: 236,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: LuxuryMapSurface(
                              cameraTarget: booking.currentLocation.coordinates,
                              userLocation: booking.currentLocation.coordinates,
                              destination:
                                  booking.selectedDestination.coordinates,
                              showMyLocation:
                                  booking.currentLocation.placeId ==
                                  'device-current-location',
                            ),
                          ),
                          Positioned(
                            left: 14,
                            top: 14,
                            child: LuxuryBadge(
                              label:
                                  '${selectedRide.arrivalMinutes} min away',
                              accent: selectedRide.accentColor,
                              solid: true,
                            ),
                          ),
                          Positioned(
                            right: 14,
                            top: 14,
                            child: LuxuryBadge(
                              label: selectedRide.name,
                              accent: selectedRide.accentColor,
                            ),
                          ),
                          Positioned(
                            left: 14,
                            right: 14,
                            bottom: 14,
                            child: LuxuryPanel(
                              radius: 24,
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.flag_rounded,
                                    color: AppPalette.route,
                                    size: 18,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      booking.destinationLabel,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: AppPalette.ink),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    formatCurrency(selectedRide.priceEstimate),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(color: AppPalette.primary),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(duration: 350.ms),
                    const SizedBox(height: 18),
                    RouteSummaryCard(
                      pickupLabel: booking.currentLocationLabel,
                      destinationLabel: booking.destinationLabel,
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Estimated total',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            formatCurrency(selectedRide.priceEstimate),
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: AppPalette.primary),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.06, end: 0),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        LuxuryBadge(
                          label: '${selectedRide.seatCount} seats',
                          icon: Icons.event_seat_outlined,
                        ),
                        LuxuryBadge(
                          label: '${selectedRide.luggageCount} bags',
                          icon: Icons.work_outline_rounded,
                        ),
                        const LuxuryBadge(
                          label: 'Verified driver',
                          icon: Icons.verified_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const PremiumFleetGallery(
                      title: 'Kochi taxi fleet',
                      subtitle:
                          'Popular taxis for Marine Drive, Fort Kochi, Edappally, and airport pickups.',
                    ),
                    const SizedBox(height: 18),
                    const PremiumFleetGallery(
                      title: 'More cars nearby',
                      subtitle:
                          'Extra city cars nearby when you want a simple sedan or family van.',
                      items: normalCarFleetItems,
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Choose your taxi',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Every option includes live route guidance, AC, and a verified local driver.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    ...[
                      for (var index = 0; index < rides.length; index++) ...[
                        RideOptionCard(
                          ride: rides[index],
                          selected: rides[index].id == booking.selectedRideId,
                          onTap: () =>
                              bookingController.selectRide(rides[index].id),
                        ),
                        if (index != rides.length - 1)
                          const SizedBox(height: 14),
                      ],
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 14),
              LuxuryPanel(
                radius: 30,
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selectedRide.name,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${selectedRide.arrivalMinutes} min arrival • ${selectedRide.vehicleModel}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          formatCurrency(selectedRide.priceEstimate),
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: AppPalette.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    RideCtaButton(
                      label: 'Confirm Ride',
                      subtitle:
                          '${selectedRide.name} • ${selectedRide.arrivalMinutes} min arrival',
                      trailingValue: formatCurrency(selectedRide.priceEstimate),
                      onPressed: () {
                        ref
                            .read(activeRideControllerProvider.notifier)
                            .assignDriver(
                              booking: booking,
                              selectedRide: selectedRide,
                            );
                        onContinue();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _showFilterSheet(
    BuildContext context, {
    required BookingController bookingController,
    required List<RideOption> rides,
  }) {
    final cheapestRide = rides.reduce(
      (a, b) => a.priceEstimate <= b.priceEstimate ? a : b,
    );
    final fastestRide = rides.reduce(
      (a, b) => a.arrivalMinutes <= b.arrivalMinutes ? a : b,
    );
    final familyRide = rides.reduce(
      (a, b) => a.seatCount >= b.seatCount ? a : b,
    );

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppPalette.panelRaised,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Quick filters', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'Choose a fast way to jump to the right taxi.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                _FilterTile(
                  title: 'Lowest fare',
                  subtitle: '${cheapestRide.name} • ${formatCurrency(cheapestRide.priceEstimate)}',
                  icon: Icons.currency_rupee_rounded,
                  onTap: () {
                    bookingController.selectRide(cheapestRide.id);
                    Navigator.of(context).pop();
                  },
                ),
                _FilterTile(
                  title: 'Fastest arrival',
                  subtitle: '${fastestRide.name} • ${fastestRide.arrivalMinutes} min',
                  icon: Icons.bolt_rounded,
                  onTap: () {
                    bookingController.selectRide(fastestRide.id);
                    Navigator.of(context).pop();
                  },
                ),
                _FilterTile(
                  title: 'Most seats',
                  subtitle: '${familyRide.name} • ${familyRide.seatCount} seats',
                  icon: Icons.groups_rounded,
                  onTap: () {
                    bookingController.selectRide(familyRide.id);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FilterTile extends StatelessWidget {
  const _FilterTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppPalette.panel,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppPalette.lineSoft),
            ),
            child: Row(
              children: [
                Icon(icon, color: AppPalette.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                    ],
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
