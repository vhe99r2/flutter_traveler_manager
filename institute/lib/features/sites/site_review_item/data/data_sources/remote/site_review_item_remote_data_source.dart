import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteResponse.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../../models/site_publish_request.dart';

abstract class SiteReviewItemRemoteDataSource {
  Future<TmoSiteResponse> getSiteList(SiteListParams params);
  Future<SignupResponse> deleteSiteReviewItem(String id);
  Future<SignupResponse> updateSiteStatusSiteReviewItem(String id,SitePublishRequest request);
}

class SiteReviewItemRemoteDataSourceImpl
    implements SiteReviewItemRemoteDataSource {
  final Dio client;
  SiteReviewItemRemoteDataSourceImpl({required this.client});

  @override
  Future<TmoSiteResponse> getSiteList(SiteListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/Sites',
          queryParameters: params.toJson());
      final authData = TmoSiteResponse.fromJson(response.data);
      return authData;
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
  Future<SignupResponse> deleteSiteReviewItem(String id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete('/organization/$id/Site');
      final authData = SignupResponse.fromJson(response.data);
      return authData;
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
  Future<SignupResponse> updateSiteStatusSiteReviewItem(String id,SitePublishRequest request) async {
    try {
      client.options.headers[NeedAuth] = true;
      // final response = await client.patch('/organization/tmo-site/status/$id/$status');
      final response = await client.patch('/organization/tmo-site/status/$id',
      data: request.toJson(),
      options: Options(
        contentType: 'application/json',
      )
      );
      return SignupResponse.fromJson(response.data);
      // final authData = SignupResponse.fromJson(response.data);
      // return authData;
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
}
