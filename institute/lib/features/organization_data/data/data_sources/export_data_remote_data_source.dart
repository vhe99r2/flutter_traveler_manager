import 'dart:async';

import 'package:dio/dio.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/network/end_points.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/add_in_out_method_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../models/Add_in_out_method_response.dart';

abstract class ExportDataRemoteDataSource {
  Future<ExportDataResponse> generateFile(GenerateFileParams params);
  Future<String> downloadFile(DownloadParams params);
  Future<AddInOutMethodResponse> addInOutMethod(AddInOutMethodParams params);
  Future<AddInOutMethodResponse> editInOutMethod(AddInOutMethodParams params);
  Future<AddInOutMethodResponse> deleteInOutMethod(int params);
}

class ExportDataRemoteDataSourceImpl implements ExportDataRemoteDataSource {
  final Dio client;
  ExportDataRemoteDataSourceImpl({required this.client});

  @override
  Future<ExportDataResponse> generateFile(GenerateFileParams params) async {
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post("/organization/export-tmo-sites",
          data: params.toJson());
      final authData = ExportDataResponse.fromJson(response.data);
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
  Future<String> downloadFile(DownloadParams param) async {
    client.options.headers[NeedAuth] = false;
    print("path--> ${param.toJson()}");
    try {
      await client.download(
        param.url!,
        param.savePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print(
                'Download progress: ${(received / total * 100).toStringAsFixed(0)}%');
          }
        },
      );
      return "Downloaded";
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
  Future<AddInOutMethodResponse> addInOutMethod(AddInOutMethodParams params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.post(EndPoints.AddMoveItem,
          data: params.toJson());
      final authData = AddInOutMethodResponse.fromJson(response.data);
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
  Future<AddInOutMethodResponse> editInOutMethod(AddInOutMethodParams params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.patch(EndPoints.editMoveItem(params.id!),
          data: params.toJson());
      final authData = AddInOutMethodResponse.fromJson(response.data);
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
  Future<AddInOutMethodResponse> deleteInOutMethod(int params) async{
    try {
      client.options.headers[NeedAuth] = true;
      final response = await client.delete(EndPoints.editMoveItem(params));
      final authData = AddInOutMethodResponse.fromJson(response.data);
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
