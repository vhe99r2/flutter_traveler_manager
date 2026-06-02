import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionResponse.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionAcquisitionRemoteDataSource {
  Future<CollectionAcquisitionResponse> getCollectionAcquisitionList(
      CollectionCommonListParams params);
  Future<CreateCollectionAcquisitionResponse> creatCollectionAcquisitionList(
      CreateCollectionAcquisitionParams params);
  Future<CreateCollectionAcquisitionResponse> updateAcquisitionData(
      CreateCollectionAcquisitionParams params, int updateId);
  Future<CreateCollectionAcquisitionResponse> deleteAcquisitionData(
      int updateId);
}

class CollectionAcquisitionRemoteDataSourceImpl
    implements CollectionAcquisitionRemoteDataSource {
  final Dio client;
  CollectionAcquisitionRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionAcquisitionResponse> getCollectionAcquisitionList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getAcquisitionCollection,
          queryParameters: params.toJson());
      final authData = CollectionAcquisitionResponse.fromJson(response.data);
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
  Future<CreateCollectionAcquisitionResponse> creatCollectionAcquisitionList(
      CreateCollectionAcquisitionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.createAcquisitionCollection,
          data: params.toJson());
      final authData =
          CreateCollectionAcquisitionResponse.fromJson(response.data);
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
  Future<CreateCollectionAcquisitionResponse> updateAcquisitionData(
      CreateCollectionAcquisitionParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateAcquisitionCollection(updateId: updateId),
          data: params.toJson());
      final authData =
          CreateCollectionAcquisitionResponse.fromJson(response.data);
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
  Future<CreateCollectionAcquisitionResponse> deleteAcquisitionData(
      int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteAcquisitionCollection(deleteId: deleteId));
      final authData =
          CreateCollectionAcquisitionResponse.fromJson(response.data);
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
