import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../models/email_verify_response_model.dart';
import '../../models/resend_email_response_model.dart';

abstract class EmailVerifyRemoteDataSource {
  Future<EmailVerifyResponseModel> emailVerify(String email);
  Future<ResendEmailResponseModel> resendEmail(String email);
}

class EmailVerifyRemoteDataSourceImpl extends EmailVerifyRemoteDataSource{
  final Dio client;
  EmailVerifyRemoteDataSourceImpl({required this.client});
  @override
  Future<EmailVerifyResponseModel> emailVerify(String email) async{
    try{
    final response = await client.post('/user/check-email-verified',data:  json.encode({
      'email': email
    }));
    final responseData= EmailVerifyResponseModel.fromJson(response.data);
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

  @override
  Future<ResendEmailResponseModel> resendEmail(String email) async {
    try{
      final response = await client.post('/user/resend-verification',data:  json.encode({
        'email': email
      }));
      final responseData= ResendEmailResponseModel.fromJson(response.data);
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