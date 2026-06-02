import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/signup/data/models/sitePreference/SitePreferenceResponse.dart';
import 'package:tmo/featuers/signup/data/models/user/authentication_response_model.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/exceptions.dart';
import '../../../../signup/domain/use_cases/consumer_sign_up_usecase.dart';
import '../../models/Language/lang_model.dart';
import '../../models/Language/language_response.dart';
import '../../models/user/signup_response.dart';

abstract class SignupRemoteDataSource {
  Future<SignupResponse> signUp(SignUpParams params);
  Future<SitePreferenceResponse> getSitePreference();
  Future<List<LanguageDataItems>> getLanguages();

}

class SignupRemoteDataSourceImpl implements SignupRemoteDataSource {
  final Dio client;
  SignupRemoteDataSourceImpl({required this.client});
  @override
  Future<SignupResponse> signUp(SignUpParams params) async {
    try{
    final response =
        await client.post('/user/signup', data: params.toJson());
     final authData=SignupResponse.fromJson(response.data);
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
  Future<SitePreferenceResponse> getSitePreference() async{
    try{
      final response =
          await client.get('/user/primary-use');
      final authData=SitePreferenceResponse.fromJson(response.data);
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
  Future<List<LanguageDataItems>> getLanguages() async {
    try {
      final response = await client.get('/language');
      final responseData = LanguageResponse.fromJson(response.data);

      return responseData.data?.items ?? [];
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
