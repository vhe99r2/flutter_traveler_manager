import 'dart:async';
import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/network/network_info.dart';
import 'package:tmo/featuers/explore/data/data_sources/remote/explore_remote_data_source.dart';
import 'package:tmo/featuers/explore/data/models/tmo_site_near_by_items.dart';
import 'package:tmo/featuers/explore/domain/repositories/regional_notification_repository.dart';

import '../../domain/use_cases/get_near_by_sites_use_case.dart';
import '../../domain/use_cases/get_regional_site_usecase.dart';

class RegionalNotificationRepositoryImpl implements RegionalNotificationRepository {
  final ExploreRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
 // final FlutterLocalNotificationsPlugin localNotifications;

  RegionalNotificationRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<TmoSiteNearByItems>>> getRegionalSitesRepo(
      RegionalSitesParams params) async {
    if (await networkInfo.isConnected) {
      try {
        // Use the existing nearBySites API for regional sites
        final response = await remoteDataSource.getRegionalSites(params);
        return Right(response.data?.items ?? []);
      } catch (e) {
        return Left(NetworkFailure('Failed to fetch regional sites'));
      }
    } else {
      return Left(NetworkFailure('No internet connection'));
    }
  }

  @override
  Future<void> scheduleRegionalNotification(TmoSiteNearByItems site) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
      'regional_sites_channel',
      'Regional Sites Notifications',
      channelDescription: 'Notifications for nearby regional sites',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
    DarwinNotificationDetails();

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    // await localNotifications.show(
    //   site.tmoSiteId ?? DateTime.now().millisecondsSinceEpoch,
    //   'Nearby Regional Site',
    //   '${site.photoAlbumName} is nearby!',
    //   platformChannelSpecifics,
    //   payload: json.encode({
    //     'siteId': site.tmoSiteId,
    //     'siteName': site.photoAlbumName,
    //     'type': 'regional_site'
    //   }),
    // );
  }

  @override
  Future<void> cancelAllRegionalNotifications() async {
   // await localNotifications.cancelAll();
  }
}