import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/get_collection_collection_movement_history_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionMovementHistoryRemoteDataSource {
  Future<CollectionMovementHistoryResponse> getCollectionMovementHistoryList(
      GetCollectionMovementHistoryParams params);
  Future<CreateCollectionMovementHistoryResponse>
      creatCollectionMovementHistoryList(
          CreateCollectionMovementHistoryParams params);
  Future<CreateCollectionMovementHistoryResponse> updateMovementHistoryData(
      CreateCollectionMovementHistoryParams params, int updateId);
  Future<CreateCollectionMovementHistoryResponse> deleteMovementHistoryData(
      int updateId);
}

class CollectionMovementHistoryRemoteDataSourceImpl
    implements CollectionMovementHistoryRemoteDataSource {
  final Dio client;
  CollectionMovementHistoryRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionMovementHistoryResponse> getCollectionMovementHistoryList(
      GetCollectionMovementHistoryParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post(EndPoints.getMoveHistory, data: params.toJson());
      final authData =
          CollectionMovementHistoryResponse.fromJson(response.data);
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
  Future<CreateCollectionMovementHistoryResponse>
      creatCollectionMovementHistoryList(
          CreateCollectionMovementHistoryParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.getOwnerCollection,
          data: params.toJson());
      final authData =
          CreateCollectionMovementHistoryResponse.fromJson(response.data);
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
  Future<CreateCollectionMovementHistoryResponse> updateMovementHistoryData(
      CreateCollectionMovementHistoryParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(EndPoints.updateTmoSiteById(updateId),
          data: params.toJson());
      final authData =
          CreateCollectionMovementHistoryResponse.fromJson(response.data);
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
  Future<CreateCollectionMovementHistoryResponse> deleteMovementHistoryData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteAcquisitionCollection(deleteId: deleteId));
      final authData =
          CreateCollectionMovementHistoryResponse.fromJson(response.data);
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
