// features/explore/domain/use_cases/get_regional_sites_use_case.dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';

import '../repositories/regional_notification_repository.dart';

class GetRegionalSitesUseCase {
  final RegionalNotificationRepository repository;

  GetRegionalSitesUseCase(this.repository);

  Future<Either<Failure, List<TmoSiteNearByItems>>> call(
      RegionalSitesParams params) async {
    return await repository.getRegionalSitesRepo(params);
  }
}

class RegionalSitesParams extends Equatable {
  final num latitude;
  final num longitude;
  final int radius;
  final bool isNotification;

  const RegionalSitesParams({
    required this.latitude,
    required this.longitude,
    required this.radius,
    required this.isNotification
  });

  Map<String, dynamic> toJson() => {
    "latitude": latitude,
    "longitude": longitude,
    "radius": radius
  };

  @override
  List<Object?> get props => [latitude, longitude, radius,isNotification];
}