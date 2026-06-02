import 'package:dio/dio.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/saved_item/data/models/SavePhotoResponse.dart';
import '../../../../core/error/failures.dart';
import '../../domain/use_cases/get_save_photo_usecase.dart';

abstract class SavePhotoRemoteDataSource {
  Future<SavePhotoResponse> getSavePhoto(GetSavePhotoParams params);
}

class SavePhotoRemoteDataSourceImpl implements SavePhotoRemoteDataSource {
  final Dio _dio;

  SavePhotoRemoteDataSourceImpl(this._dio);

  @override
  Future<SavePhotoResponse> getSavePhoto(GetSavePhotoParams params) async {
    try {
      final response = await _dio.get(
        EndPoints.getSavePhoto,
        queryParameters: params.toJson(),
      );

        return   SavePhotoResponse.fromJson(response.data);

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
