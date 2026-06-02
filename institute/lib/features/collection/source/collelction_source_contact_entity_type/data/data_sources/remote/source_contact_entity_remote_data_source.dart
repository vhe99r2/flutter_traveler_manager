import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/Source_contact_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/update_source_contact_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/get_source_contact_entity_list_usecase.dart';

abstract class SourceContactEntityRemoteDataSourceContactEntity {
  Future<SourceContactEntityListResponse> getSourceContactEntityList(
      SourceContactEntityListParams params);
  Future<CreateSourceContactEntityResponse> createSourceContactEntityData(
      CreateSourceContactEntityParams params);
  Future<UpdateSourceContactEntityResponse> updateSourceContactEntityData(
      CreateSourceContactEntityParams params, int updateId);
  Future<CreateSourceContactEntityResponse> deleteSourceContactEntityData(
      DeleteSourceContactEntityParams params);
}

class SourceContactEntityRemoteDataSourceContactEntityImpl
    implements SourceContactEntityRemoteDataSourceContactEntity {
  final Dio client;

  SourceContactEntityRemoteDataSourceContactEntityImpl({required this.client});

  @override
  Future<SourceContactEntityListResponse> getSourceContactEntityList(
      SourceContactEntityListParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.get(
          params.isContact
              ? EndPoints.getSourceContactTypeCollection
              : EndPoints.getSourceEntityTypeCollection,
          queryParameters: params.toJson());
      final authData = SourceContactEntityListResponse.fromJson(response.data);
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
  Future<CreateSourceContactEntityResponse> createSourceContactEntityData(
      CreateSourceContactEntityParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.post(
          params.isContact
              ? EndPoints.createSourceContactTypeCollection
              : EndPoints.createSourceEntityTypeCollection,
          data: params.toJson());
      final authData =
          CreateSourceContactEntityResponse.fromJson(response.data);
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
  Future<UpdateSourceContactEntityResponse> updateSourceContactEntityData(
      CreateSourceContactEntityParams params, int updateId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          params.isContact
              ? EndPoints.updateSourceContactTypeCollection(updateId: updateId)
              : EndPoints.updateSourceEntityTypeCollection(updateId: updateId),
          data: params.toJson());
      final authData =
          UpdateSourceContactEntityResponse.fromJson(response.data);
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
  Future<CreateSourceContactEntityResponse> deleteSourceContactEntityData(
      DeleteSourceContactEntityParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(params.isContact
          ? EndPoints.deleteSourceContactTypeCollection(
              deleteId: params.deleteId)
          : EndPoints.deleteSourceEntityTypeCollection(
              deleteId: params.deleteId));
      final authData =
          CreateSourceContactEntityResponse.fromJson(response.data);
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
