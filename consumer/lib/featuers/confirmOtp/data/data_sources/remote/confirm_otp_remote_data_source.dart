import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/confirmOtp/data/models/resand_otp_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../domain/use_cases/confirm_otp_usecase.dart';
import '../../models/confrim_otp_response.dart';


abstract class ConfirmOtpRemoteDataSource {
  Future<ConfirmOtpResponse> confirmOtp(ConfirmOtpParams params);
  Future<ResendOtpResponse> resendOtp(String email);
}

class ConfirmOtpRemoteDataSourceImpl implements ConfirmOtpRemoteDataSource {
  final Dio client;
  ConfirmOtpRemoteDataSourceImpl({required this.client});

  @override
  Future<ConfirmOtpResponse> confirmOtp(ConfirmOtpParams params) async {
    try{
    final response =
        await client.post('/user/confirm-otp', data: params.toJson());
     final authData=ConfirmOtpResponse.fromJson(response.data);
      return authData;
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


  @override
  Future<ResendOtpResponse> resendOtp(String email) async{
    try{
      final response = await client.post('/user/forgot-password',data:  json.encode({
        'email': email
      }));
      final responseData= ResendOtpResponse.fromJson(response.data);
      return  responseData;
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
