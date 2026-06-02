import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import '../../../../../core/constant/strings.dart';
import '../../../domain/use_cases/confirm_otp_usecase.dart';
import '../../models/forgot_push_passcode_response.dart';

abstract class ConfirmOtpRemoteDataSource {
  Future<ForgotPushPasscodeResponse> confirmOtp(ConfirmOtpParams params);
  Future<ForgotPushPasscodeResponse> resendOtp(String email);
}

class ConfirmOtpRemoteDataSourceImpl implements ConfirmOtpRemoteDataSource {
  final Dio client;
  ConfirmOtpRemoteDataSourceImpl({required this.client});

  @override
  Future<ForgotPushPasscodeResponse> confirmOtp(ConfirmOtpParams params) async {
    try {
      final response = await client.post(
          '/organization/forgot-password/authenticate-passcode',
          data: params.toJson());
      final authData = ForgotPushPasscodeResponse.fromJson(response.data);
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

  @override
  Future<ForgotPushPasscodeResponse> resendOtp(String email) async {
    try {
      final response = await client.post(
          '/organization/forgot-password/authenticate-push',
          data: json.encode({'email': email}));
      final responseData = ForgotPushPasscodeResponse.fromJson(response.data);
      return responseData;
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
}
