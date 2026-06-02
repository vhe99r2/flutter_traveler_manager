import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/featuers/explore/data/models/near_by_location_response.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/near_by_sites_response_model.dart';
import '../../data/models/tmo_site_near_by_location_response.dart';
import '../repositories/location_repository.dart';

class GetNearBySitesUseCase{
  final LocationRepository repository;
  GetNearBySitesUseCase(this.repository);
  Future<Either<Failure, TmoSiteNearByLocationResponse>> call(NearBySitesParams params) async {
    return await repository.getNearBySites(params);
  }
}

class NearBySitesParams  extends Equatable{
  final num latitude;
  final num longitude;
  final int radius;
  final int page;
  final int limit;
  const NearBySitesParams({
    required this.latitude,
    required this.longitude,
    required this.radius,
    this.page = 1,
    this.limit = 10,
  });

  Map<String, dynamic> toBodyJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "radius": radius,
  };

  Map<String, dynamic> toQueryJson() => {
    "page": page,
    "limit": limit,
  };

  @override
  List<Object?> get props => [latitude, longitude, radius, page, limit];
}