import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';

abstract class CollectionThreeDimensionDetailRemoteDataSource {
  Future<AddPhotoResponse> updatePhotos(AddPhotoCollectionParams params);
  Future<SignupResponse> deletePhotos(DeletePhotoCollectionParams params);
}

class CollectionThreeDimensionDetailRemoteDataSourceImpl
    implements CollectionThreeDimensionDetailRemoteDataSource {
  final Dio client;
  CollectionThreeDimensionDetailRemoteDataSourceImpl({required this.client});

  @override
  Future<AddPhotoResponse> updatePhotos(AddPhotoCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response = await client.post(
          '/organization/collection/${params.colleactionId}/add-photos',
          data: passData);
      final responseData = AddPhotoResponse.fromJson(response.data);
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
  Future<SignupResponse> deletePhotos(
      DeletePhotoCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(
          '/organization/collection/${params.colleactionId}/object3d/${params.file.id}');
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
}
