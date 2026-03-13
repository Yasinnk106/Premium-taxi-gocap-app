import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/app/app.dart';
import 'package:taxi_service/core/config/maps_config.dart';
import 'package:taxi_service/features/booking/application/active_ride_controller.dart';
import 'package:taxi_service/features/booking/data/mock_driver_profile.dart';
import 'package:taxi_service/features/booking/presentation/booking_page.dart';
import 'package:taxi_service/features/tracking/presentation/tracking_page.dart';
import 'package:taxi_service/shared/models/active_ride.dart';
import 'package:taxi_service/shared/widgets/premium_fleet_gallery.dart';

class _TestActiveRideController extends ActiveRideController {
  _TestActiveRideController(ActiveRide value) : super() {
    state = value;
  }
}

void _noop() {}

const _mockMapAvailability = AppMapAvailability(
  mode: AppMapMode.mock,
  reason: AppMapAvailabilityReason.missingKey,
  bannerTitle: '',
  bannerMessage: '',
);

void main() {
  testWidgets('loads premium login view', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: TaxiServiceApp()));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('GOCAP'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.text('Sign in to GOCAP'), findsOneWidget);
  });

  testWidgets('home screen renders without overflow after login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appMapAvailabilityProvider.overrideWithValue(_mockMapAvailability),
        ],
        child: const TaxiServiceApp(),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 1));

    await tester.ensureVisible(find.text('Sign In'));
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Book a taxi'), findsOneWidget);
    expect(find.text('More city cars'), findsOneWidget);
    expect(find.text('₹240'), findsOneWidget);
    expect(find.text('Mock map mode'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tracking screen renders without overflow on small heights', (
    WidgetTester tester,
  ) async {
    final controller = _TestActiveRideController(
      const ActiveRide(
        status: RideStatus.tracking,
        pickupLabel: 'Panampilly Nagar, Kochi',
        destinationLabel: 'Marine Drive, Kochi',
        pickupPosition: LatLng(9.9668, 76.2973),
        destinationPosition: LatLng(9.9816, 76.2742),
        driverOrigin: LatLng(9.9923, 76.3078),
        driverPosition: LatLng(9.9791, 76.2925),
        etaMinutes: 7,
        routeProgress: 0.58,
        driver: khalidDriver,
        rideName: 'Toyota Innova Crysta',
        fareEstimate: 520,
      ),
    );
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    tester.view.physicalSize = const Size(390, 700);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appMapAvailabilityProvider.overrideWithValue(_mockMapAvailability),
          activeRideControllerProvider.overrideWith((ref) => controller),
        ],
        child: MaterialApp(home: TrackingPage(onBack: _noop, onLogout: _noop)),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    expect(find.text('Driver arriving'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('booking screen renders fleet pricing without overflow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appMapAvailabilityProvider.overrideWithValue(_mockMapAvailability),
        ],
        child: const MaterialApp(
          home: BookingPage(onBack: _noop, onContinue: _noop),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(seconds: 1));
    await tester.scrollUntilVisible(
      find.text('Kochi taxi fleet'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 300));
    expect(find.text('Kochi taxi fleet'), findsOneWidget);
    expect(find.text('₹280'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('More cars nearby'),
      220,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 300));

    expect(find.text('More cars nearby'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('taxi gallery cards render without overflow in both modes', (
    WidgetTester tester,
  ) async {
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: [
                PremiumFleetGallery(compact: true),
                SizedBox(height: 24),
                PremiumFleetGallery(),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    expect(find.text('Kochi Taxi Fleet'), findsWidgets);
    expect(find.text('₹280'), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
