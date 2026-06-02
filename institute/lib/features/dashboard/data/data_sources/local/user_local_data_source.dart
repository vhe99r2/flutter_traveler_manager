import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/services/user_session_service.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

abstract class DashboardLocalDataSource {
  Future<String> getToken();

  Future<void> saveToken(String token);
  Future<OrganizationDetails> getUser();

  Future<void> clearCache();

  Future<bool> isTokenAvailable();
}

const cachedToken = 'TOKEN';
const cachedUser = 'USER';

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  DashboardLocalDataSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getToken() async {
    await clearKeychainValues();
    String? token = await secureStorage.read(key: cachedToken);
    final jsonString = sharedPreferences.getString(cachedUser);
    if(jsonString!=null){
      OrganizationDetails data= OrganizationDetails.fromJson(jsonDecode(jsonString));
      print("Data --->${data.organizationType?.isRegional}");
      GetIt.instance.get<UserSessionService>().isRegional=data.organizationType?.isRegional??false;

    }
    if (token != null) {
      return Future.value(token);
    } else {

      throw CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async {
    IOSOptions iosOptions =  IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
      synchronizable: false,
    );
    await secureStorage.write(
        key: cachedToken, value: token, iOptions: iosOptions);
  }

  @override
  Future<bool> isTokenAvailable() async {
    String? token = await secureStorage.read(key: cachedToken);
    return Future.value((token != null));
  }

  @override
  Future<void> clearCache() async {
    await secureStorage.deleteAll();
    await sharedPreferences.clear();
  }

  Future<void> clearKeychainValues() async {
    final isFirstLaunch = sharedPreferences.getBool(fistRun) ?? true;
    if (isFirstLaunch) {
      await secureStorage.deleteAll();
      await sharedPreferences.clear();
      await sharedPreferences.setBool(fistRun, false);
    }
  }

  @override
  Future<OrganizationDetails> getUser() {
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(OrganizationDetails.fromJson(jsonDecode(jsonString)));
    } else {
      throw CacheException();
    }
  }
}
