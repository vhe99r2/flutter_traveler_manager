import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../sitePreview/data/data_sources/local/user_local_data_source.dart';
import '../../domain/repositories/location_repository.dart';
import '../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../../domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../data_sources/location_data_source.dart';
import '../data_sources/remote/explore_remote_data_source.dart';
import '../models/tmo_site_near_by_location_response.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource locationDataSource;
  final ExploreRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  final PreviewLocalDataSource localDataSource;
  LocationRepositoryImpl(
      {required this.locationDataSource,
      required this.remoteDataSource,
      required this.networkInfo,
      required this.localDataSource});

  @override
  Future<Either<Failure, Position>> getCurrentLocation() async {
    try {
      final position = await locationDataSource.getCurrentLocation();
      return Right(position);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getNearBySites(
      NearBySitesParams params) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getNearBySites(params);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, TmoSiteNearByLocationResponse>> searchByPhotoAlbumName(
      SearchByPhotoAlbumNameParams searchKey) async {
    if (await networkInfo.isConnected) {
      final remoteResponse = await remoteDataSource.getSearchData(searchKey);
      return Right(remoteResponse);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints) async {
    if (await networkInfo.isConnected) {
      final remoteResponse =
          await remoteDataSource.getShortestRouteBy(waypoints);
      return Right(remoteResponse.routes.first.overviewPolyline.points);
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, String>> getAccessToken() async {
    try {
      final token = await localDataSource.getToken();
      if (token.isEmpty) {
        return Left(CacheFailure());
      }
      return Right(token);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
