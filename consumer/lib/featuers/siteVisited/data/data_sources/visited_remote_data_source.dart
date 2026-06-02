import 'package:dio/dio.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';
import '../../domain/use_cases/get_visited_usecase.dart';


abstract class VisitedRemoteDataSource {
  Future<TmoSiteNearByLocationResponse> getFavoriteSites(GetVisitedParams params);
}

class VisitedRemoteDataSourceImpl implements VisitedRemoteDataSource {
  final Dio _dio;

  VisitedRemoteDataSourceImpl(this._dio);

  @override
  Future<TmoSiteNearByLocationResponse> getFavoriteSites(GetVisitedParams params) async {
    try {
      final response = await _dio.get(
        EndPoints.getVisited,
       queryParameters: params.toJson(),
      );

      if (response.statusCode == 200||response.statusCode == 201) {
        return   TmoSiteNearByLocationResponse.fromJson(response.data);
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        throw CredentialFailure(unKnowErrorMessage);
      } else {
        throw ServerException();
      }
    } catch (e) {
      throw Exception("Network error: ${e.toString()}");
    }
  }
}
