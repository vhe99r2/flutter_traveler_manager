import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/verifyOtp/data/models/verify_otp_response.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/resend_otp_usecase.dart';
import 'package:tmo/featuers/verifyOtp/domain/use_cases/verify_otp_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../models/Consumer_verify_otp_response.dart';
import '../../models/resend/resend_response_model.dart';

abstract class VerifyOtpRemoteDataSource {
  Future<ConsumerVerifyOtpResponse> verifyOtp(VerifyOtpParams params);
  Future<ResendVerifyOtpResponseModel> ResendOtp(ResendVerifyOtpParams params);
}

class VerifyOtpRemoteDataSourceImpl implements VerifyOtpRemoteDataSource {
  final Dio client;
  VerifyOtpRemoteDataSourceImpl({required this.client});


  @override
  Future<ConsumerVerifyOtpResponse> verifyOtp(VerifyOtpParams params) async {
    try{
      String? fcmToken;
      try {
        fcmToken = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print("error $e");
        }
      }
      client.options.headers['fcm-token'] = fcmToken;
      client.options.headers['fcm-device']=Platform.isAndroid?"Android":"IOS";
      final response =
      await client.post('/user/verify-user', data: params.toJson());
      // Clear the headers after the API call
      client.options.headers.remove('fcm-token');
      client.options.headers.remove('fcm-device');
      final authData=ConsumerVerifyOtpResponse.fromJson(response.data);
      return authData;
    }catch(e){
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
  Future<ResendVerifyOtpResponseModel> ResendOtp(ResendVerifyOtpParams params) async{
    try{
      final response =await client.post('/user/signin',data: params.toJson());
      return ResendVerifyOtpResponseModel.fromJson(response.data);

    }catch(e){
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