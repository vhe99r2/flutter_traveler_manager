import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/ImageToVideoConvertReponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Generate_image_site_select_media_detail_response%20copy.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_detail_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/get_generate_image_video_usecases.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../models/OrganizationSiteVideosResponse.dart'; // Import this for MediaType

abstract class SiteSelectMediaRemoteDataSource {
  Future<GenerateImageSiteSelectMediaResponse> getGenerateImageSiteSelectMedia(
      CreateSiteSelectMediaParams params);
  Future<ImageToVideoConvertReponse> getGenerateImageVdeoSiteSelectMedia(
      GenerateImageVideoSelectMediaParams params);
  Future<OrganizationSiteImagesResponse> getSiteImages();
  Future<OrganizationSiteVideosResponse> getSiteVideos();
  Future<OrganizationSiteObjects> getSiteObjects();
  Future<SiteSelectMediaDetailResponse> getSiteSelectMediaDetail(int id);
}

class SiteSelectMediaRemoteDataSourceImpl
    implements SiteSelectMediaRemoteDataSource {
  final Dio client;
  SiteSelectMediaRemoteDataSourceImpl({required this.client});

  @override
  Future<GenerateImageSiteSelectMediaResponse> getGenerateImageSiteSelectMedia(
      CreateSiteSelectMediaParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.post(EndPoints.getGenerateImageTmoSite,
          data: params.toJson());
      final responseData =
          GenerateImageSiteSelectMediaResponse.fromJson(response.data);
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
  Future<ImageToVideoConvertReponse> getGenerateImageVdeoSiteSelectMedia(
      GenerateImageVideoSelectMediaParams params) async {
    try {
      client.options.headers[NeedAuth] = true;

      final response = await client.post(EndPoints.getGenerateImageVideoTmoSite,
          data: params.toJson());
      final responseData = ImageToVideoConvertReponse.fromJson(response.data);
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
  Future<OrganizationSiteImagesResponse> getSiteImages() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getImagesTmoSite);
      final responseData =
          OrganizationSiteImagesResponse.fromJson(response.data);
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
  Future<OrganizationSiteVideosResponse> getSiteVideos() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getVideosTmoSite);
      final responseData = OrganizationSiteVideosResponse.fromJson(response.data);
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
  Future<OrganizationSiteObjects> getSiteObjects() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getObjectsTmoSite);
      final responseData = OrganizationSiteObjects.fromJson(response.data);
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
  Future<SiteSelectMediaDetailResponse> getSiteSelectMediaDetail(int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collections/$id');
      final responseData =
          SiteSelectMediaDetailResponse.fromJson(response.data);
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
