import 'package:dio/dio.dart';
import 'package:tmo/core/constant/strings.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/network/end_points.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerData.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/QRCodeScanner/QRCodeScannerResponse.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/add_qr_code_scanner_response.dart';
import 'package:tmo/featuers/qr_code_scanner/data/models/sitePhotoData/SitePhotoDetailResponse.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_site_photo_detail_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/get_qr_code_scanner_usecases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/remove_qr_code_scanner_usercases.dart';
import 'package:tmo/featuers/qr_code_scanner/domain/usecases/update_qr_code_scanner_usecases.dart';

import '../../../sitePreview/data/models/SiteDetailResponse.dart';

abstract class QRCodeScannerRemoteDataSource {
  Future<AddQRCodeScannerResponse> updateQRCodeScanner(
      AddQRCodeScannerParams params);
  Future<QRCodeScannerData> removeQRCodeScanner(
      RemoveQRCodeScannerParams params);
  Future<QRCodeScannerResponse> getQRCodeScanner(GetQRCodeScannerParam params);
  Future<SiteDetailResponse> getSitePhotoDetail(GetSitePhotoParam params);
}

class QRCodeScannerRemoteDataSourceImpl
    implements QRCodeScannerRemoteDataSource {
  final Dio client;
  QRCodeScannerRemoteDataSourceImpl({required this.client});

  @override
  Future<AddQRCodeScannerResponse> updateQRCodeScanner(
      AddQRCodeScannerParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      FormData passData = await params.toFormData();
      print("${passData.files.first.value.contentType}  ${passData}");
      final response = await client.post(
          '/organization/${params.colleactionId}/add-QRCodeScanners',
          data: passData);
      final responseData = AddQRCodeScannerResponse.fromJson(response.data);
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
  Future<QRCodeScannerData> removeQRCodeScanner(
      RemoveQRCodeScannerParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response =
          await client.delete('/user/remove-connection/${params.connectionId}');
      final responseData = QRCodeScannerResponse.fromJson(response.data);
      return responseData.data!;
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
  Future<QRCodeScannerResponse> getQRCodeScanner(
      GetQRCodeScannerParam params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getTravelerConnections,
          queryParameters: params.toJson());
      final responseData = QRCodeScannerResponse.fromJson(response.data);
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
  Future<SiteDetailResponse> getSitePhotoDetail(GetSitePhotoParam params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get("/user/qr",
          queryParameters: params.toJson());
      final responseData = SiteDetailResponse.fromJson(response.data);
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
