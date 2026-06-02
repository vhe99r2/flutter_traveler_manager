import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../signup/domain/use_cases/consumer_sign_up_usecase.dart';
import '../../../domain/use_cases/sign_in_usecase.dart';
import '../../models/user/authentication_response_model.dart';

abstract class SignInRemoteDataSource {
  Future<AuthenticationResponseModel> signIn(SignInParams params);
  Future<AuthenticationResponseModel> signUp(SignUpParams params);
}

class UserRemoteDataSourceImpl implements SignInRemoteDataSource {
  final Dio client;
  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<AuthenticationResponseModel> signIn(SignInParams params) async {
   try{

    final response =await client.post('/user/signin',data: params.toJson());
   //final responseData= AuthenticationResponseModel.fromJson(response.data);
      return AuthenticationResponseModel.fromJson(response.data);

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
  Future<AuthenticationResponseModel> signUp(SignUpParams params) async {
    final response =
        await client.post('/users/signup', data: params.toJson());
    if (response.statusCode == 201) {
      return AuthenticationResponseModel.fromJson(response.data);
    } else if (response.statusCode == 400 || response.statusCode == 401) {
      throw CredentialFailure(unKnowErrorMessage);
    } else {
      throw ServerFailure("message");
    }
  }
 }
