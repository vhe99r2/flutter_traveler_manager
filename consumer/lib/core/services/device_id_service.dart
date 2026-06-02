import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceIdService {
  static const _storage = FlutterSecureStorage(
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock,
    ),
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
  );
  static const _key = 'device_id';
  static const _uuid = Uuid();
  static String? _cachedDeviceId;

  static Future<String> getDeviceId() async {
    if (_cachedDeviceId != null) return _cachedDeviceId!;

    try {
      String? deviceId = await _storage.read(key: _key);

      if (deviceId == null) {
        deviceId = _uuid.v4();
        try {
          await _storage.write(key: _key, value: deviceId);
        } catch (e) {
          if (e.toString().contains('-25299')) {
            // If it already exists, try to read it again
            deviceId = await _storage.read(key: _key) ?? deviceId;
          } else {
            rethrow;
          }
        }
      }
      _cachedDeviceId = deviceId;
      return deviceId;
    } catch (e) {
      debugPrint("Error in getDeviceId: $e");
      // Fallback to a session-based ID if storage fails completely
      _cachedDeviceId ??= _uuid.v4();
      return _cachedDeviceId!;
    }
  }
}
