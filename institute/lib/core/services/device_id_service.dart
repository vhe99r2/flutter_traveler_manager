import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceIdService {
  static const _storage = FlutterSecureStorage();
  static const _key = 'device_id';
  static const _uuid = Uuid();

  static Future<String> getDeviceId() async {
    String? deviceId = await _storage.read(key: _key);

    print("Device id----->$deviceId");

    if (deviceId == null) {
      deviceId = _uuid.v4();
      await _storage.write(key: _key, value: deviceId);
    }

    return deviceId;
  }
}
