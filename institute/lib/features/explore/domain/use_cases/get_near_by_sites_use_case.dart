import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetNearBySitesUseCase {
  final LocationRepository repository;
  GetNearBySitesUseCase(this.repository);
  Future<Either<Failure, TmoSiteNearByLocationResponse>> call(
      NearBySitesParams params) async {
    return await repository.getNearBySites(params);
  }
}

class NearBySitesParams extends Equatable {
  final num latitude;
  final num longitude;
  final int radius;
  const NearBySitesParams(
      {required this.latitude, required this.longitude, required this.radius});

  Map<String, dynamic> toJson() =>
      {"latitude": latitude, "longitude": longitude, "radius": radius};

  @override
  // TODO: implement props
  List<Object?> get props => [latitude, longitude, radius];
}
