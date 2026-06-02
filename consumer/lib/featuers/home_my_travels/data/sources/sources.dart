import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/home_my_travels/data/models/connection_response.dart';
import 'package:tmo/featuers/home_my_travels/data/models/home_my_travels_response.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/action_home_my_travels_usercases.dart';
import 'package:tmo/featuers/home_my_travels/domain/usecases/get_home_my_travels_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class HomeMyTravelsRemoteDataSource {
  Future<GetHomeMyTravelsResponse> getHomeMyTravels(
      GetHomeMyTravelsParams params);
  Future<HomeMyTravelsData> actionHomeMyTravels(
      ActionHomeMyTravelsParams params);
}

class HomeMyTravelsRemoteDataSourceImpl
    implements HomeMyTravelsRemoteDataSource {
  final Dio client;
  HomeMyTravelsRemoteDataSourceImpl({required this.client});

  @override
  Future<GetHomeMyTravelsResponse> getHomeMyTravels(
      GetHomeMyTravelsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.get('/user/tmo/visited-list',
          queryParameters: params.toJson());
      final responseData = GetHomeMyTravelsResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<HomeMyTravelsData> actionHomeMyTravels(
      ActionHomeMyTravelsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post('/user/connect-user/response',
          data: params.toJson());
      final responseData = HomeMyTravelsResponse.fromJson(response.data);
      return responseData.data!;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorMessage');
          case 400:
            throw ExceptionFailure(errorMessage);
          default:
            throw ExceptionFailure(errorMessage);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
}
