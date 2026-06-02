import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_3D/data/models/Upload_three_d_response.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/upload_three_d_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';

abstract class CollectionThreeDimensionRemoteDataSource {
  Future<AddPhotoResponse> updatePhotos(AddPhotoCollectionParams params);
  Future<SignupResponse> deletePhotos(DeletePhotoCollectionParams params);
  Future<UploadThreeDResponse> uploadThreeD(UploadThreeDimensionParams params);
}

class CollectionThreeDimensionRemoteDataSourceImpl
    implements CollectionThreeDimensionRemoteDataSource {
  final Dio client;
  CollectionThreeDimensionRemoteDataSourceImpl({required this.client});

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

  @override
  Future<UploadThreeDResponse> uploadThreeD(UploadThreeDimensionParams params) async{
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response = await client.post(
          '/organization/upload3d',
          data: passData);
      final responseData = UploadThreeDResponse.fromJson(response.data);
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
