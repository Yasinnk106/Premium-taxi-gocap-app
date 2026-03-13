class DriverProfile {
  const DriverProfile({
    required this.name,
    required this.rating,
    required this.vehicleModel,
    required this.plateNumber,
    required this.avatarAsset,
    required this.completedTripsLabel,
    required this.phoneNumber,
  });

  final String name;
  final double rating;
  final String vehicleModel;
  final String plateNumber;
  final String avatarAsset;
  final String completedTripsLabel;
  final String phoneNumber;
}
