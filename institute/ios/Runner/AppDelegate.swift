import Flutter
import UIKit
import GoogleMaps

@main
@objc class AppDelegate: FlutterAppDelegate {
  lazy var flutterEngine = FlutterEngine(name: "my_engine")
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    flutterEngine.run()
    GeneratedPluginRegistrant.register(with: self)
  GMSServices.provideAPIKey("AIzaSyB4UlSphvmd7xowxRTrVIwrBZJj5F2gsXs")
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
