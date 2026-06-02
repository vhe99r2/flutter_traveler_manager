import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/Source_contact_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/create_source_contact_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/domain/use_cases/get_source_contact_list_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/Create_source_contact_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact/data/models/createContactEntity/update_source_contact_respose.dart';

abstract class SourceContactRemoteDataSourceContact {
  Future<SourceContactListResponse> getSourceContactList(
      SourceContactListParams params);
  Future<CreateSourceContactResponse> createSourceContactData(
      CreateSourceContactParams params);
  Future<UpdateSourceContactResponse> updateSourceContactData(
      CreateSourceContactParams params, int updateId);
  Future<CreateSourceContactResponse> deleteSourceContactData(int updateId);
}

class SourceContactRemoteDataSourceContactImpl
    implements SourceContactRemoteDataSourceContact {
  final Dio client;

  SourceContactRemoteDataSourceContactImpl({required this.client});

  @override
  Future<SourceContactListResponse> getSourceContactList(
      SourceContactListParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getSourceCollection,
          queryParameters: params.toJson());
      final authData = SourceContactListResponse.fromJson(response.data);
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
  Future<CreateSourceContactResponse> createSourceContactData(
      CreateSourceContactParams params) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createSourceCollection,
          data: params.toJson());
      final authData = CreateSourceContactResponse.fromJson(response.data);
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
  Future<UpdateSourceContactResponse> updateSourceContactData(
      CreateSourceContactParams params, int updateId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateSourceCollection(updateId: updateId),
          data: params.toJson());
      final authData = UpdateSourceContactResponse.fromJson(response.data);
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
  Future<CreateSourceContactResponse> deleteSourceContactData(
      int deleteId) async {
    try {
      client.options.baseUrl = baseUrl;
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteSourceCollection(deleteId: deleteId));
      final authData = CreateSourceContactResponse.fromJson(response.data);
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
