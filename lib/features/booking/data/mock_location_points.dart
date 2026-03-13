import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:taxi_service/shared/models/location_point.dart';

const fallbackCurrentLocation = LocationPoint(
  label: 'Panampilly Nagar, Kochi',
  placeId: 'current-panampilly-nagar-kochi',
  coordinates: LatLng(9.9668, 76.2973),
);

const homeLocationPoint = LocationPoint(
  label: 'Home - Kakkanad, Kochi',
  placeId: 'home-kakkanad-kochi',
  coordinates: LatLng(10.0159, 76.3419),
);

const workLocationPoint = LocationPoint(
  label: 'Work - Infopark Phase 1',
  placeId: 'work-infopark-phase-1',
  coordinates: LatLng(10.0106, 76.3605),
);

const defaultDestinationPoint = LocationPoint(
  label: 'Marine Drive, Kochi',
  placeId: 'marine-drive-kochi',
  coordinates: LatLng(9.9816, 76.2742),
);

const mockDestinationCatalog = <LocationPoint>[
  defaultDestinationPoint,
  homeLocationPoint,
  workLocationPoint,
  LocationPoint(
    label: 'Cochin International Airport',
    placeId: 'cochin-international-airport',
    coordinates: LatLng(10.1520, 76.4019),
  ),
  LocationPoint(
    label: 'Lulu Mall, Edappally',
    placeId: 'lulu-mall-edappally',
    coordinates: LatLng(10.0270, 76.3084),
  ),
  LocationPoint(
    label: 'Fort Kochi Beach',
    placeId: 'fort-kochi-beach',
    coordinates: LatLng(9.9662, 76.2383),
  ),
  LocationPoint(
    label: 'Ernakulam Junction',
    placeId: 'ernakulam-junction',
    coordinates: LatLng(9.9685, 76.2920),
  ),
  LocationPoint(
    label: 'Mattancherry Palace',
    placeId: 'mattancherry-palace',
    coordinates: LatLng(9.9574, 76.2598),
  ),
];
