import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/add_travelers_response.dart';
import 'package:tmo/featuers/travelers_item/data/models/connected_user/ConnectedTravelerResponse.dart';
import 'package:tmo/featuers/travelers_item/data/models/user_connection_response.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/remove_connection_attachment_usercases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/get_connected_travelers_usecases.dart';
import 'package:tmo/featuers/travelers_item/domain/usecases/update_travelers_usecases.dart';

abstract class TravelersItemRemoteDataSource {
  Future<AddTravelersItemResponse> updateTravelersItem(
      AddTravelersItemParams params);
  Future<UserConnectionData> removeConnectionTravelersItem(
      RemoveConnectionTravelersItemParams params);
  Future<ConnectedTravelerResponse> getConnectedUser(GetConnectionParam params);
}

class TravelersItemRemoteDataSourceImpl
    implements TravelersItemRemoteDataSource {
  final Dio client;
  TravelersItemRemoteDataSourceImpl({required this.client});

  @override
  Future<AddTravelersItemResponse> updateTravelersItem(
      AddTravelersItemParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  ${passData}");
      final response = await client.post(
          '/organization//${params.colleactionId}/add-TravelersItems',
          data: passData);
      final responseData = AddTravelersItemResponse.fromJson(response.data);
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
  Future<UserConnectionData> removeConnectionTravelersItem(
      RemoveConnectionTravelersItemParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.delete('/user/remove-connection/${params.connectionId}');
      final responseData = UserConnectionResponse.fromJson(response.data);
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

  @override
  Future<ConnectedTravelerResponse> getConnectedUser(
      GetConnectionParam params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getTravelerConnections,
          queryParameters: params.toJson());
      final responseData = ConnectedTravelerResponse.fromJson(response.data);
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
}
