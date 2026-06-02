import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/AdminModuleResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionDetailResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/OrganizationPermissionResponse.dart';
import 'package:tmo_institution/features/organization_permission_sets/data/models/organization_permission/Create_organization_permission_response.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/create_organization_permission_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_detail_usecase.dart';
import 'package:tmo_institution/features/organization_permission_sets/domain/use_cases/get_organization_permission_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class OrganizationPermissionRemoteDataSource {
  Future<OrganizationPermissionResponse> getOrganizationPermissionList(
      OrganizationPermissionCommonListParams params);
  Future<OrganizationPermissionDetailResponse> getOrganizationPermissionDetail(
      OrganizationPermissionDetailParams params);
  Future<AdminModuleResponse> getOrganizationPermissionAdminModulesList(
      NoParams params);
  Future<CreateOrganizationPermissionResponse> creatOrganizationPermissionList(
      CreateOrganizationPermissionParams params);
  Future<CreateOrganizationPermissionResponse> updateOrganizationPermissionData(
      CreateOrganizationPermissionParams params, int updateId);
  Future<CreateOrganizationPermissionResponse> deleteOrganizationPermissionData(
      int updateId);
}

class OrganizationPermissionRemoteDataSourceImpl
    implements OrganizationPermissionRemoteDataSource {
  final Dio client;
  OrganizationPermissionRemoteDataSourceImpl({required this.client});

  @override
  Future<OrganizationPermissionResponse> getOrganizationPermissionList(
      OrganizationPermissionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getOrganizationPermission,
          queryParameters: params.toJson());
      final authData = OrganizationPermissionResponse.fromJson(response.data);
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
  Future<OrganizationPermissionDetailResponse> getOrganizationPermissionDetail(
      OrganizationPermissionDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(
          EndPoints.updateOrganizationPermission(updateId: params.id ?? 0));
      final authData =
          OrganizationPermissionDetailResponse.fromJson(response.data);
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
  Future<AdminModuleResponse> getOrganizationPermissionAdminModulesList(
      NoParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.get(EndPoints.getOrganizationPermissionAdminModules);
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
  Future<CreateOrganizationPermissionResponse> creatOrganizationPermissionList(
      CreateOrganizationPermissionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createOrganizationPermission,
          data: params.toJson());
      final authData =
          CreateOrganizationPermissionResponse.fromJson(response.data);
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
  Future<CreateOrganizationPermissionResponse> updateOrganizationPermissionData(
      CreateOrganizationPermissionParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateOrganizationPermission(updateId: updateId),
          data: params.toJson());
      final authData =
          CreateOrganizationPermissionResponse.fromJson(response.data);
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
  Future<CreateOrganizationPermissionResponse> deleteOrganizationPermissionData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteOrganizationPermission(deleteId: deleteId));
      final authData =
          CreateOrganizationPermissionResponse.fromJson(response.data);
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
