import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_set_of_items.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../domain/usecases/update_usecases.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';
import '../models/collectionDetail/Collection_detail_response.dart'; // Import this for MediaType

abstract class CollectionViewRemoteDataSource {
  Future<SignupResponse> createCollection(CreateCollectionParams params);
  Future<CollectionDetailResponse> updateCollection(UpdateCollectionParams params);
  Future<CollectionDetailResponse> createChildCollection(
      CreateCollectionParams params);
  Future<CollectionDetailResponse> updateChildCollection(
      UpdateCollectionParams params);
  Future<AddPhotoResponse> updatePhotos(AddPhotoCollectionParams params);
  Future<CollectionDetailResponse> getCollectionDetail(int id);
  Future<SignupResponse> deletePhotos(DeletePhotoCollectionParams params);
  Future<SignupResponse> deleteSetOfItemsPhotos(DeleteSetOfItemsPhotoParams params);
  Future<SignupResponse> addThumbnail(AddThumbnailCollectionParams params);
}

class CollectionViewRemoteDataSourceImpl
    implements CollectionViewRemoteDataSource {
  final Dio client;
  CollectionViewRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> createCollection(CreateCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print(
          "${passData.files.first.value.contentType}  ${params.object3dFileLink}");
      final response =
          await client.post(EndPoints.createCollection, data: passData);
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
  Future<CollectionDetailResponse> updateCollection(UpdateCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("File delete id${params.toJson()}");
      print(params.object3dFileLink);
      print("file -- ${params.files.length}");
      print(" name --${params.name}   weight--> ${params.collectionHeight}");
      final response = await client.put(EndPoints.updatCollection(updateId: params.id), data: passData);
      final responseData = CollectionDetailResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';

        if(e.type == DioErrorType.connectionTimeout){
          errorMessage="Connection  Timeout Exception";
        }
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
  Future<AddPhotoResponse> updatePhotos(AddPhotoCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response = await client.post(
          EndPoints.collectionUpdatePhotos(updateId: params.colleactionId),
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
  Future<CollectionDetailResponse> createChildCollection(
      CreateCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print(
          "${passData.files.first.value.contentType}  ${params.object3dFileLink}");
      final response =
          await client.post(EndPoints.createChildCollection, data: passData);
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
  Future<CollectionDetailResponse> updateChildCollection(
      UpdateCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print(" name --${params.name}   weight--> ${params.weightUnit}");


      final response =
          await client.put(EndPoints.updatChildCollection, data: passData);
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
          '/organization/collection/${params.colleactionId}/delete-photo/${params.file.id}');
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['error'] ?? 'Unknown error';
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
  Future<SignupResponse> deleteSetOfItemsPhotos(
      DeleteSetOfItemsPhotoParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(
          EndPoints.deleteSetOfItemsPhoto(
              collectionId: params.collectionId, photoId: (params.file.id ?? 0).toInt()));
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['error'] ?? 'Unknown error';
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
  Future<CollectionDetailResponse> getCollectionDetail(int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections/$id');
      final responseData = CollectionDetailResponse.fromJson(response.data);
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
  Future<SignupResponse> addThumbnail(AddThumbnailCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();

      final response = await client.post(
        '/organization/collection/${params.collectionId}/add-thumbnail',
        data: passData,
      );
print(response);

      final responseData = SignupResponse.fromJson(response.data);
      print(responseData.toString());
      print(responseData.toString());
      print(responseData);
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
