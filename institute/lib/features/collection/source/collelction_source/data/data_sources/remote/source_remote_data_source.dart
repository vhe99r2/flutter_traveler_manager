import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/createSource/Create_source_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/createSource/update_source_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/create_source_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/get_source_list_usecase.dart';
import '../../../../../../../core/constant/strings.dart';
import '../../models/Source_list_response.dart';

abstract class SourceRemoteDataSource {
  Future<SourceListResponse> getSourceList(SourceListParams params);
  Future<CreateSourceResponse> createSourceData(CreateSourceParams params);
  Future<UpdateSourceResponse> updateSourceData(
      CreateSourceParams params, int updateId);
  Future<CreateSourceResponse> deleteSourceData(int updateId);
}

class SourceRemoteDataSourceImpl implements SourceRemoteDataSource {
  final Dio client;

  SourceRemoteDataSourceImpl({required this.client});

  @override
  Future<SourceListResponse> getSourceList(SourceListParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getSourceCollection,
          queryParameters: params.toJson());
      final authData = SourceListResponse.fromJson(response.data);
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
  Future<CreateSourceResponse> createSourceData(
      CreateSourceParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createSourceCollection,
          data: params.toJson());
      final authData = CreateSourceResponse.fromJson(response.data);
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
  Future<UpdateSourceResponse> updateSourceData(
      CreateSourceParams params, int updateId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateSourceCollection(updateId: updateId),
          data: params.toJson());
      final authData = UpdateSourceResponse.fromJson(response.data);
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
  Future<CreateSourceResponse> deleteSourceData(int deleteId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteSourceCollection(deleteId: deleteId));
      final authData = CreateSourceResponse.fromJson(response.data);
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
