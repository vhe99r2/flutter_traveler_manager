// features/explore/domain/repositories/regional_notification_repository.dart
import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';

import '../use_cases/get_regional_site_usecase.dart';

abstract class RegionalNotificationRepository {
  Future<Either<Failure, List<TmoSiteNearByItems>>> getRegionalSitesRepo(
      RegionalSitesParams params);
  Future<void> scheduleRegionalNotification(TmoSiteNearByItems site);
  Future<void> cancelAllRegionalNotifications();
}