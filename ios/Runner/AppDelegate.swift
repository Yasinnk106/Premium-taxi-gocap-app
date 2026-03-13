import Flutter
import GoogleMaps
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let mapsConfigChannelName = "gocap/maps_config"
  private var isGoogleMapsConfigured = false
  private var mapsConfigChannel: FlutterMethodChannel?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if
      let mapsApiKey = Bundle.main.object(forInfoDictionaryKey: "GMSApiKey") as? String,
      isValidGoogleMapsKey(mapsApiKey)
    {
      GMSServices.provideAPIKey(mapsApiKey)
      isGoogleMapsConfigured = true
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    guard
      let registrar = engineBridge.pluginRegistry.registrar(
        forPlugin: "MapsConfigChannel"
      )
    else {
      return
    }

    let channel = FlutterMethodChannel(
      name: mapsConfigChannelName,
      binaryMessenger: registrar.messenger()
    )
    channel.setMethodCallHandler { [weak self] (
      call: FlutterMethodCall,
      result: @escaping FlutterResult
    ) in
      switch call.method {
      case "isGoogleMapsConfigured":
        result(self?.isGoogleMapsConfigured ?? false)
      default:
        result(FlutterMethodNotImplemented)
      }
    }
    mapsConfigChannel = channel
  }

  private func isValidGoogleMapsKey(_ value: String) -> Bool {
    let trimmed = value.trimmingCharacters(in: .whitespacesAndNewlines)
    return !trimmed.isEmpty && !trimmed.hasPrefix("$(") && !trimmed.hasPrefix("YOUR_")
  }
}
