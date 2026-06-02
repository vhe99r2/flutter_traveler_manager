import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import '../../../domain/use_cases/sign_in_usecase.dart';
import '../../models/user/authentication_response_model.dart';

abstract class SignInRemoteDataSource {
  Future<AuthenticationResponseModel> signIn(SignInParams params);
}

class UserRemoteDataSourceImpl implements SignInRemoteDataSource {
  final Dio client;
  UserRemoteDataSourceImpl({required this.client});

  @override
  Future<AuthenticationResponseModel> signIn(SignInParams params) async {
    try {
      //set true for token required
      client.options.headers[NeedAuth] = false;
      final response = await client.post('/organization/verify-user', data: params.toJson());
      //final responseData= AuthenticationResponseModel.fromJson(response.data);
      return AuthenticationResponseModel.fromJson(response.data);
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
