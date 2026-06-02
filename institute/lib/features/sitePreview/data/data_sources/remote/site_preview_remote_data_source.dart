import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/sitePreview/domain/use_cases/get_qrcode_generated_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../models/SiteDetailResponse.dart';

abstract class SitePreviewRemoteDataSource {
  Future<SiteDetailResponse> getTmoSiteDetail(int id);
  Future<List<int>> qrCodeGenerate(QRCodeGenerationParams param);
}

class SitePreviewRemoteDataSourceImpl implements SitePreviewRemoteDataSource {
  final Dio client;
  SitePreviewRemoteDataSourceImpl({required this.client});

  @override
  Future<SiteDetailResponse> getTmoSiteDetail(int id) async {
    try {
      final response = await client.get('/organization/tmo-site/$id');
      final authData = SiteDetailResponse.fromJson(response.data);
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
  Future<List<int>> qrCodeGenerate(QRCodeGenerationParams param)  async {
    try {
      client.options.headers[NeedAuth] = true;
      client.options.responseType = ResponseType.bytes;
      final response = await client.get('/organization/generate/qr',queryParameters: param.toJson());
      final authData = response.data;
      Directory? downloadsDir;
      if (Platform.isAndroid) {
        downloadsDir = Directory('/storage/emulated/0/Download');
        if (!await downloadsDir.exists()) {
          downloadsDir = await getExternalStorageDirectory();
        }
      } else {
        downloadsDir = await getApplicationSupportDirectory();
      }
      final savePath = "${downloadsDir!.path}/${param.siteId}_${param.sitePhotoId}.png";
      await File(savePath).writeAsBytes(Uint8List.fromList(authData) as List<int>);
      client.options.responseType= ResponseType.json;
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
