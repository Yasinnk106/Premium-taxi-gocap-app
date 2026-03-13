import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppMapMode { google, mock }

enum AppMapAvailabilityReason {
  google,
  forcedMock,
  missingKey,
  nativeUnavailable,
  manifestOverride,
}

class NativeGoogleMapsConfiguration {
  const NativeGoogleMapsConfiguration({
    required this.isConfigured,
    required this.isPlaceholder,
    this.source,
  });

  const NativeGoogleMapsConfiguration.unavailable()
    : isConfigured = false,
      isPlaceholder = false,
      source = null;

  final bool isConfigured;
  final bool isPlaceholder;
  final String? source;

  factory NativeGoogleMapsConfiguration.fromMap(Map<dynamic, dynamic>? map) {
    if (map == null) {
      return const NativeGoogleMapsConfiguration.unavailable();
    }

    return NativeGoogleMapsConfiguration(
      isConfigured: map['configured'] as bool? ?? false,
      isPlaceholder: map['isPlaceholder'] as bool? ?? false,
      source: map['source'] as String?,
    );
  }
}

class AppMapAvailability {
  const AppMapAvailability({
    required this.mode,
    required this.reason,
    required this.bannerTitle,
    required this.bannerMessage,
  });

  final AppMapMode mode;
  final AppMapAvailabilityReason reason;
  final String bannerTitle;
  final String bannerMessage;
}

const String _mapsConfigChannelName = 'gocap/maps_config';
const bool kUseMockMaps = bool.fromEnvironment(
  'USE_MOCK_MAPS',
  defaultValue: false,
);

final nativeGoogleMapsConfigurationProvider =
    FutureProvider<NativeGoogleMapsConfiguration>((ref) async {
      if (kUseMockMaps) {
        return const NativeGoogleMapsConfiguration(
          isConfigured: false,
          isPlaceholder: false,
          source: 'forced-mock',
        );
      }

      const channel = MethodChannel(_mapsConfigChannelName);

      try {
        final configMap = await channel.invokeMapMethod<String, dynamic>(
          'getGoogleMapsConfiguration',
        );
        if (configMap != null) {
          return NativeGoogleMapsConfiguration.fromMap(configMap);
        }

        final isConfigured = await channel.invokeMethod<bool>(
          'isGoogleMapsConfigured',
        );
        return NativeGoogleMapsConfiguration(
          isConfigured: isConfigured ?? false,
          isPlaceholder: !(isConfigured ?? false),
        );
      } on PlatformException {
        return const NativeGoogleMapsConfiguration.unavailable();
      } on MissingPluginException {
        return const NativeGoogleMapsConfiguration.unavailable();
      }
    });

final appMapAvailabilityProvider = Provider<AppMapAvailability>((ref) {
  if (kUseMockMaps) {
    return const AppMapAvailability(
      mode: AppMapMode.mock,
      reason: AppMapAvailabilityReason.forcedMock,
      bannerTitle: '',
      bannerMessage: '',
    );
  }

  final nativeConfig = ref
      .watch(nativeGoogleMapsConfigurationProvider)
      .maybeWhen(
        data: (value) => value,
        orElse: () => const NativeGoogleMapsConfiguration.unavailable(),
      );

  if (nativeConfig.source == 'manifest') {
    return const AppMapAvailability(
      mode: AppMapMode.mock,
      reason: AppMapAvailabilityReason.manifestOverride,
      bannerTitle: '',
      bannerMessage: '',
    );
  }

  if (nativeConfig.isConfigured) {
    return const AppMapAvailability(
      mode: AppMapMode.google,
      reason: AppMapAvailabilityReason.google,
      bannerTitle: '',
      bannerMessage: '',
    );
  }

  if (nativeConfig.isPlaceholder || nativeConfig.source == 'resource') {
    return const AppMapAvailability(
      mode: AppMapMode.mock,
      reason: AppMapAvailabilityReason.missingKey,
      bannerTitle: '',
      bannerMessage: '',
    );
  }

  return const AppMapAvailability(
    mode: AppMapMode.mock,
    reason: AppMapAvailabilityReason.nativeUnavailable,
    bannerTitle: '',
    bannerMessage: '',
  );
});

final appMapModeProvider = Provider<AppMapMode>((ref) {
  return ref.watch(appMapAvailabilityProvider).mode;
});

const String kLuxuryMapStyle = '''
[
  {
    "elementType": "geometry",
    "stylers": [{"color": "#10161d"}]
  },
  {
    "elementType": "labels.icon",
    "stylers": [{"visibility": "off"}]
  },
  {
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#7d8792"}]
  },
  {
    "elementType": "labels.text.stroke",
    "stylers": [{"color": "#0d1218"}]
  },
  {
    "featureType": "administrative",
    "stylers": [{"visibility": "off"}]
  },
  {
    "featureType": "landscape",
    "elementType": "geometry",
    "stylers": [{"color": "#121a22"}]
  },
  {
    "featureType": "landscape.man_made",
    "elementType": "geometry",
    "stylers": [{"color": "#16202b"}]
  },
  {
    "featureType": "poi",
    "stylers": [{"visibility": "off"}]
  },
  {
    "featureType": "road",
    "elementType": "geometry",
    "stylers": [{"color": "#20303a"}]
  },
  {
    "featureType": "road",
    "elementType": "geometry.stroke",
    "stylers": [{"color": "#131b22"}]
  },
  {
    "featureType": "road",
    "elementType": "labels.text.fill",
    "stylers": [{"color": "#74808b"}]
  },
  {
    "featureType": "road.arterial",
    "elementType": "geometry",
    "stylers": [{"color": "#28414f"}]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry",
    "stylers": [{"color": "#44343d"}]
  },
  {
    "featureType": "road.highway",
    "elementType": "geometry.stroke",
    "stylers": [{"color": "#261c21"}]
  },
  {
    "featureType": "road.local",
    "elementType": "geometry",
    "stylers": [{"color": "#18242d"}]
  },
  {
    "featureType": "transit",
    "stylers": [{"visibility": "off"}]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [{"color": "#10354f"}]
  }
]
''';
