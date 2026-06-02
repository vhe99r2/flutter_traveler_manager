import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CollectionBarcodeListResponse.dart';
import 'package:tmo_institution/features/collection/collection_barcode/data/models/CreateBarcodeResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../../core/constant/strings.dart';

abstract class CollectionBarcodeRemoteDataSource {
  Future<CollectionBarcodeListResponse> getCollectionBarcodeList(
      CollectionCommonListParams params);
  Future<CreateBarcodeResponse> createBarcode();
}

class CollectionBarcodeRemoteDataSourceImpl
    implements CollectionBarcodeRemoteDataSource {
  final Dio client;
  CollectionBarcodeRemoteDataSourceImpl({required this.client});

  @override
  Future<CollectionBarcodeListResponse> getCollectionBarcodeList(
      CollectionCommonListParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get(EndPoints.getBarcodeCollection);
      final authData = CollectionBarcodeListResponse.fromJson(response.data);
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
  Future<CreateBarcodeResponse> createBarcode() async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.get('/organization/collection/barcode');
      final authData = CreateBarcodeResponse.fromJson(response.data);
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
