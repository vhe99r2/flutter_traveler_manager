import 'package:dio/dio.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/models/add_attachment_response.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/delete_attachment_usercases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/update_attachment_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

abstract class CollectionAttachmentRemoteDataSource {
  Future<AddAttachmentResponse> updateAttachment(
      AddAttachmentCollectionParams params);
  Future<SignupResponse> deletAttachment(
      DeleteAttachmentCollectionParams params);
}

class CollectionAttachmentRemoteDataSourceImpl
    implements CollectionAttachmentRemoteDataSource {
  final Dio client;
  CollectionAttachmentRemoteDataSourceImpl({required this.client});

  @override
  Future<AddAttachmentResponse> updateAttachment(
      AddAttachmentCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response = await client.post(
          '/organization/collection/${params.colleactionId}/add-attachments',
          data: passData);
      final responseData = AddAttachmentResponse.fromJson(response.data);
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
  Future<SignupResponse> deletAttachment(
      DeleteAttachmentCollectionParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(
          '/organization/collection/${params.colleactionId}/remove-attachments/${params.file.id}');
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
