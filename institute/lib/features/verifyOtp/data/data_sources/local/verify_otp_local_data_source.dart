import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/features/verifyOtp/data/models/newResponse/OrganizationDetails.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/services/device_id_service.dart';
import '../../models/verify_otp_data.dart';

abstract class VerifyOtpLocalDataSource {
  Future<String> getToken();

  Future<OrganizationDetails> getUser();

  Future<void> saveToken(String token);
  Future<void> saveRefreshToken(String token);

  Future<void> saveUser(OrganizationDetails user);

  Future<void> clearCache();

  Future<bool> isTokenAvailable();
}

class VerifyOtpLocalDataSourceImpl implements VerifyOtpLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  VerifyOtpLocalDataSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getToken() async {
    String? token = await secureStorage.read(key: cachedUser);
    if (token != null) {
      return Future.value(token);
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async {
    print("Token---> $token");
    String? deviceId=await DeviceIdService.getDeviceId();
    IOSOptions iosOptions = const IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    );
    if (sharedPreferences.getBool(fistRun) ?? true) {
      await secureStorage.deleteAll();
      await sharedPreferences.setBool(fistRun, false);
    }
    await secureStorage.write(
        key: "device_id", value: deviceId, iOptions: iosOptions);
    await secureStorage.write(
        key: AuthToken, value: token, iOptions: iosOptions);
  }

  @override
  Future<OrganizationDetails> getUser() async {
    if (sharedPreferences.getBool(fistRun) ?? true) {
      await secureStorage.deleteAll();
      sharedPreferences.setBool(fistRun, false);
    }
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(OrganizationDetails.fromJson(jsonDecode(jsonString)));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(OrganizationDetails user) async {
    await sharedPreferences.setString(
      cachedUser,
      jsonEncode(user.toJson()),
    );
  }

  @override
  Future<bool> isTokenAvailable() async {
    String? token = await secureStorage.read(key: AuthToken);
    return Future.value((token != null));
  }

  @override
  Future<void> clearCache() async {
    await secureStorage.deleteAll();
    await sharedPreferences.clear();
    await sharedPreferences.setBool(fistRun, false);
  }

  @override
  Future<void> saveRefreshToken(String token) async {
    print("Token---> $token");
    IOSOptions iosOptions = const IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    );

    await secureStorage.write(
        key: RefreshToken, value: token, iOptions: iosOptions);
  }
}
