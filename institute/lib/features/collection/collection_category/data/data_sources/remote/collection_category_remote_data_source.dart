import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/CollectionCategoryListResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCollectionCategoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/create_collection_category__usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionCategoryRemoteDataSource {
  Future<CollectionCategoryListResponse> getCollectionCategoryList(
      CollectionCommonListParams params);
  Future<CreateCollectionCategoryResponse> createCategory(
      CreateCollectionCategoryParams params);
  Future<CreateCollectionCategoryResponse> updateCategoryData(
      CreateCollectionCategoryParams params, int updateId);
  Future<CreateCollectionCategoryResponse> deleteCategoryData(int deleteId);
}

class CollectionCategoryRemoteDataSourceImpl
    implements CollectionCategoryRemoteDataSource {
  final Dio client;
  CollectionCategoryRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionCategoryListResponse> getCollectionCategoryList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getCategoryCollection,
          queryParameters: params.toJson());
      final authData = CollectionCategoryListResponse.fromJson(response.data);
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
  Future<CreateCollectionCategoryResponse> createCategory(
      CreateCollectionCategoryParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post(EndPoints.createCategoryCollection, data: params);
      final authData = CreateCollectionCategoryResponse.fromJson(response.data);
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
  Future<CreateCollectionCategoryResponse> updateCategoryData(
      CreateCollectionCategoryParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateCategoryCollection(updateId: updateId),
          data: params.toJson());
      final authData = CreateCollectionCategoryResponse.fromJson(response.data);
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
  Future<CreateCollectionCategoryResponse> deleteCategoryData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteCategoryCollection(deleteId: deleteId));
      final authData = CreateCollectionCategoryResponse.fromJson(response.data);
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
