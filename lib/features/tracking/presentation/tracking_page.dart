import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/shared/widgets/icon_orb_button.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_button.dart';
import 'package:taxi_service/shared/widgets/luxury_map_surface.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class TrackingPage extends ConsumerStatefulWidget {
  const TrackingPage({
    super.key,
    required this.onBack,
    required this.onLogout,
  });

  final VoidCallback onBack;
  final VoidCallback onLogout;

  @override
  ConsumerState<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends ConsumerState<TrackingPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      final activeRide = ref.read(activeRideControllerProvider);
      if (activeRide.routeProgress >= 1.0) {
        timer.cancel();
        return;
      }

      ref.read(activeRideControllerProvider.notifier).stepTracking();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ride = ref.watch(activeRideControllerProvider);
    final driver = ride.driver;

    if (driver == null) {
      return const SizedBox.shrink();
    }

    return Scaffold(
      backgroundColor: AppPalette.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: LuxuryMapSurface(
              cameraTarget: ride.driverPosition,
              userLocation: ride.pickupPosition,
              destination: ride.destinationPosition,
              driverLocation: ride.driverPosition,
              borderRadius: BorderRadius.zero,
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.18),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.9),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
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
                              icon: Icons.arrow_back_ios_new_rounded,
                              onTap: widget.onBack,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Center(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: LuxuryBadge(
                                    label: '${ride.etaMinutes} min ETA',
                                    icon: Icons.access_time_filled_rounded,
                                    accent: AppPalette.route,
                                    solid: true,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconOrbButton(
                              icon: Icons.call_outlined,
                              onTap: () => _showActionToast(
                                context,
                                'Calling ${driver.name}',
                              ),
                            ),
                          ],
                        ).animate().fadeIn(duration: 320.ms),
                        const SizedBox(height: 18),
                        _TrackingPill(
                          label: ride.destinationLabel,
                          icon: Icons.flag_rounded,
                        ).animate().fadeIn(delay: 60.ms),
                        const SizedBox(height: 12),
                        Text(
                          'Driver arriving',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ).animate().fadeIn(delay: 100.ms),
                        const SizedBox(height: 8),
                        Text(
                          'Live route tracking is active and your driver is taking the quickest route through Kochi traffic.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppPalette.ink.withValues(alpha: 0.74),
                              ),
                        ).animate().fadeIn(delay: 140.ms),
                        const SizedBox(height: 24),
                        LuxuryPanel(
                          radius: 32,
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Estimated arrival',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.bodySmall,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          '${ride.etaMinutes.toString().padLeft(2, '0')}:00',
                                          style: Theme.of(context)
                                              .textTheme
                                              .headlineLarge
                                              ?.copyWith(fontSize: 50),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          '${(ride.routeProgress * 100).round()}% of route completed',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(color: AppPalette.ink),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  SizedBox(
                                    width: 78,
                                    height: 78,
                                    child: SvgPicture.asset(driver.avatarAsset),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: ride.routeProgress,
                                  minHeight: 10,
                                  backgroundColor: AppPalette.panelMuted,
                                  color: AppPalette.primary,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'Chauffeur assigned',
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'En route',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Arrival',
                                      textAlign: TextAlign.end,
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppPalette.panelRaised,
                                  borderRadius: BorderRadius.circular(22),
                                  border: Border.all(
                                    color: AppPalette.lineSoft,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            driver.name,
                                            style: Theme.of(
                                              context,
                                            ).textTheme.titleMedium,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${driver.vehicleModel} • ${driver.plateNumber}',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    const LuxuryBadge(
                                      label: 'Live route',
                                      icon: Icons.route_rounded,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              _RouteStrip(
                                pickupLabel: ride.pickupLabel,
                                destinationLabel: ride.destinationLabel,
                              ),
                              const SizedBox(height: 18),
                              LuxuryButton(
                                label: 'Book Another Ride',
                                onPressed: widget.onBack,
                                bright: false,
                              ),
                              const SizedBox(height: 10),
                              Center(
                                child: TextButton.icon(
                                  onPressed: widget.onLogout,
                                  icon: const Icon(
                                    Icons.logout_rounded,
                                    size: 18,
                                    color: AppPalette.muted,
                                  ),
                                  label: Text(
                                    'Log out',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: AppPalette.muted,
                                        ),
                                  ),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppPalette.muted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ).animate().fadeIn(delay: 180.ms).slideY(begin: 0.08, end: 0),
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

class _RouteStrip extends StatelessWidget {
  const _RouteStrip({
    required this.pickupLabel,
    required this.destinationLabel,
  });

  final String pickupLabel;
  final String destinationLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppPalette.panelRaised,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppPalette.lineSoft),
      ),
      child: Column(
        children: [
          _RouteRow(
            icon: Icons.radio_button_checked_rounded,
            iconColor: AppPalette.primary,
            label: 'Pickup',
            value: pickupLabel,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: 1,
                height: 18,
                color: AppPalette.lineSoft,
              ),
            ),
          ),
          _RouteRow(
            icon: Icons.location_on_rounded,
            iconColor: AppPalette.route,
            label: 'Dropoff',
            value: destinationLabel,
          ),
        ],
      ),
    );
  }
}

void _showActionToast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

class _TrackingPill extends StatelessWidget {
  const _TrackingPill({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 320),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppPalette.primary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: AppPalette.primary.withValues(alpha: 0.24),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, size: 14, color: AppPalette.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: AppPalette.primary),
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

class _RouteRow extends StatelessWidget {
  const _RouteRow({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Icon(icon, size: 16, color: iconColor),
        ),
        const SizedBox(width: 10),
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
