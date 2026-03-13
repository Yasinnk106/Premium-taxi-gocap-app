import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taxi_service/core/services/location_service.dart';
import 'package:taxi_service/features/booking/data/mock_location_points.dart';
import 'package:taxi_service/features/booking/data/mock_ride_options.dart';
import 'package:taxi_service/shared/models/location_point.dart';
import 'package:taxi_service/shared/models/ride_option.dart';

final rideOptionsProvider = Provider<List<RideOption>>(
  (ref) => mockRideOptions,
);

final bookingControllerProvider =
    StateNotifierProvider<BookingController, BookingState>((ref) {
      final controller = BookingController(
        rideOptions: ref.watch(rideOptionsProvider),
        locationService: ref.watch(locationServiceProvider),
      );
      controller.bootstrapCurrentLocation();
      return controller;
    });

class BookingState {
  const BookingState({
    required this.currentLocation,
    required this.destinationInput,
    required this.selectedDestination,
    required this.destinationSuggestions,
    required this.selectedRideId,
    required this.homeLocation,
    required this.workLocation,
    required this.isLocating,
    required this.hasRequestedLocation,
  });

  factory BookingState.initial({
    required String defaultRideId,
    required LocationPoint homeLocation,
    required LocationPoint workLocation,
    required LocationPoint defaultDestination,
  }) {
    return BookingState(
      currentLocation: fallbackCurrentLocation,
      destinationInput: '',
      selectedDestination: defaultDestination,
      destinationSuggestions: const [],
      selectedRideId: defaultRideId,
      homeLocation: homeLocation,
      workLocation: workLocation,
      isLocating: false,
      hasRequestedLocation: false,
    );
  }

  final LocationPoint currentLocation;
  final String destinationInput;
  final LocationPoint selectedDestination;
  final List<LocationPoint> destinationSuggestions;
  final String selectedRideId;
  final LocationPoint homeLocation;
  final LocationPoint workLocation;
  final bool isLocating;
  final bool hasRequestedLocation;

  String get currentLocationLabel => currentLocation.label;

  String get destinationLabel => selectedDestination.label;

  BookingState copyWith({
    LocationPoint? currentLocation,
    String? destinationInput,
    LocationPoint? selectedDestination,
    List<LocationPoint>? destinationSuggestions,
    String? selectedRideId,
    LocationPoint? homeLocation,
    LocationPoint? workLocation,
    bool? isLocating,
    bool? hasRequestedLocation,
  }) {
    return BookingState(
      currentLocation: currentLocation ?? this.currentLocation,
      destinationInput: destinationInput ?? this.destinationInput,
      selectedDestination: selectedDestination ?? this.selectedDestination,
      destinationSuggestions:
          destinationSuggestions ?? this.destinationSuggestions,
      selectedRideId: selectedRideId ?? this.selectedRideId,
      homeLocation: homeLocation ?? this.homeLocation,
      workLocation: workLocation ?? this.workLocation,
      isLocating: isLocating ?? this.isLocating,
      hasRequestedLocation: hasRequestedLocation ?? this.hasRequestedLocation,
    );
  }
}

class BookingController extends StateNotifier<BookingState> {
  BookingController({
    required this.rideOptions,
    required this.locationService,
  }) : super(
         BookingState.initial(
           defaultRideId: rideOptions.first.id,
           homeLocation: locationService.homeLocation,
           workLocation: locationService.workLocation,
           defaultDestination: locationService.defaultDestination,
         ),
       );

  final List<RideOption> rideOptions;
  final LocationService locationService;

  RideOption get selectedRide =>
      rideOptions.firstWhere((option) => option.id == state.selectedRideId);

  Future<void> bootstrapCurrentLocation() async {
    if (state.hasRequestedLocation) {
      return;
    }

    state = state.copyWith(
      isLocating: true,
      hasRequestedLocation: true,
    );

    final currentLocation = await locationService.fetchCurrentLocation();

    state = state.copyWith(
      currentLocation: currentLocation,
      isLocating: false,
    );
  }

  Future<void> setDestinationInput(String value) async {
    state = state.copyWith(destinationInput: value);

    final suggestions = await locationService.searchDestinations(value);
    final nextSelection = _resolveDestinationSelection(
      value: value,
      suggestions: suggestions,
      previousSelection: state.selectedDestination,
    );

    state = state.copyWith(
      destinationInput: value,
      destinationSuggestions: suggestions,
      selectedDestination: nextSelection,
    );
  }

  void selectDestination(LocationPoint location) {
    state = state.copyWith(
      destinationInput: location.label,
      selectedDestination: location,
      destinationSuggestions: const [],
    );
  }

  void useHome() {
    selectDestination(state.homeLocation);
  }

  void useWork() {
    selectDestination(state.workLocation);
  }

  void selectRide(String rideId) {
    state = state.copyWith(selectedRideId: rideId);
  }

  LocationPoint _resolveDestinationSelection({
    required String value,
    required List<LocationPoint> suggestions,
    required LocationPoint previousSelection,
  }) {
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty || suggestions.isEmpty) {
      return previousSelection;
    }

    for (final suggestion in suggestions) {
      if (suggestion.label.toLowerCase() == normalized ||
          suggestion.placeId.toLowerCase() == normalized) {
        return suggestion;
      }
    }

    if (suggestions.length == 1) {
      return suggestions.first;
    }

    return previousSelection;
  }
}
