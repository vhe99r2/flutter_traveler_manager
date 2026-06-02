import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter/services.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import 'package:tmo/featuers/notification_list/domain/repository/notification_list_repository.dart';
import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../model/Notification_list_response.dart';
import '../remote/notification_list_remote_data_source.dart.dart';

typedef _DataSourceChooser = Future<NotificationListResponse> Function();

class NotificationListRepositoryImpl implements NotificationListRepository {

  final NotificationListRemoteDetailSource remoteDetailSource;
  final NetworkInfo networkInfo;
  NotificationListRepositoryImpl({
    required this.remoteDetailSource,
    required this.networkInfo
  });



  @override
  Future<Either<Failure, NotificationListResponse>> getNotificationList() async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDetailSource.getNotificationList();
      });
      // final String response = await rootBundle.loadString('assets/mock/notifications.json');
      //
      // final Map<String, dynamic> data = json.decode(response);
      //
      // return Right(NotificationListResponse.fromJson(data));
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, NotificationListResponse>> _authenticate(
      _DataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();

        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
