import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/RouteDirectionResponse.dart';
import '../use_cases/get_steps_use_case.dart';

abstract class DirectionRepository {
  Future<Either<Failure, RouteDirectionResponse>> getDirections(
      GetStepParams params);
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints);
}
