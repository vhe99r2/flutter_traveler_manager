import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';

import '../../models/SpecificUserSearchResponse.dart';

abstract class SpecificUserRemoteDataSource {
  Future<SpecificUserSearchResponse> getUsers(String params);
}

class SpecificUserRemoteDataSourceImpl implements SpecificUserRemoteDataSource {
  final Dio client;

  SpecificUserRemoteDataSourceImpl({required this.client});

  @override
  Future<SpecificUserSearchResponse> getUsers(String params) async {
    try {
      //set ture for  token required
      client.options.headers[NeedAuth] = false;
      final response = await client
          .get(EndPoints.specificUser, queryParameters: {"email": params});
      //final responseData= AuthenticationResponseModel.fromJson(response.data);
      return SpecificUserSearchResponse.fromJson(response.data);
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
