import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/repositories/forget_password_repository.dart';
import '../../models/forgot_password_response.dart';

abstract class ForgetPasswordRemoteDataSource {
  Future<ForgotPasswordResponse> emailSubmit(String email);
}

class ForgetPasswordRemoteDataSourceImpl extends ForgetPasswordRemoteDataSource{
  final Dio client;
  ForgetPasswordRemoteDataSourceImpl({required this.client});
  @override
  Future<ForgotPasswordResponse> emailSubmit(String email) async{
    try{
    final response = await client.post('/user/forgot-password',data:  json.encode({
      'email': email
    }));
    final responseData= ForgotPasswordResponse.fromJson(response.data);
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