import 'package:dio/dio.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import 'package:flutter/foundation.dart';

abstract class MeProfileRemoteDetailSource {
  Future<ProfileResponse> getProfileData();
}

class MeProfileRemoteDetailSourceImpl implements MeProfileRemoteDetailSource {
  final Dio client;
  MeProfileRemoteDetailSourceImpl({required this.client});

  @override
  Future<ProfileResponse> getProfileData() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/user/profile');
      final authData = await compute(_parseProfileData, response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }


    static ProfileResponse _parseProfileData(dynamic data) {
    return ProfileResponse.fromJson(data as Map<String, dynamic>);
  }
}
