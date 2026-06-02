import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/home_Invitations/data/models/add_Invitations_response.dart';
import 'package:tmo/featuers/home_Invitations/data/models/connection_response.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/accept_reject_usercases.dart';
import 'package:tmo/featuers/home_Invitations/domain/usecases/get_travelers_usecases.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

abstract class HomeInvitationsRemoteDataSource {
  Future<GetHomeInvitationsResponse> getHomeInvitations(
      GetHomeInvitationsParams params);
  Future<ConnectionData> acceptRejectHomeInvitations(
      AcceptRejectHomeInvitationsParams params);
}

class HomeInvitationsRemoteDataSourceImpl
    implements HomeInvitationsRemoteDataSource {
  final Dio client;
  HomeInvitationsRemoteDataSourceImpl({required this.client});

  @override
  Future<GetHomeInvitationsResponse> getHomeInvitations(
      GetHomeInvitationsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.get('/user/connections',
          queryParameters: params.toJson());
      final responseData = GetHomeInvitationsResponse.fromJson(response.data);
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
  Future<ConnectionData> acceptRejectHomeInvitations(
      AcceptRejectHomeInvitationsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post('/user/connect-user/response',
          data: params.toJson());
      final responseData = ConnectionResponse.fromJson(response.data);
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
