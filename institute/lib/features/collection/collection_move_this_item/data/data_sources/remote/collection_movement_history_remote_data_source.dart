import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemResponse.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/create_move_this_item/Create_move_this_item_response.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_item_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionMoveThisItemRemoteDataSource {
  Future<CollectionMoveThisItemResponse> getCollectionMoveThisItemList(
      CollectionMoveThisItemStatusParams params);
  Future<SourceEntityListResponse> getCollectionMoveThisSourceList(
      SourceEntityListParams params);
  Future<CreateCollectionMoveThisItemResponse> updateMoveThisItemData(
      CreateCollectionMoveThisItemParams params, int updateId);
  Future<CreateCollectionMoveThisItemResponse> deleteMoveThisItemData(
      int updateId);
}

class CollectionMoveThisItemRemoteDataSourceImpl
    implements CollectionMoveThisItemRemoteDataSource {
  final Dio client;
  CollectionMoveThisItemRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionMoveThisItemResponse> getCollectionMoveThisItemList(
      CollectionMoveThisItemStatusParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getMoveItem,
          queryParameters: params.toJson());
      final authData = CollectionMoveThisItemResponse.fromJson(response.data);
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
  Future<SourceEntityListResponse> getCollectionMoveThisSourceList(
      SourceEntityListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getSourceCollection,
          queryParameters: params.toJson());
      final authData = SourceEntityListResponse.fromJson(response.data);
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
  Future<CreateCollectionMoveThisItemResponse> updateMoveThisItemData(
      CreateCollectionMoveThisItemParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(EndPoints.updateTmoSiteById(updateId),
          data: params.toJson());
      final authData =
          CreateCollectionMoveThisItemResponse.fromJson(response.data);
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
  Future<CreateCollectionMoveThisItemResponse> deleteMoveThisItemData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteAcquisitionCollection(deleteId: deleteId));
      final authData =
          CreateCollectionMoveThisItemResponse.fromJson(response.data);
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
