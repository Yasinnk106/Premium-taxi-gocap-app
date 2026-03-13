import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taxi_service/app/application/app_flow_controller.dart';
import 'package:taxi_service/core/theme/app_palette.dart';
import 'package:taxi_service/features/auth/presentation/login_page.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/features/booking/presentation/booking_page.dart';
import 'package:taxi_service/features/driver/presentation/driver_assigned_page.dart';
import 'package:taxi_service/features/home/presentation/home_page.dart';
import 'package:taxi_service/features/tracking/presentation/tracking_page.dart';
import 'package:taxi_service/shared/models/active_ride.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final requestedStage = ref.watch(appFlowControllerProvider);
    final activeRide = ref.watch(activeRideControllerProvider);
    final stage = _resolveStage(requestedStage, activeRide);

    final page = switch (stage) {
      AppFlowStage.login => LoginPage(
        key: const ValueKey('login'),
        onLogin: ref.read(appFlowControllerProvider.notifier).goToHome,
      ),
      AppFlowStage.home => HomePage(
        key: const ValueKey('home'),
        onOpenRideSelection: ref
            .read(appFlowControllerProvider.notifier)
            .goToRideSelection,
      ),
      AppFlowStage.rideSelection => BookingPage(
        key: const ValueKey('selection'),
        onBack: ref.read(appFlowControllerProvider.notifier).goToHome,
        onContinue: ref
            .read(appFlowControllerProvider.notifier)
            .goToDriverAssigned,
      ),
      AppFlowStage.driverAssigned => DriverAssignedPage(
        key: const ValueKey('driver'),
        onBack: ref.read(appFlowControllerProvider.notifier).goToRideSelection,
        onTrackRide: () {
          ref.read(activeRideControllerProvider.notifier).startTracking();
          ref.read(appFlowControllerProvider.notifier).goToTracking();
        },
      ),
      AppFlowStage.tracking => TrackingPage(
        key: const ValueKey('tracking'),
        onBack: () {
          ref.read(activeRideControllerProvider.notifier).reset();
          ref.read(appFlowControllerProvider.notifier).goToHome();
        },
        onLogout: () {
          ref.read(activeRideControllerProvider.notifier).reset();
          ref.read(appFlowControllerProvider.notifier).goToLogin();
        },
      ),
    };

    return ColoredBox(
      color: AppPalette.background,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          final slide = Tween<Offset>(
            begin: const Offset(0.08, 0),
            end: Offset.zero,
          ).animate(animation);

          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slide, child: child),
          );
        },
        child: page,
      ),
    );
  }

  AppFlowStage _resolveStage(
    AppFlowStage requestedStage,
    ActiveRide activeRide,
  ) {
    switch (requestedStage) {
      case AppFlowStage.login:
      case AppFlowStage.home:
      case AppFlowStage.rideSelection:
        return requestedStage;
      case AppFlowStage.driverAssigned:
        if (activeRide.driver != null &&
            activeRide.status == RideStatus.driverAssigned) {
          return AppFlowStage.driverAssigned;
        }
        return AppFlowStage.home;
      case AppFlowStage.tracking:
        if (activeRide.driver != null &&
            activeRide.status == RideStatus.tracking) {
          return AppFlowStage.tracking;
        }
        return AppFlowStage.home;
    }
  }
}
