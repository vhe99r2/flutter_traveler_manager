import 'package:dio/dio.dart';
import 'package:geolocator/geolocator.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/exceptions.dart';

import '../../../../../core/error/failures.dart';
import '../../../../explore/domain/use_cases/get_Site_preview_encripted_id_usecase.dart';
import '../../models/site_preview_response.dart';


abstract class SitePreviewDeepLinkingRemoteDataSource {
  Future<SitePreviewResponse> getSitePreview(int siteId);
  Future<SitePreviewResponse> getSitePreviewEncripted(SitePreviewEncriptedParams siteId);
}

class SitePreviewDeepLinkingRemoteDataSourceImpl implements SitePreviewDeepLinkingRemoteDataSource {
  final Dio client;

  SitePreviewDeepLinkingRemoteDataSourceImpl({required this.client});

  @override
  Future<SitePreviewResponse> getSitePreview(int siteId) async {
    try {
      if(await Geolocator.isLocationServiceEnabled()){
        final position = await Geolocator.getCurrentPosition();
      
      
      final response = await client.post(

        '/common/site-preview/$siteId',
        queryParameters: {'id': siteId},
        data: {
          'latitude': position.latitude,
          'longitude': position.longitude,
        },
        options: Options(headers: {NeedAuth: true}),
      );

      print('[SitePreviewRemoteDataSource] Response status: ${response.statusCode}');
      print('[SitePreviewRemoteDataSource] Response data: ${response.data}');
      if (response.data['data']['items'].isEmpty) {
        throw ExceptionFailure('No site found with ID: $siteId');
      }
      return SitePreviewResponse.fromJson(response.data);
      }else{
        print('Location service is disabled');
        throw ExceptionFailure('Location service is disabled');
      }
    } on DioException catch (e) {
      print('[SitePreviewRemoteDataSource] DioException: ${e.message}');
      print('[SitePreviewRemoteDataSource] Response: ${e.response?.data}');
      print('[SitePreviewRemoteDataSource] Status code: ${e.response?.statusCode}');

      if (e.response?.statusCode == 401) {
        final errorMessage = e.response?.data['message'] ?? 'Unauthorized';
        throw ExceptionFailure(errorMessage);
      } else if (e.response?.statusCode == 404) {
        final errorMessage = e.response?.data['message'] ?? 'Not Found';
        throw ExceptionFailure(errorMessage);
      } else {
        final errorMessage = e.response?.data['message'] ?? e.message ?? 'Something went wrong';
        throw ServerFailure(errorMessage);
      }
    } catch (e) {
      print('Exception: $e');
      throw ExceptionFailure(e.toString());
    }
  }

  @override
  Future<SitePreviewResponse> getSitePreviewEncripted(SitePreviewEncriptedParams params) async{
    try {
      if(await Geolocator.isLocationServiceEnabled()){
    final position = await Geolocator.getCurrentPosition();
     final siteId = params.siteId;
    final source = params.source;
    final ticketType = params.userType;
    final ticketId = params.ticketId;

    print("encrypted siteId: ${params.toJson()}");
    final response = await client.post(
    '/common/preview-site/$siteId/$ticketId/$source/$ticketType',
    queryParameters: {'id': siteId},
    data: {
    'latitude': position.latitude,
    'longitude': position.longitude,
    },
    options: Options(headers: {NeedAuth: true}),
    );

    print('[SitePreviewRemoteDataSource] Response status: ${response.statusCode}');
    print('[SitePreviewRemoteDataSource] Response data: ${response.data}');
    if (response.data['data']['items'].isEmpty) {
    throw ExceptionFailure('No site found with ID: $siteId');
    }
    return SitePreviewResponse.fromJson(response.data);
    }else{
    print('Location service is disabled');
    throw ExceptionFailure('Location service is disabled');
    }
    } on DioException catch (e) {
    print('[SitePreviewRemoteDataSource] DioException: ${e.message}');
    print('[SitePreviewRemoteDataSource] Response: ${e.response?.data}');
    print('[SitePreviewRemoteDataSource] Status code: ${e.response?.statusCode}');

    if (e.response?.statusCode == 401) {
    final errorMessage = e.response?.data['message'] ?? 'Unauthorized';
    throw ExceptionFailure(errorMessage);
    } else if (e.response?.statusCode == 404) {
    final errorMessage = e.response?.data['message'] ?? 'Not Found';
    throw ExceptionFailure(errorMessage);
    } else if(e.response?.statusCode==400){
    final errorMessage = e.response?.data['message'] ?? e.message ?? 'Something went wrong';
    throw ExceptionFailure(errorMessage);
    }else{
      final errorMessage = e.response?.data['message'] ?? e.message ?? 'Something went wrong';
      throw ServerFailure(errorMessage);
    }
    } catch (e) {
    print('Exception: $e');
    throw ExceptionFailure(e.toString());
    }
  }
}