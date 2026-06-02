import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../domain/usecases/update_usecases.dart';
import '../models/collectionDetail/Collection_detail_response.dart'; // Import this for MediaType

abstract class CollectionCreateNewItemRemoteDataSource {
  Future<CollectionDetailResponse> createCollection(
      CreateNewCollectionParams params);
  Future<CollectionDetailResponse> updateCollection(
      UpdateNewCollectionParams params);
  Future<CollectionDetailResponse> getCollectionDetail(int id);
}

class CollectionCreateNewItemRemoteDataSourceImpl
    implements CollectionCreateNewItemRemoteDataSource {
  final Dio client;
  CollectionCreateNewItemRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionDetailResponse> createCollection(
      CreateNewCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.post('/organization/collection/create',
          data: params.toJson());
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
  Future<CollectionDetailResponse> updateCollection(
      UpdateNewCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.put('/organization/${params.id}/collection',
          data: params.toJson());
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
  Future<CollectionDetailResponse> getCollectionDetail(int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections/$id');
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
