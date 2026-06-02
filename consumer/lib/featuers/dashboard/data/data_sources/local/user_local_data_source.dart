import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo/core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../signin/data/models/user/user_model.dart';


abstract class DashboardLocalDataSource {

  Future<String> getToken();
  Future<void> saveToken(String token);
  Future<void> clearCache();
  Future<bool> isTokenAvailable();

}

const cachedToken = 'TOKEN';

class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;
  DashboardLocalDataSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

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
    await secureStorage.write(key: AuthToken, value: token);
  }

  @override
  Future<bool> isTokenAvailable() async {
    String? token = await secureStorage.read(key: AuthToken);
    return Future.value((token != null));
  }

  @override
  Future<void> clearCache() async {
    // Preserve device_id by deleting only auth-related keys
    await secureStorage.delete(key: AuthToken);
    await secureStorage.delete(key: Refresh_Token);
    await secureStorage.delete(key: NeedAuth);
    
    // Clear user info from SharedPreferences
    await sharedPreferences.remove(cachedUser);
    // Clear user email used in scanner pre-population
    await sharedPreferences.remove('user_email');
    
    // Clear in-memory user info
    userInfo = null;
  }
}
