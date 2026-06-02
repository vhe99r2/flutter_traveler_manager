import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/update_source_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';

abstract class SourceEntityRemoteDataSourceEntity {
  Future<SourceEntityListResponse> getSourceEntityList(
      SourceEntityListParams params);
  Future<CreateSourceEntityResponse> createSourceEntityData(
      CreateSourceEntityParams params);
  Future<UpdateSourceEntityResponse> updateSourceEntityData(
      CreateSourceEntityParams params, int updateId);
  Future<CreateSourceEntityResponse> deleteSourceEntityData(int updateId);
}

class SourceEntityRemoteDataSourceEntityImpl
    implements SourceEntityRemoteDataSourceEntity {
  final Dio client;

  SourceEntityRemoteDataSourceEntityImpl({required this.client});

  @override
  Future<SourceEntityListResponse> getSourceEntityList(
      SourceEntityListParams params) async {
    try {
      client.options.baseUrl = baseUrl;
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
  Future<CreateSourceEntityResponse> createSourceEntityData(
      CreateSourceEntityParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createSourceCollection,
          data: params.toJson());
      final authData = CreateSourceEntityResponse.fromJson(response.data);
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
  Future<UpdateSourceEntityResponse> updateSourceEntityData(
      CreateSourceEntityParams params, int updateId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateSourceCollection(updateId: updateId),
          data: params.toJson());
      final authData = UpdateSourceEntityResponse.fromJson(response.data);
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
  Future<CreateSourceEntityResponse> deleteSourceEntityData(
      int deleteId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteSourceCollection(deleteId: deleteId));
      final authData = CreateSourceEntityResponse.fromJson(response.data);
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
