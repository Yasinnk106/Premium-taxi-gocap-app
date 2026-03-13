import 'package:taxi_service/shared/models/trip_record.dart';

final tripHistory = <TripRecord>[
  TripRecord(
    id: 'TX-8821',
    date: DateTime(2026, 3, 8, 18, 30),
    pickup: 'Chelsea Market',
    dropoff: 'Central Park South',
    amount: 24,
    rating: 4.9,
    carbonSavedKg: 1.1,
    tag: 'Business',
  ),
  TripRecord(
    id: 'TX-8815',
    date: DateTime(2026, 3, 6, 10, 15),
    pickup: 'Wall Street',
    dropoff: 'JFK Terminal 4',
    amount: 58,
    rating: 5.0,
    carbonSavedKg: 2.4,
    tag: 'Airport',
  ),
  TripRecord(
    id: 'TX-8803',
    date: DateTime(2026, 3, 4, 20, 45),
    pickup: 'Flatiron District',
    dropoff: 'Williamsburg',
    amount: 31,
    rating: 4.8,
    carbonSavedKg: 1.6,
    tag: 'Night Ride',
  ),
];
