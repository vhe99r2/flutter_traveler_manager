import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../core/constant/keys.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/api_call_logging.dart';
import '../../../domain/use_cases/get_steps_use_case.dart';
import '../../models/RouteDirectionResponse.dart';


abstract class DirectionsRemoteDataSource {
  Future<RouteDirectionResponse> getShortestRouteBy(List<LatLng> waypoints);

  Future<RouteDirectionResponse> getDirections(GetStepParams params);
}

class DirectionRemoteDataSourceImpl implements DirectionsRemoteDataSource {
  late Dio client= Dio();
  DirectionRemoteDataSourceImpl();

  @override
  Future<RouteDirectionResponse> getShortestRouteBy(List<LatLng> waypoints) async {
    try{
      const String apiKey = "AIzaSyCwDaZ_5ausg5fGfh4Rpac588WsfFb85JU";
      const String baseUrl =
          'https://maps.googleapis.com/maps/api/directions/json?';

      client.options.baseUrl = baseUrl;
      String waypointsString = waypoints
          .map((point) => '${point.latitude},${point.longitude}')
          .join('|');

      String url =
          'origin=${waypoints.first.latitude},${waypoints.first.longitude}'
          '&destination=${waypoints.last.latitude},${waypoints.last.longitude}'
          '&waypoints=optimize:true|$waypointsString'
          '&key=$GoogleApiKey';

      final response = await client.get(url);

      if (response.statusCode == 200) {
        return RouteDirectionResponse.fromJson(response.data);
      } else if (response.statusCode == 400 || response.statusCode == 401) {
        throw CredentialFailure(unKnowErrorMessage);
      } else {
        throw ServerFailure("Something went wrong");
      }
    }catch(e,s){
      print("error at direction $e and stacktrack is $s");
      throw ServerFailure(unKnowErrorMessage);
    }
  }

  @override
  Future<RouteDirectionResponse> getDirections(GetStepParams params) async {

    const String apiKey = "AIzaSyCwDaZ_5ausg5fGfh4Rpac588WsfFb85JU";
    const String baseUrl = 'https://maps.googleapis.com/maps/api/directions/json?';

    try {
      client.options.baseUrl = baseUrl;
      client.interceptors.add(ApiLogging(secureStorage: GetIt.instance.get(), goRouter: GetIt.instance.get()));

      Map<String, dynamic> query = {
        "origin": '${params.originLat},${params.originLng}',
        "destination": '${params.destLat},${params.destLng}',
        "mode": params.mode,
        "key": GoogleApiKey,
      };

      if (params.waypoints != null && params.waypoints!.isNotEmpty) {
        query["waypoints"] = 'optimize:false|${params.waypoints!}';
      }

      final response = await client.get(
          '/directions/json',
          queryParameters: query
        // queryParameters: {
        //   'origin': '${params.originLat},${params.originLng}',
        //   'destination': '${params.destLat},${params.destLng}',
        //   'mode': params.mode,
        //   'key': apiKey,
        // },
      );

      if (response.statusCode == 200) {
        return RouteDirectionResponse.fromJson(response.data);
      } else {
        throw ServerFailure(response.data['error_message']);
      }
    } catch (e) {
      throw ServerFailure(unKnowErrorMessage);
    }
  }
}
