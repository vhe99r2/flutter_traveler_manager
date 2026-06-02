import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/services/device_id_service.dart';
import '../../models/ConsumerVerifyData.dart';
import '../../models/verify_otp_data.dart';




abstract class VerifyOtpLocalDataSource {
  Future<String> getToken();

  Future<ConsumerVerifyData> getUser();

  Future<void> saveToken(String token);
  Future<void> saveRefreshToken(String token);

  Future<void> saveUser(ConsumerVerifyData user);

  Future<void> clearCache();
  Future<void> clearUserCache();

  Future<bool> isTokenAvailable();
}

const cachedToken = 'TOKEN';
const cachedUser = 'USER';

class VerifyOtpLocalDataSourceImpl implements VerifyOtpLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  VerifyOtpLocalDataSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getToken() async {
    await clearKeychainValues();
    String? token = await secureStorage.read(key: AuthToken);
    if (token != null) {
      return Future.value(token);
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async {
    await secureStorage.write(key: AuthToken, value: token);
    String deviceId = await DeviceIdService.getDeviceId();
    await secureStorage.write(key: DEVICE_ID, value: deviceId);
  }

  @override
  Future<ConsumerVerifyData> getUser() async {
    if (sharedPreferences.getBool('first_run') ?? true) {
      await secureStorage.deleteAll();
      sharedPreferences.setBool('first_run', false);
    }
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(ConsumerVerifyData.fromJson(jsonString));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(ConsumerVerifyData user) {

    return sharedPreferences.setString(
      cachedUser,
      dataToJson(user),
    );
  }

  @override
  Future<bool> isTokenAvailable() async {
    String? token = await secureStorage.read(key: cachedToken);
    return Future.value((token != null));
  }

  @override
  Future<void> clearCache() async {
    await secureStorage.deleteAll();
    await sharedPreferences.remove(cachedUser);
  }

  @override
  Future<void> saveRefreshToken(String token) async{
    print("Token---> ${token}");
    IOSOptions iosOptions = const IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    );
    await secureStorage.write(
        key: Refresh_Token, value: token, iOptions: iosOptions);
  }

  Future<void> clearKeychainValues() async {
    final prefs = await SharedPreferences.getInstance();

    if (prefs.getBool('is_first_app_launch1') ?? true) {
      FlutterSecureStorage storage = const FlutterSecureStorage();
      await storage.deleteAll();
      await prefs.remove('cachedUser');
      await prefs.setBool('is_first_app_launch1', false);
    }
  }

  @override
  Future<void> clearUserCache() async{
    await secureStorage.deleteAll();
    await sharedPreferences.remove(cachedUser);
  }
}