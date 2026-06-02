import 'package:dartz/dartz.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../../core/error/failures.dart';
import '../repositories/location_repository.dart';

class GetShortesPathUseCase {
  final LocationRepository repository;
  GetShortesPathUseCase(this.repository);

  Future<Either<Failure, String>> call(List<LatLng> params) async {
    return await repository.getShortestRouteByLocation(params);
  }
}
