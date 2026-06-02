import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../verifyOtp/data/models/ConsumerVerifyData.dart';

abstract class ProfileLocalDetailSource {
  Future<String> getEmail();
}
const cachedUser = 'USER';
class ProfileLocalDetailSourceImpl implements ProfileLocalDetailSource {
  final FlutterSecureStorage secureStorage;
  final SharedPreferences sharedPreferences;

  ProfileLocalDetailSourceImpl(
      {required this.sharedPreferences, required this.secureStorage});

  @override
  Future<String> getEmail() async {
   // String? email = await sharedPreferences.getString(Email);
    final jsonString = await sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(dataFromJson(jsonString).email);
    } else {
      throw CacheException();
    }

  }
}