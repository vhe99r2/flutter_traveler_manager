import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

abstract class MeProfileLocalDataSource {
  Future<String> getToken();

  Future<OrganizationDetails> getUser();

  Future<void> saveToken(String token);

  Future<void> saveUser(OrganizationDetails user);

  Future<void> clearCache();

  Future<bool> isTokenAvailable();
}

const cachedToken = 'TOKEN';
const cachedUser = 'USER';

class MeProfileLocalDataSourceImpl implements MeProfileLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  MeProfileLocalDataSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getToken() async {
    String? token = await secureStorage.read(key: cachedToken);
    if (token != null) {
      return Future.value(token);
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async {
    print("Token---> $token");
    IOSOptions iosOptions = const IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    );

    await secureStorage.write(
        key: cachedToken, value: token, iOptions: iosOptions);
  }

  @override
  Future<OrganizationDetails> getUser() async {
    if (sharedPreferences.getBool(fistRun) ?? true) {
      await secureStorage.deleteAll();
      sharedPreferences.setBool(fistRun, false);
    }
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(organizationDetailsFromJson(jsonString));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(OrganizationDetails user) {
    return sharedPreferences.setString(
      cachedUser,
      organizationDetailsToJson(user),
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
    await sharedPreferences.clear();
    await sharedPreferences.setBool(fistRun, false);
  }
}
