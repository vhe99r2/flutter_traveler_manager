import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleDetailResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/OrganizationRoleResponse.dart';
import 'package:tmo_institution/features/organization_roles/data/models/organization_role/Create_organization_role_response.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/create_organization_role_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_detail_usecase.dart';
import 'package:tmo_institution/features/organization_roles/domain/use_cases/get_organization_role_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class OrganizationRoleRemoteDataSource {
  Future<OrganizationRoleResponse> getOrganizationRoleList(
      OrganizationRoleCommonListParams params);
  Future<OrganizationRoleDetailResponse> getOrganizationRoleDetail(
      OrganizationRoleDetailParams params);

  Future<CreateOrganizationRoleResponse> creatOrganizationRoleList(
      CreateOrganizationRoleParams params);
  Future<CreateOrganizationRoleResponse> updateOrganizationRoleData(
      CreateOrganizationRoleParams params, int updateId);
  Future<CreateOrganizationRoleResponse> deleteOrganizationRoleData(
      int updateId);
}

class OrganizationRoleRemoteDataSourceImpl
    implements OrganizationRoleRemoteDataSource {
  final Dio client;
  OrganizationRoleRemoteDataSourceImpl({required this.client});

  @override
  Future<OrganizationRoleResponse> getOrganizationRoleList(
      OrganizationRoleCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getOrganizationRole,
          queryParameters: params.toJson());
      final authData = OrganizationRoleResponse.fromJson(response.data);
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
  Future<OrganizationRoleDetailResponse> getOrganizationRoleDetail(
      OrganizationRoleDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .get(EndPoints.updateOrganizationRole(updateId: params.id ?? 0));
      final authData = OrganizationRoleDetailResponse.fromJson(response.data);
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
  Future<CreateOrganizationRoleResponse> creatOrganizationRoleList(
      CreateOrganizationRoleParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createOrganizationRole,
          data: params.toJson());
      final authData = CreateOrganizationRoleResponse.fromJson(response.data);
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
  Future<CreateOrganizationRoleResponse> updateOrganizationRoleData(
      CreateOrganizationRoleParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateOrganizationRole(updateId: updateId),
          data: params.toJson());
      final authData = CreateOrganizationRoleResponse.fromJson(response.data);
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
  Future<CreateOrganizationRoleResponse> deleteOrganizationRoleData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteOrganizationRole(deleteId: deleteId));
      final authData = CreateOrganizationRoleResponse.fromJson(response.data);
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
