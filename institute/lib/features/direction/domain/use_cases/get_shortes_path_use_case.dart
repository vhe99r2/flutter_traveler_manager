import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tmo_institution/features/direction/domain/repositories/direction_repository.dart';
import '../../../../core/error/failures.dart';

class GetShortesPreviewPathUseCase{
  final DirectionRepository repository;
  GetShortesPreviewPathUseCase(this.repository);

  Future<Either<Failure, String>> call(List<LatLng> params) async {
    return await repository.getShortestRouteByLocation(params);
  }
}