import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:tmo_institution/features/profile/data/models/member/TeamMemberResponse.dart';
import 'package:tmo_institution/features/profile/domian/use_case/change_password_usecase.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/end_points.dart';
import '../../../../signup/data/models/user/signup_response.dart';
import '../../../../signup/data/models/yourRole/your_role_response.dart';
import '../../../domian/use_case/get_team_member_usecase.dart';
import '../../../domian/use_case/institute_profile_update_usecase.dart';
import '../../../domian/use_case/personal_setting_update_usecase.dart';
import '../../models/ProfileDataResponse.dart';

abstract class ProfileRemoteDetailSource {
  Future<bool> ChangePassword(ChangePasswordParams params, String email);
  Future<SignupResponse> updateProfileData(ProfileUpdateParams params);
  Future<ProfileDataResponse> getProfileData();
  Future<TeamMemberResponse> getTeamMemberList(TeamMemberListParams params);
  Future<YourRoleResponse> getYourRole();
  Future<SignupResponse> updateProfileSettingData(
      PersonalSettingParams params);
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
      final response = await dio.post('/organization/change-password', data: {
        "email": email,
        "newPassword": params.newPassword,
        "oldPassword": params.oldPassword
      });
      if (response.statusCode == 200) {
        return true;
      } else {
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
  Future<SignupResponse> updateProfileData(ProfileUpdateParams param) async {
    try {
      dio.options.headers[NeedAuth] = true;
      FormData passData = await param.toFormData();
      print("First name  ${param.website}" " ${param.companyName}");
      final response = await dio.post('/organization/profile', data: passData);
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
  Future<ProfileDataResponse> getProfileData() async {
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.get('/organization/profile');
      final responseData = await compute(_parseProfileData, response.data);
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

  static ProfileDataResponse _parseProfileData(dynamic data) {
    return ProfileDataResponse.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<TeamMemberResponse> getTeamMemberList(
      TeamMemberListParams params) async {
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.get('/organization/staff',
          queryParameters: params.toJson());
      final responseData = TeamMemberResponse.fromJson(response.data);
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
  Future<YourRoleResponse> getYourRole() async {
    try {
      dio.options.headers[NeedAuth] = false;
      final response = await dio.get('/organization/admin-role');
      final authData = YourRoleResponse.fromJson(response.data);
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

  @override
  Future<SignupResponse> updateProfileSettingData(PersonalSettingParams params) async {
    try {
      dio.options.headers[NeedAuth] = true;

      final response =
          await dio.put('/common/profile-setting', data: params.toJson());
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
}
