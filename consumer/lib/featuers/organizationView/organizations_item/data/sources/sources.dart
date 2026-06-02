import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/organizationView/organizations_item/data/models/organizations_user/OrganizationsItemResponse.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/delete_organizations_Item_usercases.dart';
import 'package:tmo/featuers/organizationView/organizations_item/domain/usecases/get_connected_organizations_Item_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class OrganizationsItemRemoteDataSource {
  Future<SignupResponse> deletOrganizationsItem(
      DeleteOrganizationsItemParams params);
  Future<OrganizationsItemResponse> getConnectedUser(
      GetOrganizationsParam params);
}

class OrganizationsItemRemoteDataSourceImpl
    implements OrganizationsItemRemoteDataSource {
  final Dio client;
  OrganizationsItemRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> deletOrganizationsItem(
      DeleteOrganizationsItemParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(
          '/organization//${params.colleactionId}/remove-OrganizationsItems/${params.colleactionId}');
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<OrganizationsItemResponse> getConnectedUser(
      GetOrganizationsParam params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getOrganizationConnections,
          queryParameters: params.toJson());
      final responseData = OrganizationsItemResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
}
