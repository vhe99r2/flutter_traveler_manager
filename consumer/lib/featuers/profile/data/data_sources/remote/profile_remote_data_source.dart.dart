
import 'package:dio/dio.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/profile/data/models/Profile_summary_response.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../domian/use_case/change_password_usecase.dart';
import '../../../domian/use_case/consumer_profile_update_usecase.dart';

abstract class ProfileRemoteDetailSource {
  Future<bool> ChangePassword(ChangePasswordParams params,String email);
  Future<SignupResponse> updateProfileData(ProfileUpdateParams params);
  Future<ProfileSummaryResponse> getProfileSummary();
  Future<ProfileSummaryResponse> updateProfileSummary(String prams);
  Future<ProfileSummaryResponse> deleteProfileSummary();
  Future<bool> signout();
  Future<bool> deleteAccount();
}

class ProfileRemoteDetailSourceImpl implements ProfileRemoteDetailSource {
  final Dio dio;
  ProfileRemoteDetailSourceImpl({required this.dio});

  @override
  Future<bool> ChangePassword(ChangePasswordParams params, String email) async {
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.post('/user/change-password',
          data: {
            "email": email,
            "newPassword": params.newPassword,
            "oldPassword": params.oldPassword
          });
      if(response.statusCode==200){
        return true;
      }else{
        return false;
      }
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

  @override
  Future<SignupResponse> updateProfileData(ProfileUpdateParams param) async{
    try {
      dio.options.headers[NeedAuth] = true;
      FormData passData = await param.toFormData();
      final response = await dio.post('/user/profile', data: passData);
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

  @override
  Future<bool> signout() async{
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.put(EndPoints.logout);
      if(response.statusCode==200){
        return true;
      }else{
        return false;
      }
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

  @override
  Future<bool> deleteAccount() async{
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.delete(EndPoints.deleteProfile);
      if(response.statusCode==200){
        return true;
      }else{
        return false;
      }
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

  @override
  Future<ProfileSummaryResponse> deleteProfileSummary() async{
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.delete(EndPoints.deleteProfileSummary);
      final responseData = ProfileSummaryResponse.fromJson(response.data);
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

  @override
  Future<ProfileSummaryResponse> getProfileSummary() async{
    try {
      dio.options.headers[NeedAuth] = true;

      final response = await dio.get(EndPoints.profileSummary);
      final responseData = ProfileSummaryResponse.fromJson(response.data);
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

  @override
  Future<ProfileSummaryResponse> updateProfileSummary(String prams) async{
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.put(EndPoints.updateProfileSummary, data: {"profile_summary":prams});
      final responseData = ProfileSummaryResponse.fromJson(response.data);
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