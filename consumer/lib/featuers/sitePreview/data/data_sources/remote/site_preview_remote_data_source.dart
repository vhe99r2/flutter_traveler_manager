import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/featuers/sitePreview/data/models/ReportContentResponse.dart';
import 'package:tmo/featuers/sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';
import 'package:tmo/featuers/sitePreview/domain/use_cases/submit_report_content_usecase.dart';

import '../../../../../core/constant/strings.dart';
import '../../../domain/use_cases/site_preview_usecase.dart';
import '../../models/RatingResponse.dart';
import '../../models/SiteDetailResponse.dart';


abstract class SitePreviewRemoteDataSource {
  Future<SiteDetailResponse> getTmoSiteDetail(SitePreviewParams id);
  Future<AddFavouriteResponse> addToFavourite(int id);
  Future<AddFavouriteResponse> removeFormFavourite(int id);
  Future<AddFavouriteResponse> visitedSite(int id);
  Future<AddFavouriteResponse> addToSavePhoto(int photoId);
  Future<RatingResponse> submitRating(int siteId, int rating, {String? comments});
  Future<ReportContentResponse> submitReportContent(SubmitReportContentParams param);
}

//

class SitePreviewRemoteDataSourceImpl implements SitePreviewRemoteDataSource {
  final Dio client;
  SitePreviewRemoteDataSourceImpl({required this.client});

  @override
  Future<SiteDetailResponse> getTmoSiteDetail(SitePreviewParams id) async{
    try{

      final response =
          await client.get('/user/tmo-site/${id.siteId}/${id.ticketId}');
      final authData=SiteDetailResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<AddFavouriteResponse> addToFavourite(int id) async {
    try{
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/user/tmo/favourite',data: {"tmoSiteId":id});
      final authData=AddFavouriteResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<AddFavouriteResponse> removeFormFavourite(int id) async{
    try{
      client.options.headers[NeedAuth] = true;
      final response =
          await client.delete('/user/tmo/favourite',data: {"organization_tmo_site_id":id});
      final authData=AddFavouriteResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<AddFavouriteResponse> visitedSite(int id) async {
    try{
      client.options.headers[NeedAuth] = true;
      final response =
      await client.post('/user/tmo/visited',data: {"siteId":id});
      final authData=AddFavouriteResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<AddFavouriteResponse> addToSavePhoto(int photoId) async{
    try{
      client.options.headers[NeedAuth] = true;
      final response =
          await client.post('/user/tmo/save-photo',data: {"photoId":photoId});
      final authData=AddFavouriteResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<RatingResponse> submitRating(int siteId, int rating, {String? comments}) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(
        '/rating',
        data: {
          'organization_tmo_site_id': siteId.toInt(),
          'rating': rating.toDouble(),
          if (comments != null) 'comments': comments,
        },
      );

      final ratingData = RatingResponse.fromJson(response.data);
      return ratingData;
    } catch (e) {
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
  Future<ReportContentResponse> submitReportContent(SubmitReportContentParams param) async{
    try{
      client.options.headers[NeedAuth] = true;
      final response =
      await client.post('/user/reported-content',data: param.toJson());
      final authData=ReportContentResponse.fromJson(response.data);
      return authData;
    }catch(e){
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          var errorMessage = e.response?.data['message'];
          throw ExceptionFailure(errorMessage);
        } else if (e.response?.statusCode == 401) {
          var errorMessage = e.response?.data['message'];
          throw AuthenticationFailure(errorMessage);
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
