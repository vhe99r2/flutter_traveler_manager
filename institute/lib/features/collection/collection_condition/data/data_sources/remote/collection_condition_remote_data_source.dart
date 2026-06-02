import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/CollectionConditionListResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateCollectionConditionResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionConditionRemoteDataSource {
  Future<CollectionConditionListResponse> getCollectionConditionList(
      CollectionCommonListParams params);
  Future<CreateCollectionConditionResponse> createCondition(
      CreateCollectionConditionParams params);
  Future<CreateCollectionConditionResponse> updateConditionData(
      UpdateCollectionConditionParams params, int updateId);
  Future<CreateCollectionConditionResponse> deleteConditionData(int deleteId);
}

class CollectionConditionRemoteDataSourceImpl
    implements CollectionConditionRemoteDataSource {
  final Dio client;
  CollectionConditionRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionConditionListResponse> getCollectionConditionList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getConditionCollection,
          queryParameters: params.toJson());
      final authData = CollectionConditionListResponse.fromJson(response.data);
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
  Future<CreateCollectionConditionResponse> createCondition(
      CreateCollectionConditionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createConditionCollection,
          data: params.toJson());
      final authData =
          CreateCollectionConditionResponse.fromJson(response.data);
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
  Future<CreateCollectionConditionResponse> updateConditionData(
      UpdateCollectionConditionParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateConditionCollection(updateId: updateId),
          data: params.toJson());
      final authData =
          CreateCollectionConditionResponse.fromJson(response.data);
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
  Future<CreateCollectionConditionResponse> deleteConditionData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteConditionCollection(deleteId: deleteId));
      final authData =
          CreateCollectionConditionResponse.fromJson(response.data);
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
}
