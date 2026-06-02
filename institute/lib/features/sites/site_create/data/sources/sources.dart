import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/check_name/CheckSiteNameResponse.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/update_usecases.dart';
import 'package:tmo_institution/features/sites/site_create/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../domain/usecases/get_site_name_avaiablity_usecases.dart';
// import '../models/region_level/Region_level_response.dart';
import '../models/region_level/region_level_response.dart'; // Import this for MediaType

abstract class SiteCreateRemoteDataSource {
  Future<SignupResponse> createSiteCreate(CreateSiteCreateParams params);
  Future<SignupResponse> updateSiteCreate(UpdateSiteCreateParams params);
  Future<SiteCreateDetailResponse> getSiteCreateDetail(int id);
  Future<CheckSiteNameResponse> checkSiteName(CheckSiteNameParams params);
  Future<RegionLevelResponse> getRegionLevel();
}

class SiteCreateRemoteDataSourceImpl implements SiteCreateRemoteDataSource {
  final Dio client;
  SiteCreateRemoteDataSourceImpl({required this.client});

  @override
  Future<SignupResponse> createSiteCreate(CreateSiteCreateParams params) async {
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
  Future<SignupResponse> updateSiteCreate(UpdateSiteCreateParams params) async {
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
  Future<CheckSiteNameResponse> checkSiteName(
      CheckSiteNameParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.checkSiteNameAvailable,
          data: params.toJson());
      final responseData = CheckSiteNameResponse.fromJson(response.data);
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
  Future<RegionLevelResponse> getRegionLevel() async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.regionLevel,);
      final responseData = RegionLevelResponse.fromJson(response.data);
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
