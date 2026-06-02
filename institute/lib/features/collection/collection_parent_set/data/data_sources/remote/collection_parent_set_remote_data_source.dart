import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListResponse.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/create_parent_set/CreateCollectionParentSetResponse.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/create_collection_parent_set_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionParentSetRemoteDataSource {
  Future<CollectionParentSetListResponse> getCollectionParentSetList(
      CollectionCommonListParams params);
  Future<CreateCollectionParentSetResponse> createParentSet(
      CreateCollectionParentSetParams params);
}

class CollectionParentSetRemoteDataSourceImpl
    implements CollectionParentSetRemoteDataSource {
  final Dio client;
  CollectionParentSetRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionParentSetListResponse> getCollectionParentSetList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/parent-collections',
          queryParameters: params.toJson());
      final authData = CollectionParentSetListResponse.fromJson(response.data);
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
  Future<CreateCollectionParentSetResponse> createParentSet(
      CreateCollectionParentSetParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post('/organization/parent-collections',
          data: params.toJson());
      final authData =
          CreateCollectionParentSetResponse.fromJson(response.data);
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
