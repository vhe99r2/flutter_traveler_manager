import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/direction/data/data_sources/remote/direction_remote_data_source.dart';
import 'package:tmo_institution/features/direction/domain/entities/direction_steps.dart';

import '../../../../core/constant/strings.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/repositories/direction_repository.dart';
import '../models/RouteDirectionResponse.dart';

class DirectionRepositoryImpl implements DirectionRepository {
  final NetworkInfo networkInfo;
  final DirectionsRemoteDataSource remoteDataSource;

  DirectionRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, RouteDirectionResponse>> getDirections(params) async {
    try {
      final response = await remoteDataSource.getDirections(params);

      return Right(response);
    } on ServerException {
      return Left(ServerFailure("Server error"));
    }
  }

  @override
  Future<Either<Failure, String>> getShortestRouteByLocation(
      List<LatLng> waypoints) async {
    if (await networkInfo.isConnected) {
      final remoteResponse =
          await remoteDataSource.getShortestRouteBy(waypoints);
      return Right(remoteResponse.routes!.first.overviewPolyline.toString());
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
