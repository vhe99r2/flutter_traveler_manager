import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../domain/usecases/update_photo_usecases.dart';
import '../models/CreateThreeDImage/UploadImageForThreeDResponse.dart';
import '../models/checkProgress/CheckTaksProgressResponse.dart';

abstract class CollectionCreateThreeDimensionRemoteDataSource {
  Future<UploadImageForThreeDResponse> upLoadPhoto(AddPhotoThreeDParams params);
  Future<SignupResponse> deletePhotos(DeletePhotoCollectionParams params);
  Future<CheckTaskProgressResponse> getTaskStatus(String taskId);
}

class CollectionCreateThreeDimensionRemoteDataSourceImpl
    implements CollectionCreateThreeDimensionRemoteDataSource {
  final Dio client;
  CollectionCreateThreeDimensionRemoteDataSourceImpl({required this.client});

  @override
  Future<UploadImageForThreeDResponse> upLoadPhoto(
      AddPhotoThreeDParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      final response = await client.post('/organization/collection/object3d',
          data: passData);
      final responseData = UploadImageForThreeDResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      print("error --> $e");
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
  Future<SignupResponse> deletePhotos(
      DeletePhotoCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(
          '/organization/collection/${params.colleactionId}/delete-photo/${params.file.id}');
      final responseData = SignupResponse.fromJson(response.data);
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
  Future<CheckTaskProgressResponse> getTaskStatus(String taskId) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/organization/collection/object3d/$taskId');
      final responseData = CheckTaskProgressResponse.fromJson(response.data);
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
