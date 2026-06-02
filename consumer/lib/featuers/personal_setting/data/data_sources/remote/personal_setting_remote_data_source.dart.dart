import 'package:dio/dio.dart';
import 'package:tmo/featuers/personal_setting/domian/use_case/personal_setting_update_usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';

abstract class PersonalSettingRemoteDetailSource {
  Future<SignupResponse> updatePersonalSettingData(
      PersonalSettingParams params);
}

class PersonalSettingRemoteDetailSourceImpl
    implements PersonalSettingRemoteDetailSource {
  final Dio dio;
  PersonalSettingRemoteDetailSourceImpl({required this.dio});

  @override
  Future<SignupResponse> updatePersonalSettingData(
      PersonalSettingParams param) async {
    try {
      dio.options.headers[NeedAuth] = true;

      final response =
          await dio.put('/common/profile-setting', data: param.toJson());
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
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
}
