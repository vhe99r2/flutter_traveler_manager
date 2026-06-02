import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_google_street_view_platform_interface.dart';

/// An implementation of [FlutterGoogleStreetViewPlatform] that uses method channels.
class MethodChannelFlutterGoogleStreetView extends FlutterGoogleStreetViewPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_google_street_view');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
