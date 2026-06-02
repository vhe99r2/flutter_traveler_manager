import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/features/signin/data/models/user/user_model.dart';
import '../../../../../core/error/exceptions.dart';

abstract class SignInLocalDataSource {
  Future<String> getToken();

  Future<UserModel> getUser();

  Future<void> saveToken(String token);

  Future<void> saveUser(UserModel user);

  Future<void> clearCache();

  Future<bool> isTokenAvailable();
}



class UserLocalDataSourceImpl implements SignInLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  UserLocalDataSourceImpl({required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getToken() async {
    String? token = await secureStorage.read(key: AuthToken);
    if (token != null) {
      return Future.value(token);
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveToken(String token) async {
    IOSOptions iosOptions = const IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    );

    await secureStorage.write(
        key: AuthToken, value: token, iOptions: iosOptions);
  }

  @override
  Future<UserModel> getUser() async {
    if (sharedPreferences.getBool(fistRun) ?? true) {
      await secureStorage.deleteAll();
      await sharedPreferences.clear();
      sharedPreferences.setBool(fistRun, false);
    }
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(userModelFromJson(jsonString));
    } else {
      throw CacheException();
    }
  }

  @override
  Future<void> saveUser(UserModel user) {
    return  sharedPreferences.setString(
      cachedUser,
      userModelToJson(user),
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
    sharedPreferences.setBool(fistRun, false);

  }
}
