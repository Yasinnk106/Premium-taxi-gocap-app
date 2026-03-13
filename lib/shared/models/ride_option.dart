import 'package:flutter/material.dart';

enum RideTier { business, comfort, premium }

class RideOption {
  const RideOption({
    required this.id,
    required this.tier,
    required this.name,
    required this.vehicleModel,
    required this.subtitle,
    required this.priceEstimate,
    required this.arrivalMinutes,
    required this.driverRating,
    required this.seatCount,
    required this.luggageCount,
    required this.imageAsset,
    required this.accentColor,
  });

  final String id;
  final RideTier tier;
  final String name;
  final String vehicleModel;
  final String subtitle;
  final double priceEstimate;
  final int arrivalMinutes;
  final double driverRating;
  final int seatCount;
  final int luggageCount;
  final String imageAsset;
  final Color accentColor;
}
