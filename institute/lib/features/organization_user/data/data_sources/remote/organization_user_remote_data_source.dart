import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserDetailResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/OrganizationUserResponse.dart';
import 'package:tmo_institution/features/organization_user/data/models/organization_user/Create_organization_user_response.dart';
import 'package:tmo_institution/features/organization_user/data/models/resentEmail/resent_email_response.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/create_organization_user_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_detail_usecase.dart';
import 'package:tmo_institution/features/organization_user/domain/use_cases/get_organization_user_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../../models/OrganisationUserDataResponse.dart';

abstract class OrganizationUserRemoteDataSource {
  Future<OrganizationUserResponse> getOrganizationUserList(
      OrganizationUserCommonListParams params);
  Future<SingleOrganizationUserResponse> getOrganizationUserDetail(
      OrganizationUserDetailParams params);
  Future<ResentEmailResponse> resendOrgUserLoginEmail(
      int params);
  Future<AdminModuleResponse> getOrganizationUserAdminModulesList(
      NoParams params);
  Future<CreateOrganizationUserResponse> creatOrganizationUserList(
      CreateOrganizationUserParams params);
  Future<CreateOrganizationUserResponse> updateOrganizationUserData(
      CreateOrganizationUserParams params, int updateId);
  Future<CreateOrganizationUserResponse> deleteOrganizationUserData(
      int updateId);
}

class OrganizationUserRemoteDataSourceImpl
    implements OrganizationUserRemoteDataSource {
  final Dio client;
  OrganizationUserRemoteDataSourceImpl({required this.client});

  @override
  Future<OrganizationUserResponse> getOrganizationUserList(
      OrganizationUserCommonListParams params) async {
    try {
      print("Line 55 ---->${params.toJson()}");
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getOrganizationUser,
          queryParameters: params.toJson());
      final authData = OrganizationUserResponse.fromJson(response.data);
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
  Future<SingleOrganizationUserResponse> getOrganizationUserDetail(
      OrganizationUserDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .get(EndPoints.GetOrganizationUserDetail(updateId: params.id ?? 0));
      final authData = SingleOrganizationUserResponse.fromJson(response.data);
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
  Future<AdminModuleResponse> getOrganizationUserAdminModulesList(
      NoParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.get(EndPoints.getOrganizationUserAdminModules);
      final authData = AdminModuleResponse.fromJson(response.data);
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
  Future<CreateOrganizationUserResponse> creatOrganizationUserList(
      CreateOrganizationUserParams params) async {
    print("Line 130");
    print(params.toJson());
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      final response =
          await client.post(EndPoints.createOrganizationUser, data: passData);
      final authData = CreateOrganizationUserResponse.fromJson(response.data);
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
  Future<CreateOrganizationUserResponse> updateOrganizationUserData(
      CreateOrganizationUserParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.UpdateOrganizationUser(updateId: updateId),
          data: params.toJson());
      final authData = CreateOrganizationUserResponse.fromJson(response.data);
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
  // @override
  // Future<CreateOrganizationUserResponse> updateOrganizationUserData(
  //     CreateOrganizationUserParams params, int updateId) async {
  //   try {
  //     client.options.headers[NeedAuth] = true;
  //     final response = await client.put(
  //         EndPoints.UpdateOrganizationUser(updateId: updateId),
  //         data: params.toJson());
  //     final authData = CreateOrganizationUserResponse.fromJson(response.data);
  //     return authData;
  //   } catch (e) {
  //     if (e is DioException) {
  //       if (e.response?.statusCode == 404) {
  //         var errorMessage = e.response?.data['message'];
  //         throw ExceptionFailure(errorMessage);
  //       } else if (e.response?.statusCode == 401) {
  //         var errorMessage = e.response?.data['message'];
  //         throw ExceptionFailure(errorMessage);
  //       } else if (e.response?.statusCode == 400) {
  //         var errorMessage = e.response?.data['message'];
  //         throw ExceptionFailure(errorMessage);
  //       } else {
  //         var errorMessage = e.response?.data['message'];
  //         throw ExceptionFailure(errorMessage);
  //       }
  //     } else {
  //       throw ServerFailure(unKnowErrorMessage);
  //     }
  //   }
  // }

  @override
  Future<CreateOrganizationUserResponse> deleteOrganizationUserData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteOrganizationUser(deleteId: deleteId));
      final authData = CreateOrganizationUserResponse.fromJson(response.data);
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
  Future<ResentEmailResponse> resendOrgUserLoginEmail(int params) async {
    try {
      client.options.headers[NeedAuth] = true;
      print("Line 70 ---->");
      final response = await client
          .get(EndPoints.resendOrgUserEmail(staffId: params));
      final authData = ResentEmailResponse.fromJson(response.data);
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
}
