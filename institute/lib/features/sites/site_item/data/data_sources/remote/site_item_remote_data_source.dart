import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteResponse.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class SiteItemRemoteDataSource {
  Future<TmoSiteResponse> getSiteList(SiteListParams params);

  Future<SignupResponse> deleteSiteItem(String id);
  Future<SignupResponse> createDuplicateSite(String id);
}

class SiteItemRemoteDataSourceImpl implements SiteItemRemoteDataSource {
  final Dio client;
  SiteItemRemoteDataSourceImpl({required this.client});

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
  Future<SignupResponse> deleteSiteItem(String id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete('/organization/tmo-site/$id');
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
  Future<SignupResponse> createDuplicateSite(String id) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/organization/tmo-site-duplicate/$id');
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
}
