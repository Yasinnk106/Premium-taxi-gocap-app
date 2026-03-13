import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/core/utils/formatters.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/features/booking/data/mock_ride_options.dart';
import 'package:taxi_service/shared/widgets/icon_orb_button.dart';
import 'package:taxi_service/shared/widgets/luxury_badge.dart';
import 'package:taxi_service/shared/widgets/luxury_button.dart';
import 'package:taxi_service/shared/widgets/luxury_map_surface.dart';
import 'package:taxi_service/shared/widgets/luxury_panel.dart';

class DriverAssignedPage extends ConsumerWidget {
  const DriverAssignedPage({
    super.key,
    required this.onBack,
    required this.onTrackRide,
  });

  final VoidCallback onBack;
  final VoidCallback onTrackRide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ride = ref.watch(activeRideControllerProvider);
    final driver = ride.driver;
    final rideAsset = _rideAssetForName(ride.rideName);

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
                      Colors.black.withValues(alpha: 0.20),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.88),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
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
                      LuxuryBadge(
                        label: '${ride.etaMinutes} min',
                        icon: Icons.timelapse_rounded,
                        accent: AppPalette.route,
                        solid: true,
                      ),
                      const Spacer(),
                      IconOrbButton(
                        icon: Icons.more_horiz_rounded,
                        onTap: () => _showRideDetailsSheet(context, ride, driver),
                      ),
                    ],
                  ).animate().fadeIn(duration: 320.ms),
                  const SizedBox(height: 20),
                  const LuxuryBadge(
                    label: 'Driver confirmed',
                    icon: Icons.verified_rounded,
                    accent: AppPalette.success,
                    solid: true,
                  ).animate().fadeIn(delay: 80.ms),
                  const SizedBox(height: 12),
                  Text(
                    'Your taxi is on the way',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ).animate().fadeIn(delay: 120.ms),
                  const SizedBox(height: 8),
                  Text(
                    'A verified local driver has been assigned and your cab is heading to your pickup point.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppPalette.ink.withValues(alpha: 0.74),
                    ),
                  ).animate().fadeIn(delay: 160.ms),
                  const Spacer(),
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${driver.rating.toStringAsFixed(1)} rating • ${driver.completedTripsLabel}',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    driver.name,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.headlineMedium,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    ride.rideName ?? 'Local taxi reserved',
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
                              width: 92,
                              height: 92,
                              child: SvgPicture.asset(driver.avatarAsset),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (rideAsset != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: SizedBox(
                              height: 132,
                              width: double.infinity,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    rideAsset,
                                    fit: BoxFit.cover,
                                    filterQuality: FilterQuality.high,
                                  ),
                                  DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.black.withValues(alpha: 0.06),
                                          Colors.black.withValues(alpha: 0.76),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: 12,
                                    right: 12,
                                    bottom: 12,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            driver.vehicleModel,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyLarge
                                                ?.copyWith(
                                                  color: AppPalette.ink,
                                                ),
                                          ),
                                        ),
                                        if (ride.fareEstimate != null) ...[
                                          const SizedBox(width: 10),
                                          LuxuryBadge(
                                            label:
                                                formatCurrency(ride.fareEstimate!),
                                            accent: AppPalette.primary,
                                            solid: true,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (rideAsset != null) const SizedBox(height: 16),
                        _RouteStrip(
                          pickupLabel: ride.pickupLabel,
                          destinationLabel: ride.destinationLabel,
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            IconOrbButton(
                              icon: Icons.call_rounded,
                              onTap: () => _showActionToast(
                                context,
                                'Calling ${driver.name}',
                              ),
                            ),
                            const SizedBox(width: 12),
                            IconOrbButton(
                              icon: Icons.message_rounded,
                              onTap: () => _showActionToast(
                                context,
                                'Message sent to ${driver.name}',
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                color: AppPalette.panelRaised,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppPalette.lineSoft),
                              ),
                              child: Text(
                                driver.plateNumber,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: AppPalette.ink),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        LuxuryButton(
                          label: 'Track Driver',
                          trailingIcon: Icons.route_rounded,
                          onPressed: onTrackRide,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 180.ms).slideY(begin: 0.1, end: 0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _showActionToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  static void _showRideDetailsSheet(
    BuildContext context,
    dynamic ride,
    dynamic driver,
  ) {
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
                Text('Ride details', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 12),
                Text('Driver: ${driver.name}', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 6),
                Text('Car: ${driver.vehicleModel}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 6),
                Text('Plate: ${driver.plateNumber}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 6),
                Text('Pickup: ${ride.pickupLabel}', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 6),
                Text('Dropoff: ${ride.destinationLabel}', style: Theme.of(context).textTheme.bodyMedium),
                if (ride.fareEstimate != null) ...[
                  const SizedBox(height: 6),
                  Text('Fare: ${formatCurrency(ride.fareEstimate!)}', style: Theme.of(context).textTheme.bodyMedium),
                ],
                const SizedBox(height: 16),
                LuxuryButton(
                  label: 'Share Trip',
                  bright: false,
                  onPressed: () {
                    Navigator.of(context).pop();
                    _showActionToast(context, 'Trip sharing will be connected in the next backend pass.');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String? _rideAssetForName(String? rideName) {
    if (rideName == null) {
      return null;
    }

    for (final ride in mockRideOptions) {
      if (ride.name == rideName) {
        return ride.imageAsset;
      }
    }

    return null;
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
