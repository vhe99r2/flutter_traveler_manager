import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';
import '../../../../../core/constant/strings.dart'; // Import this for MediaType

abstract class SiteMessageRemoteDataSource {
  Future<CreateTmoSiteResponse> createSite(CreateSiteParams params);
  Future<CreateTmoSiteResponse> updateSite(CreateSiteParams params);
  Future<SiteCreateDetailResponse> getSiteCreateDetail(int id);
}

class SiteMessageRemoteDataSourceImpl implements SiteMessageRemoteDataSource {
  final Dio client;
  SiteMessageRemoteDataSourceImpl({required this.client});

  @override
  Future<CreateTmoSiteResponse> createSite(CreateSiteParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      print("language id  ${params.languageId}");

      final response = await client.post(EndPoints.createTmoSite, data: params.toJson(),queryParameters: params.currentLocationToJson());
      final responseData = CreateTmoSiteResponse.fromJson(response.data);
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
  Future<CreateTmoSiteResponse> updateSite(CreateSiteParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      print("language ----->${params.languageId}");
      print(" images ------${params.organizationCollectionImages?[0].imageLink}");
      final response = await client.patch(
          EndPoints.updateTmoSiteById(params.id ?? 0),
          data: params.toJson(),queryParameters: params.currentLocationToJson());
      final responseData = CreateTmoSiteResponse.fromJson(response.data);
      debugPrint(" ggg--- ${response.data.toString()}");
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure(errorMessage);
          case 401:
            throw ExceptionFailure(errorMessage);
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
  Future<SiteCreateDetailResponse> getSiteCreateDetail(int id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getTmoSiteById(id));
      final responseData = SiteCreateDetailResponse.fromJson(response.data);
      return responseData;
    } catch (e) {
      if (e is DioException) {
        var errorMessage = e.response?.data['message'] ?? 'Unknown error';
        switch (e.response?.statusCode) {
          case 404:
            throw ExceptionFailure('Resource not found: $errorMessage');
          case 401:
            throw ExceptionFailure('Unauthorized');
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
