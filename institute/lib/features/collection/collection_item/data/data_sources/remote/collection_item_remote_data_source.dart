import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/Collection_response.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/check_plan_access/check_plan_access_response.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../domain/usecases/get_collection_list_usecase.dart';

abstract class CollectionItemRemoteDataSource {
  Future<CollectionResponse> getCollectionList(CollectionListParams params);

  Future<SignupResponse> deleteCollectionItem(String id);
  Future<CheckPlanAccessResponse> checkPlanAccess(String type);
}

class CollectionItemRemoteDataSourceImpl
    implements CollectionItemRemoteDataSource {
  final Dio client;
  CollectionItemRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionResponse> getCollectionList(
      CollectionListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections',
          queryParameters: params.toJson());
      final authData = CollectionResponse.fromJson(response.data);
      return authData;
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

  @override
  Future<SignupResponse> deleteCollectionItem(String id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete('/organization/$id/collection');
      final authData = SignupResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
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
  Future<CheckPlanAccessResponse> checkPlanAccess(String type) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/plan-access/precheck', queryParameters: {"type":type});
      final authData = CheckPlanAccessResponse.fromJson(response.data);
      return authData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 400) {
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
