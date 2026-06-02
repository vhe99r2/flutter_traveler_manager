import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/organizationView/organization_detail/data/models/get_organization_detail_response.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/follow_organization_detail_usercases.dart';
import 'package:tmo/featuers/organizationView/organization_detail/domain/usecases/get_organization_detail_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

import '../../../../sitePreview/data/models/FollowOrganisation.dart';
import '../../model/Traveler_user_detail_response.dart';

abstract class TraverlDetailRemoteDataSource {
  Future<TravelerUserDetailResponse> geTravelerDetail(int params);

}

class TravelerDetailRemoteDataSourceImpl
    implements TraverlDetailRemoteDataSource {
  final Dio client;
  TravelerDetailRemoteDataSourceImpl({required this.client});

  @override
  Future<TravelerUserDetailResponse> geTravelerDetail(
      int params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.get(
          '/user/traveller-detail/${params}');
      final responseData =
      TravelerUserDetailResponse.fromJson(response.data);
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