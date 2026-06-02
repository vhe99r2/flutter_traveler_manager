import 'package:dio/dio.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../explore/data/models/tmo_site_near_by_location_response.dart';
import '../../domain/use_cases/get_favourites_usecase.dart';

abstract class FavouritesRemoteDataSource {
  Future<TmoSiteNearByLocationResponse> getFavoriteSites(GetFavouritesParams params);
}

class FavouritesRemoteDataSourceImpl implements FavouritesRemoteDataSource {
  final Dio _dio;

  FavouritesRemoteDataSourceImpl(this._dio);

  @override
  Future<TmoSiteNearByLocationResponse> getFavoriteSites(GetFavouritesParams params) async {
    try {
      final response = await _dio.get(
        EndPoints.getFavourites,
        queryParameters: params.toJson(),
      );

        return   TmoSiteNearByLocationResponse.fromJson(response.data);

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
