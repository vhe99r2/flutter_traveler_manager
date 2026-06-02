import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';

import '../../../../../../core/constant/strings.dart';
import '../../../domain/usecases/create_location_usecase.dart';
import '../../../domain/usecases/get_location_list_usecase.dart';
import '../../models/Collection_location_response.dart';
import '../../models/createCollectionLocation/create_location_response.dart';

abstract class CollectionLocationRemoteDataLocation {
  Future<CollectionLocationResponse> getCollectionLocationList(
      CollectionCommonListParams params);
  Future<CreateLocationResponse> createCollectionLocation(
      CreateCollectionLocationParams params);
  Future<CreateLocationResponse> updateLocationData(
      CreateCollectionLocationParams params, int updateId);
  Future<CreateLocationResponse> deleteLocationData(int deleteId);
}

class CollectionLocationRemoteDataLocationImpl
    implements CollectionLocationRemoteDataLocation {
  final Dio client;
  CollectionLocationRemoteDataLocationImpl({required this.client});

  @override
  Future<CollectionLocationResponse> getCollectionLocationList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/location',
          queryParameters: params.toJson());
      final authData = CollectionLocationResponse.fromJson(response.data);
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
  Future<CreateLocationResponse> createCollectionLocation(
      CreateCollectionLocationParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/organization/location', data: params);
      final authData = CreateLocationResponse.fromJson(response.data);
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
  Future<CreateLocationResponse> updateLocationData(
      CreateCollectionLocationParams params, int updateId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.put(
          EndPoints.updateLocationCollection(updateId: updateId),
          data: params.toJson());
      final authData = CreateLocationResponse.fromJson(response.data);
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
  Future<CreateLocationResponse> deleteLocationData(int deleteId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client
          .delete(EndPoints.deleteLocationCollection(deleteId: deleteId));
      final authData = CreateLocationResponse.fromJson(response.data);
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
