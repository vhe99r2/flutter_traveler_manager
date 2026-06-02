import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/organization_settings/data/models/CreateUserEmailBodyResponse.dart';
import 'package:tmo_institution/features/organization_settings/data/models/uploadHomeImageLogo/UploadHomeImageLogoResponse.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/institute_home_banner_logo_upload_usecase.dart';
import 'package:tmo_institution/features/organization_settings/domain/use_cases/update_city_country_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../models/orgDescription/CreateOrganizationDescriptionResponse.dart';

abstract class OrganizationSettingRemoteDataSource {
  Future<CreateUserEmailBodyResponse> createUserEmailBody(String params);
  Future<CreateOrganizationDescriptionResponse> createOrganizationDescription(String params);
  Future<UploadHomeImageLogoResponse> uploadHomeBannerImageLogo(HomeBannerImageLogoParams params);
  Future<CreateUserEmailBodyResponse> getUserEmailBody();
  Future<CreateOrganizationDescriptionResponse> getOrgDescription();
  Future<SignupResponse> deleteUserEmailBody();
  Future<SignupResponse> deleteDescription();
  Future<SignupResponse> deleteHomeBannerLogo(String params);
  Future<SignupResponse> updateCityCountry(UpdateCityCountryParams param);
}

class OrganizationSettingRemoteDataSourceImpl
    implements OrganizationSettingRemoteDataSource {
  final Dio client;
  OrganizationSettingRemoteDataSourceImpl({required this.client});

  @override
  Future<CreateUserEmailBodyResponse> createUserEmailBody(String params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .post(EndPoints.createNewUserEmailBody, data: {"email_body": params});
      final authData = CreateUserEmailBodyResponse.fromJson(response.data);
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
        }else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<UploadHomeImageLogoResponse> uploadHomeBannerImageLogo(HomeBannerImageLogoParams params)  async{
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      final response = await client
          .post(EndPoints.uploadHomeImageLogo,data: passData);
      final authData = UploadHomeImageLogoResponse.fromJson(response.data);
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
        }else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<CreateUserEmailBodyResponse> getUserEmailBody() async {
    try {
      client.options.headers[NeedAuth] = true;
      // Use GET instead of POST for fetching data
      final response = await client.get(EndPoints.createNewUserEmailBody);
      final authData = CreateUserEmailBodyResponse.fromJson(response.data);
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
        }else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<SignupResponse> deleteHomeBannerLogo(String params) async{
    try {
      client.options.headers[NeedAuth] = true;
      // Use GET instead of POST for fetching data
      final response = await client.delete(EndPoints.removeHomeImageLogo,queryParameters: {"key": params});
      final authData = SignupResponse.fromJson(response.data);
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
        } else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        }else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<SignupResponse> deleteUserEmailBody() async{
    try {
      client.options.headers[NeedAuth] = true;
      // Use GET instead of POST for fetching data
      final response = await client.delete(EndPoints.deleteNewUserEmailBody);
      final authData = SignupResponse.fromJson(response.data);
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
        } else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        }else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CreateOrganizationDescriptionResponse> createOrganizationDescription(String params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .put(EndPoints.createOrgDescription, data: {"description": params});
      final authData = CreateOrganizationDescriptionResponse.fromJson(response.data);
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
        } else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        }else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<SignupResponse> deleteDescription() async{
    try {
      client.options.headers[NeedAuth] = true;
      // Use GET instead of POST for fetching data
      final response = await client.delete(EndPoints.createOrgDescription);
      final authData = SignupResponse.fromJson(response.data);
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
        } else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        }else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  @override
  Future<CreateOrganizationDescriptionResponse> getOrgDescription() async {
      try {
        client.options.headers[NeedAuth] = true;
        // Use GET instead of POST for fetching data
        final response = await client.get(EndPoints.createOrgDescription);
        final authData = CreateOrganizationDescriptionResponse.fromJson(response.data);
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
          } else if (e.response?.statusCode == 403) {
            var errorMessage = e.response?.data['message'];
            throw AuthenticationFailure(errorMessage);
          }else {
            var errorMessage = e.response?.data['message'];
            throw ExceptionFailure(errorMessage);
          }
        } else {
          throw ServerFailure(unKnowErrorMessage);
        }
      }
    }

  @override
  Future<SignupResponse> updateCityCountry(UpdateCityCountryParams param) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(EndPoints.updateCityCountryOrg,data: param.toJson());
      final authData = SignupResponse.fromJson(response.data);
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
        } else if (e.response?.statusCode == 403) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
        }else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }
}
