# GOCAP

Premium taxi booking app built with Flutter.

## Google Maps Setup

The app now uses real Google Maps automatically when a valid native key is configured.
If no valid key is found, it falls back to the mock map instead of crashing.

### iOS

1. Copy `ios/Flutter/MapsConfig.xcconfig.example` to `ios/Flutter/MapsConfig.xcconfig`
2. Add your key:

```xcconfig
GOOGLE_MAPS_API_KEY=your_ios_google_maps_key
```

### Android

Add this line to `android/local.properties`:

```properties
google.maps.api.key=your_android_google_maps_key
```

You can also use the environment variable `GOOGLE_MAPS_API_KEY_ANDROID`.

### Run

After adding keys, do a full rebuild:

```bash
flutter clean
flutter pub get
flutter run
```
