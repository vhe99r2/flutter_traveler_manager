import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/constant/sp_data_keys.dart';

import '../../../../../core/error/exceptions.dart';
import '../../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';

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
    final jsonString = sharedPreferences.getString(cachedUser);
    if (jsonString != null) {
      return Future.value(organizationDetailsFromJson(jsonString).email);
    } else {
      throw CacheException();
    }
  }
}
