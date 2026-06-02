import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListResponse.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/create_item_type/CreateCollectionItemTypeResponse.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/create_collection_item_type_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionItemTypeRemoteDataSource {
  Future<CollectionItemTypeListResponse> getCollectionItemTypeList(
      CollectionCommonListParams params);
  Future<CreateCollectionItemTypeResponse> createItemType(
      CreateCollectionItemTypeParams params);
}

class CollectionItemTypeRemoteDataSourceImpl
    implements CollectionItemTypeRemoteDataSource {
  final Dio client;
  CollectionItemTypeRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionItemTypeListResponse> getCollectionItemTypeList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/item-type',
          queryParameters: params.toJson());
      final authData = CollectionItemTypeListResponse.fromJson(response.data);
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
  Future<CreateCollectionItemTypeResponse> createItemType(
      CreateCollectionItemTypeParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/organization/item-type', data: params.toJson());
      final authData = CreateCollectionItemTypeResponse.fromJson(response.data);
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
