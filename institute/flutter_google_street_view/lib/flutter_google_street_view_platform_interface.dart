import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_google_street_view_method_channel.dart';

abstract class FlutterGoogleStreetViewPlatform extends PlatformInterface {
  /// Constructs a FlutterGoogleStreetViewPlatform.
  FlutterGoogleStreetViewPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterGoogleStreetViewPlatform _instance = MethodChannelFlutterGoogleStreetView();

  /// The default instance of [FlutterGoogleStreetViewPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterGoogleStreetView].
  static FlutterGoogleStreetViewPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterGoogleStreetViewPlatform] when
  /// they register themselves.
  static set instance(FlutterGoogleStreetViewPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
