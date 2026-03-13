class TripRecord {
  const TripRecord({
    required this.id,
    required this.date,
    required this.pickup,
    required this.dropoff,
    required this.amount,
    required this.rating,
    required this.carbonSavedKg,
    required this.tag,
  });

  final String id;
  final DateTime date;
  final String pickup;
  final String dropoff;
  final double amount;
  final double rating;
  final double carbonSavedKg;
  final String tag;
}
