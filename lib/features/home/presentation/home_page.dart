import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_service/app/application/app_flow_controller.dart';
import 'package:taxi_service/core/config/maps_config.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/features/booking/application/booking_controller.dart';
import 'package:taxi_service/features/map/presentation/map_screen.dart';
import 'package:taxi_service/shared/widgets/brand_logo.dart';
import 'package:taxi_service/shared/widgets/icon_orb_button.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_button.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';
import 'package:taxi_service/shared/widgets/premium_fleet_gallery.dart';
import 'package:taxi_service/shared/widgets/ride_option_card.dart';
import 'package:taxi_service/shared/widgets/route_summary_card.dart';
import 'package:taxi_service/shared/widgets/ride_cta_button.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key, required this.onOpenRideSelection});

  final VoidCallback onOpenRideSelection;

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late final TextEditingController _destinationController;

  @override
  void initState() {
    super.initState();
    _destinationController = TextEditingController();
  }

  @override
  void dispose() {
    _destinationController.dispose();
    super.dispose();
  }

  void _showActionMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _showAccountSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppPalette.panelRaised,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your account', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Text('Demo rider • Kochi city', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 16),
                LuxuryButton(
                  label: 'Log out',
                  bright: false,
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    ref.read(activeRideControllerProvider.notifier).reset();
                    ref.read(appFlowControllerProvider.notifier).goToLogin();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingControllerProvider);
    final bookingController = ref.read(bookingControllerProvider.notifier);
    final mapAvailability = ref.watch(appMapAvailabilityProvider);
    final isMockMap = mapAvailability.mode == AppMapMode.mock;
    final rides = ref.watch(rideOptionsProvider);
    final selectedRide = rides.firstWhere(
      (ride) => ride.id == booking.selectedRideId,
    );

    if (_destinationController.text != booking.destinationInput) {
      _destinationController.value = TextEditingValue(
        text: booking.destinationInput,
        selection: TextSelection.collapsed(
          offset: booking.destinationInput.length,
        ),
      );
    }

    return MapScreen(
      cameraTarget: booking.currentLocation.coordinates,
      pickupPosition: booking.currentLocation.coordinates,
      dropoffPosition: booking.selectedDestination.coordinates,
      showCurrentLocation:
          booking.currentLocation.placeId == 'device-current-location',
      mapPadding: const EdgeInsets.fromLTRB(24, 150, 24, 300),
      overlayGradient: isMockMap
          ? const LinearGradient(
              colors: [
                Color(0xD8010204),
                Color(0x84040609),
                Color(0x24090B10),
                Color(0xE8010204),
              ],
              stops: [0.0, 0.18, 0.54, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
          : const LinearGradient(
              colors: [
                Color(0x98010305),
                Color(0x4C091018),
                Color(0x140E1721),
                Color(0xD8010203),
              ],
              stops: [0.0, 0.18, 0.54, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
      overlay: Stack(
        children: [
          _HomeMapMoodLayer(isMockMap: isMockMap),
          Positioned(
            left: -70,
            top: -40,
            child: IgnorePointer(
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      AppPalette.primary.withValues(alpha: 0.06),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final revealSpacing = constraints.maxHeight > 840 ? 88.0 : 44.0;

                return SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            IconOrbButton(
                              icon: Icons.person_outline_rounded,
                              onTap: _showAccountSheet,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: LuxuryPanel(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                radius: 999,
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.near_me_rounded,
                                      color: AppPalette.primary,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        booking.isLocating
                                            ? 'Locating your pickup...'
                                            : booking.currentLocationLabel,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(color: AppPalette.ink),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconOrbButton(
                              icon: Icons.notifications_none_rounded,
                              onTap: () => _showActionMessage(
                                'No new ride alerts right now.',
                              ),
                            ),
                          ],
                        ).animate().fadeIn(duration: 320.ms),
                        const SizedBox(height: 22),
                        Row(
                          children: const [
                            BrandLogo(compact: true),
                            SizedBox(width: 12),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: LuxuryBadge(
                                  label: 'Kochi city rides',
                                  icon: Icons.diamond_outlined,
                                  solid: true,
                                ),
                              ),
                            ),
                          ],
                        ).animate().fadeIn(delay: 90.ms),
                        const SizedBox(height: 18),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 324),
                          child: Text(
                            'Move through Kochi\nwithout the wait',
                            style: GoogleFonts.cormorantGaramond(
                              fontSize: 49,
                              height: 0.86,
                              letterSpacing: -0.8,
                              fontWeight: FontWeight.w600,
                              color: AppPalette.ink,
                              shadows: [
                                Shadow(
                                  color: Colors.black.withValues(
                                    alpha: 0.44,
                                  ),
                                  blurRadius: 26,
                                  offset: const Offset(0, 10),
                                ),
                                Shadow(
                                  color: Colors.black.withValues(
                                    alpha: 0.12,
                                  ),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                          ),
                        )
                            .animate()
                            .fadeIn(delay: 140.ms)
                            .slideY(begin: 0.08, end: 0),
                        const SizedBox(height: 8),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 300),
                          child: Text(
                            'Book local taxis for Kakkanad, Marine Drive, Fort Kochi, and airport rides with clear fares in rupees.',
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: AppPalette.ink.withValues(alpha: 0.82),
                                  height: 1.32,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.24,
                                      ),
                                      blurRadius: 14,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                          ),
                        ).animate().fadeIn(delay: 180.ms),
                        SizedBox(height: revealSpacing),
                        LuxuryPanel(
                          radius: 34,
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RouteSummaryCard(
                                pickupLabel: booking.currentLocationLabel,
                                destinationLabel: booking.destinationLabel,
                                trailing: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    LuxuryBadge(
                                      label: '${selectedRide.arrivalMinutes} min',
                                      accent: selectedRide.accentColor,
                                      solid: true,
                                    ),
                                    const SizedBox(height: 10),
                                    LuxuryBadge(
                                      label: selectedRide.name,
                                      accent: selectedRide.accentColor,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Book a taxi',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'Choose your destination and pick the right taxi for your Kochi trip.',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppPalette.primary.withValues(
                                        alpha: 0.12,
                                      ),
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: AppPalette.primary.withValues(
                                          alpha: 0.22,
                                        ),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'From',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                        Text(
                                          formatCurrency(selectedRide.priceEstimate),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium
                                              ?.copyWith(
                                                color: AppPalette.primary,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              TextField(
                                controller: _destinationController,
                                onChanged: (value) => bookingController
                                    .setDestinationInput(value),
                                style: Theme.of(context).textTheme.bodyLarge,
                                decoration: const InputDecoration(
                                  hintText: 'Where to?',
                                  prefixIcon: Icon(
                                    Icons.location_on_outlined,
                                    color: AppPalette.route,
                                  ),
                                  suffixIcon: Icon(
                                    Icons.search_rounded,
                                    color: AppPalette.muted,
                                  ),
                                ),
                              ),
                              if (booking.destinationSuggestions.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                SizedBox(
                                  height: 40,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount:
                                        booking.destinationSuggestions.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(width: 10),
                                    itemBuilder: (context, index) {
                                      final suggestion =
                                          booking.destinationSuggestions[index];
                                      return _SuggestionChip(
                                        label: suggestion.label,
                                        onTap: () => bookingController
                                            .selectDestination(suggestion),
                                      );
                                    },
                                  ),
                                ),
                              ],
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  Expanded(
                                    child: _ShortcutButton(
                                      icon: Icons.home_rounded,
                                      label: 'Home',
                                      onTap: bookingController.useHome,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _ShortcutButton(
                                      icon: Icons.business_center_rounded,
                                      label: 'Work',
                                      onTap: bookingController.useWork,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Available taxis',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.titleMedium,
                                    ),
                                  ),
                                  Text(
                                    selectedRide.vehicleModel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              SizedBox(
                                height: 236,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: rides.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(width: 12),
                                  itemBuilder: (context, index) {
                                    final ride = rides[index];
                                    return RideOptionCard(
                                      ride: ride,
                                      compact: true,
                                      selected:
                                          ride.id == booking.selectedRideId,
                                      onTap: () =>
                                          bookingController.selectRide(ride.id),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  const LuxuryBadge(
                                    label: '24/7 Kochi support',
                                    icon: Icons.support_agent_rounded,
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${selectedRide.arrivalMinutes} min arrival',
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(color: AppPalette.ink),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              RideCtaButton(
                                label: 'Choose Taxi',
                                subtitle:
                                    '${selectedRide.name} • ${selectedRide.arrivalMinutes} min arrival',
                                trailingValue: formatCurrency(selectedRide.priceEstimate),
                                leadingIcon: Icons.route_rounded,
                                onPressed: widget.onOpenRideSelection,
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: 260.ms).slideY(begin: 0.08, end: 0),
                        const SizedBox(height: 18),
                        const PremiumFleetGallery(
                              title: 'Kochi taxis near you',
                              subtitle:
                                  'See the taxi types available now for daily Kochi rides, airport pickups, and family trips.',
                              compact: true,
                            )
                            .animate()
                            .fadeIn(delay: 280.ms)
                            .slideY(begin: 0.08, end: 0),
                        const SizedBox(height: 18),
                        const PremiumFleetGallery(
                              title: 'More city cars',
                              subtitle:
                                  'Extra city cars nearby when you want a simple sedan or family van for Kochi traffic.',
                              compact: true,
                              items: normalCarFleetItems,
                            )
                            .animate()
                            .fadeIn(delay: 300.ms)
                            .slideY(begin: 0.08, end: 0),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeMapMoodLayer extends StatelessWidget {
  const _HomeMapMoodLayer({required this.isMockMap});

  final bool isMockMap;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: isMockMap ? 0.08 : 0.18,
              child: Image.asset(
                'assets/images/login_luxury_hero.jpg',
                fit: BoxFit.cover,
                alignment: const Alignment(0.12, -0.52),
              ),
            ),
          ),
          Positioned(
            top: 74,
            left: 16,
            right: 16,
            child: Container(
              height: 250,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                border: Border.all(color: Colors.white.withValues(alpha: 0.04)),
                gradient: LinearGradient(
                  colors: isMockMap
                      ? [
                          const Color(0xB005080B),
                          const Color(0x580A0E14),
                          Colors.transparent,
                        ]
                      : [
                          const Color(0x7205080C),
                          const Color(0x260B1218),
                          Colors.transparent,
                        ],
                  stops: const [0.0, 0.46, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0x66000000),
                    blurRadius: isMockMap ? 34 : 36,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: -24,
            right: -96,
            child: _AmbientMapGlow(
              size: 260,
              colors: [
                AppPalette.primary.withValues(alpha: isMockMap ? 0.05 : 0.08),
                AppPalette.blue.withValues(alpha: isMockMap ? 0.0 : 0.04),
                Colors.transparent,
              ],
            ),
          ),
          Positioned(
            top: 170,
            left: -120,
            child: _AmbientMapGlow(
              size: 300,
              colors: [
                const Color(0xFF12100F).withValues(alpha: 0.08),
                const Color(0xFF0E1116).withValues(alpha: 0.06),
                Colors.transparent,
              ],
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isMockMap
                      ? [
                          const Color(0x34010204),
                          Colors.transparent,
                          const Color(0x6A040507),
                          const Color(0xE8010204),
                        ]
                      : [
                          const Color(0x14010204),
                          Colors.transparent,
                          const Color(0x5206080B),
                          const Color(0xD8010204),
                        ],
                  stops: const [0.0, 0.26, 0.62, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmbientMapGlow extends StatelessWidget {
  const _AmbientMapGlow({required this.size, required this.colors});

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

class _ShortcutButton extends StatelessWidget {
  const _ShortcutButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          gradient: AppPalette.buttonDarkGradient,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppPalette.lineSoft),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: AppPalette.ink),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppPalette.ink),
            ),
          ],
        ),
      ),
    );
  }
}

class _SuggestionChip extends StatelessWidget {
  const _SuggestionChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: AppPalette.panelRaised,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppPalette.lineSoft),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_on_outlined,
              size: 16,
              color: AppPalette.route,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppPalette.ink),
            ),
          ],
        ),
      ),
    );
  }
}
