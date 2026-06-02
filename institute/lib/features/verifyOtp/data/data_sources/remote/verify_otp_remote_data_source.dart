import 'dart:io';

import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/verifyOtp/domain/use_cases/send_a_push_notification_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../domain/use_cases/verify_otp_usecase.dart';
import '../../models/newResponse/Verify_otp_organization_response.dart';

abstract class VerifyOtpRemoteDataSource {
  Future<VerifyOtpOrganizationResponse> verifyOtp(VerifyOtpParams params);
  Future<VerifyOtpOrganizationResponse> sendPushNotification(
      SendAPushParams params);
}

class VerifyOtpRemoteDataSourceImpl implements VerifyOtpRemoteDataSource {
  final Dio client;
  VerifyOtpRemoteDataSourceImpl({required this.client});

  @override
  Future<VerifyOtpOrganizationResponse> verifyOtp(
      VerifyOtpParams params) async {
    try {
      String? fcmToken;
      try {
        fcmToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print("error $e");
        }
      }
      client.options.headers['fcm-token'] = fcmToken;
      client.options.headers['fcm-device'] =
          Platform.isAndroid ? "Android" : "IOS";
      final response = await client.post('/organization/authenticate-passcode',
          data: params.toJson());
      // Clear the headers after the API call
      client.options.headers.remove('fcm-token');
      client.options.headers.remove('fcm-device');
      final authData = VerifyOtpOrganizationResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      // Clear the headers after the API call
      client.options.headers.remove('fcm-token');
      client.options.headers.remove('fcm-device');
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

  @override
  Future<VerifyOtpOrganizationResponse> sendPushNotification(
      SendAPushParams params) async {
    try {
      String? fcmToken;
      try {
        fcmToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print("error $e");
        }
      }
      client.options.headers['fcm-token'] = fcmToken ?? "";
      client.options.headers['fcm-device'] =
          Platform.isAndroid ? "Android" : "IOS";
      final response = await client.post('/organization/authenticate-push',
          data: params.toJson());
      // Clear the headers after the API call
      client.options.headers.remove('fcm-token');
      client.options.headers.remove('fcm-device');
      final authData = VerifyOtpOrganizationResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      // Clear the headers after the API call
      client.options.headers.remove('fcm-token');
      client.options.headers.remove('fcm-device');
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
}
