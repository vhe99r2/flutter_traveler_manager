import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../use_cases/get_near_by_sites_use_case.dart';
import '../use_cases/search_by_photo_album_name_usecase.dart';

abstract class LocationRepository {
  Future<Either<Failure, Position>> getCurrentLocation();
  Future<Either<Failure, TmoSiteNearByLocationResponse>> getNearBySites(
      NearBySitesParams params);
  Future<Either<Failure, TmoSiteNearByLocationResponse>> searchByPhotoAlbumName(
      SearchByPhotoAlbumNameParams searchKey);
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints);
  Future<Either<Failure, String>> getAccessToken();
}
