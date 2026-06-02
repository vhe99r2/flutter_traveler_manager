import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_Items_detail_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/usecases/usecases.dart';

import '../../../../../core/constant/strings.dart'; // Import this for MediaType

abstract class SiteMediaItemsRemoteDataSource {
  Future<SignupResponse> createSiteMediaItems(
      CreateSiteMediaItemsParams params);
  Future<SignupResponse> updateSiteMediaItems(
      UpdateSiteMediaItemsParams params);
  Future<SiteMediaItemsDetailResponse> getSiteMediaItemsDetail(int id);
  Future<SignupResponse> deleteTmoSitePhoto(int id);
}

class SiteMediaItemsRemoteDataSourceImpl
    implements SiteMediaItemsRemoteDataSource {
  final Dio client;
  SiteMediaItemsRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> createSiteMediaItems(
      CreateSiteMediaItemsParams params) async {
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
  Future<SignupResponse> updateSiteMediaItems(
      UpdateSiteMediaItemsParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();

      final response =
          await client.put('/organization/collection', data: passData);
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
  Future<SiteMediaItemsDetailResponse> getSiteMediaItemsDetail(int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections/$id');
      final responseData = SiteMediaItemsDetailResponse.fromJson(response.data);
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
  Future<SignupResponse> deleteTmoSitePhoto(int id) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(EndPoints.deleteTmoSitePhoto(id));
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
