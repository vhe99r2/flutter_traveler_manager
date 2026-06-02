import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/organization_dashboard/domain/usecases/get_organization_dashboard_list_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../../models/organization_dashboard/Organization_dashboard_response.dart';

abstract class OrganizationDashboardRemoteDataSource {
  Future<OrganizationDashboardResponse> getOrganizationDashboardList(
      OrganizationDashboardListParams params);

  Future<SignupResponse> deleteOrganizationDashboard(String id);
}

class OrganizationDashboardRemoteDataSourceImpl
    implements OrganizationDashboardRemoteDataSource {
  final Dio client;
  OrganizationDashboardRemoteDataSourceImpl({required this.client});

  @override
  Future<OrganizationDashboardResponse> getOrganizationDashboardList(
      OrganizationDashboardListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      // final response = await client.get('/organization/dashboard');
      final response = await client.get(
        '/organization/dashboard',
        queryParameters: {
          'filterBy': params.filterBy, // Add filter parameter
        },
      );
      final authData = OrganizationDashboardResponse.fromJson(response.data);
      print("LIne no. 27");
      print(authData.toJson());
      return authData;
    } catch (e) {
      print("LIne 31");
      print(e);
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
  Future<SignupResponse> deleteOrganizationDashboard(String id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.delete('/organization/$id/OrganizationDashboard');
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
