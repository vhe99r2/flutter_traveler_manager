import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

import '../../../../sitePreview/data/models/FollowOrganisation.dart';

abstract class OrganizationDetailRemoteDataSource {
  Future<GetOrganizationDetailResponse> getOrganizationDetail(
      GetOrganizationDetailParams params);
  Future<FollowOrganizationResponse> followOrganizationDetail(
      FollowOrganizationDetailParams params);
}

class OrganizationDetailRemoteDataSourceImpl
    implements OrganizationDetailRemoteDataSource {
  final Dio client;
  OrganizationDetailRemoteDataSourceImpl({required this.client});

  @override
  Future<GetOrganizationDetailResponse> getOrganizationDetail(
      GetOrganizationDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      final response = await client.get(
          '/user/organization-detail/${params.organizationId}',
          data: passData);
      final responseData =
          GetOrganizationDetailResponse.fromJson(response.data);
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
  Future<FollowOrganizationResponse> followOrganizationDetail(
      FollowOrganizationDetailParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/user/organization-follow',
          queryParameters: params.toJson());
      final responseData = FollowOrganizationResponse.fromJson(response.data);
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
