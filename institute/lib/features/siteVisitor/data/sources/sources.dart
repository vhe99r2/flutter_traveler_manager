import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/siteVisitor/data/models/site_visitor_response.dart';

import '../../../../core/constant/strings.dart';
import '../../domain/use_cases/get_site_visitor_usecases.dart';


abstract class SiteVisitorRemoteDataSource {
  Future<SiteVisitorResponse> getSiteVisitors(SiteVisitorParams params);

}

class SiteVisitorRemoteDataSourceImpl
    implements SiteVisitorRemoteDataSource {
  final Dio client;
  SiteVisitorRemoteDataSourceImpl({required this.client});

  @override
  Future<SiteVisitorResponse> getSiteVisitors(SiteVisitorParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.get(EndPoints.siteVisitor,queryParameters: params.toJson());
      final responseData =
      SiteVisitorResponse.fromJson(response.data);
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
