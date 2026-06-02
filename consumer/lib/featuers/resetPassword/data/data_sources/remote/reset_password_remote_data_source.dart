import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as http;
import 'package:tmo/featuers/resetPassword/data/models/reset_password_response_model.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../../core/error/failures.dart';
import '../../../domain/entities/reset_password_response.dart';
import '../../../domain/use_cases/Reset_password_usecase.dart';

abstract class ResetPasswordRemoteDataSource {
  Future<ResetPasswordResponse> resetPasswordSubmit(ResetPasswordParams params );
}

class ResetPasswordRemoteDataSourceImpl extends ResetPasswordRemoteDataSource{
  final Dio client;
  ResetPasswordRemoteDataSourceImpl({required this.client});
  @override
  Future<ResetPasswordResponse> resetPasswordSubmit(ResetPasswordParams params) async{
    try{
    final response = await client.post('/user/confirm-reset',data:  params.toJson());
    final responseData= ResetPasswordResponseModel.fromJson(response.data);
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