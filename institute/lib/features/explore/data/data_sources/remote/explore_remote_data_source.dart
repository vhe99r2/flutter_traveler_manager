import 'package:dio/dio.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/core/constant/keys.dart';
import 'package:tmo_institution/core/constant/strings.dart';

import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../../../domain/use_cases/search_by_photo_album_name_usecase.dart';
import '../../models/google_direction_models.dart';
import '../../models/tmo_site_near_by_location_response.dart';

abstract class ExploreRemoteDataSource {
  Future<TmoSiteNearByLocationResponse> getNearBySites(
      NearBySitesParams params);
  Future<TmoSiteNearByLocationResponse> getSearchData(
      SearchByPhotoAlbumNameParams searchKey);
  Future<DirectionsModel> getShortestRouteBy(List<LatLng> waypoints);
}

class ExploreRemoteDataSourceImpl implements ExploreRemoteDataSource {
  final Dio client;
  ExploreRemoteDataSourceImpl({required this.client});

  @override
  Future<TmoSiteNearByLocationResponse> getNearBySites(
      NearBySitesParams params) async {
    client.options.headers[NeedAuth] = true;
   //  final response =
   //      await client.post('/common/nearby-locations', data: params.toJson());

    final response = await client.post('/common/org-sites', data: params.toJson());
    if (response.statusCode == 200 || response.statusCode == 201) {
      return TmoSiteNearByLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<TmoSiteNearByLocationResponse> getSearchData(
      SearchByPhotoAlbumNameParams searchKey) async {
    client.options.headers[NeedAuth] = true;
    final response = await client.post('/common/org-sites',
      queryParameters: searchKey.toQueryParams(),
      data: searchKey.toBody(),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return TmoSiteNearByLocationResponse.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerException();
    }
  }

  @override
  Future<DirectionsModel> getShortestRouteBy(List<LatLng> waypoints) async {
    const String apiKey = GoogleApiKey;
    const String baseUrl =
        'https://maps.googleapis.com/maps/api/directions/json?';

    String waypointsString = waypoints
        .map((point) => '${point.latitude},${point.longitude}')
        .join('|');

    String url =
        '${baseUrl}origin=${waypoints.first.latitude},${waypoints.first.longitude}'
        '&destination=${waypoints.last.latitude},${waypoints.last.longitude}'
        '&waypoints=optimize:true|$waypointsString'
        '&key=$apiKey';

    final response = await client.get(url);

    if (response.statusCode == 200) {
      return DirectionsModel.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerException();
    }
  }
}
