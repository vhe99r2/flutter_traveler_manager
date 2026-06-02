
import 'package:dio/dio.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/add_traveler_connection/data/models/AddTravelerConnectionResponse.dart';
import 'package:tmo/featuers/add_traveler_connection/domain/use_cases/add_traveler_connection_usecase.dart';
import 'package:tmo/featuers/signup/data/models/user/signup_response.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';


abstract class AddConnectionRemoteDetailSource {
  Future<AddTravelerConnectionResponse> addConnection(AddConnectionParams params);
}

class AddConnectionRemoteDataSourceImpl implements AddConnectionRemoteDetailSource {
  final Dio dio;
  AddConnectionRemoteDataSourceImpl({required this.dio});

  @override
  Future<AddTravelerConnectionResponse> addConnection(AddConnectionParams params) async {
    try {
      dio.options.headers[NeedAuth] = true;
      final response = await dio.post(EndPoints.addTravelerConnection,
          data: {
            "receiverEU": params.emailOrUsername
          });
      final responseData = AddTravelerConnectionResponse.fromJson(response.data);
      return responseData;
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