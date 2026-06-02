import 'package:dio/dio.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../model/Notification_list_response.dart';
import 'package:flutter/foundation.dart';

abstract class NotificationListRemoteDetailSource {
  Future<NotificationListResponse> getNotificationList();
}

class NotificationListRemoteDetailSourceImpl implements NotificationListRemoteDetailSource {
  final Dio client;
  NotificationListRemoteDetailSourceImpl({required this.client});

  @override
  Future<NotificationListResponse> getNotificationList() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/user/notifications');
      final authData =  await compute(_parseProfileData, response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure(unKnowErrorMessage);
      }
    }
  }

  static NotificationListResponse _parseProfileData(dynamic data) {
    return NotificationListResponse.fromJson(data as Map<String, dynamic>);
  }
}
