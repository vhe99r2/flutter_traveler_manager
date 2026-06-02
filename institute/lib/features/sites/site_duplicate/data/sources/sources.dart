import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_duplicate/data/models/site_message/create_tmo_site_response.dart';
import '../../../../../core/constant/strings.dart';
import '../models/create_duplicate_tmo_site_response.dart';
import '../models/language/language_response.dart'; // Import this for MediaType

abstract class SiteDuplicateRemoteDataSource {
  Future<CreateDuplicateTmoSiteResponse> createSite(
      CreateDuplicateSiteParams params);
  Future<CreateTmoSiteDuplicateResponse> updateSite(
      CreateDuplicateSiteParams params);
  Future<LanguageResponse> getLanguagesDetail();
}

class SiteDuplicateRemoteDataSourceImpl
    implements SiteDuplicateRemoteDataSource {
  final Dio client;
  SiteDuplicateRemoteDataSourceImpl({required this.client});

  @override
  Future<CreateDuplicateTmoSiteResponse> createSite(
      CreateDuplicateSiteParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      print("request  ${params.toJson()}");
      final response = await client.post(EndPoints.createDuplicateTmoSite, data: params.toJson());
      final responseData = CreateDuplicateTmoSiteResponse.fromJson(response.data);
      return responseData;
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
  Future<CreateTmoSiteDuplicateResponse> updateSite(
      CreateDuplicateSiteParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      print(params.toJson().toString());
      final response = await client.patch(EndPoints.updateTmoSiteById(0),
          data: params.toJson());
      final responseData =
          CreateTmoSiteDuplicateResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorDuplicate = e.response?.data['Duplicate'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure(errorDuplicate);
          case 401:
            throw ExceptionFailure(errorDuplicate);
          case 400:
            throw ExceptionFailure(errorDuplicate);
          default:
            throw ExceptionFailure(errorDuplicate);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }

  @override
  Future<LanguageResponse> getLanguagesDetail() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.languages);
      final responseData = LanguageResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorDuplicate = e.response?.data['Duplicate'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorDuplicate');
          case 401:
            throw ExceptionFailure('Unauthorized');
          case 400:
            throw ExceptionFailure(errorDuplicate);
          default:
            throw ExceptionFailure(errorDuplicate);
        }
      } else {
        throw ServerFailure('An unknown error occurred');
      }
    }
  }
}
