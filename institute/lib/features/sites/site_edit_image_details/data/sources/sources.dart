import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_detail_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart'; // Import this for MediaType

abstract class SiteEditImageDetailsRemoteDataSource {
  Future<SignupResponse> editImageDetailsSiteEditImageDetails(
      EditImageDetailsSiteEditImageDetailsParams params);
  Future<SignupResponse> updateSiteEditImageDetails(
      UpdateSiteEditImageDetailsParams params);
  Future<SiteEditImageDetailsDetailResponse> getSiteEditImageDetailsDetail(
      int id);
}

class SiteEditImageDetailsRemoteDataSourceImpl
    implements SiteEditImageDetailsRemoteDataSource {
  final Dio client;
  SiteEditImageDetailsRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> editImageDetailsSiteEditImageDetails(
      EditImageDetailsSiteEditImageDetailsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  $passData");
      final response =
          await client.post('/organization/collection', data: passData);
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorEditImageDetails =
            e.response?.data['EditImageDetails'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure(
                'Resource not found: $errorEditImageDetails');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorEditImageDetails');
          case 400:
            throw ExceptionFailure(errorEditImageDetails);
          default:
            throw ExceptionFailure(errorEditImageDetails);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<SignupResponse> updateSiteEditImageDetails(
      UpdateSiteEditImageDetailsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();

      final response =
          await client.put('/organization//collection', data: passData);
      final responseData = SignupResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorEditImageDetails =
            e.response?.data['EditImageDetails'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure(
                'Resource not found: $errorEditImageDetails');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorEditImageDetails');
          case 400:
            throw ExceptionFailure(errorEditImageDetails);
          default:
            throw ExceptionFailure(errorEditImageDetails);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<SiteEditImageDetailsDetailResponse> getSiteEditImageDetailsDetail(
      int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections/$id');
      final responseData =
          SiteEditImageDetailsDetailResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorEditImageDetails =
            e.response?.data['EditImageDetails'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure(
                'Resource not found: $errorEditImageDetails');
          case 401:
            throw ExceptionFailure('Unauthorized: $errorEditImageDetails');
          case 400:
            throw ExceptionFailure(errorEditImageDetails);
          default:
            throw ExceptionFailure(errorEditImageDetails);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
}
