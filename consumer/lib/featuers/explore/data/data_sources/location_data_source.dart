import 'dart:async';
import 'dart:io';

import 'package:geolocator/geolocator.dart';

abstract class LocationDataSource {
  Future<Position> getCurrentLocation();
  Stream<Position> positionStream();
}


class LocationDataSourceImpl implements   LocationDataSource {

  @override
  Future<Position> getCurrentLocation() async {
    return await Geolocator.getCurrentPosition();
  }

  @override
  Stream<Position> positionStream() {
    final LocationSettings settings = _platformSettings(
      androidAccuracy: LocationAccuracy.best, // or high
      distanceFilter: 1000, // meters
      interval: const Duration(minutes: 59)
    );
    print("Start tracking  ${DateTime.timestamp()}");
    return Geolocator.getPositionStream(locationSettings: settings);
  }


  LocationSettings _platformSettings({
    required LocationAccuracy androidAccuracy,
    required int distanceFilter,
    required Duration interval,
  }) {
    if (Platform.isAndroid) {
      return AndroidSettings(
        accuracy: androidAccuracy,
        distanceFilter: distanceFilter,
        intervalDuration: interval,
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'Tracking your location',
          notificationText: 'App is collecting location in background',
          notificationIcon: AndroidResource(
              name: 'launcher_icon', defType: 'mipmap'),
          enableWakeLock: true,
        ),
      );
    } else if (Platform.isIOS) {
      return AppleSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: distanceFilter,
        pauseLocationUpdatesAutomatically: false,
        allowBackgroundLocationUpdates: true,
        activityType: ActivityType.fitness,
        showBackgroundLocationIndicator: true,
      );
    } else {
      return LocationSettings(
        accuracy: androidAccuracy,
        distanceFilter: distanceFilter,
      );
    }
}
}