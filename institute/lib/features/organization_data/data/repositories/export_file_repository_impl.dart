import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/organization_data/data/data_sources/export_data_remote_data_source.dart';
import 'package:tmo_institution/features/organization_data/data/models/ExportDataResponse.dart';
import 'package:tmo_institution/features/organization_data/domain/repositories/export_file_repository.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/add_in_out_method_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/download_file_usecase.dart';
import 'package:tmo_institution/features/organization_data/domain/use_cases/generate_file_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../models/Add_in_out_method_response.dart';

typedef _DataSourceChooser = Future<ExportDataResponse>
    Function();
typedef _DataSourceAddEditMethodChooser = Future<AddInOutMethodResponse>
Function();
typedef _DownloadDataSourceChooser
    = Future<String> Function();

class ExportFileRepositoryImpl
    implements ExportFileRepository {
  final ExportDataRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ExportFileRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, ExportDataResponse>> _authenticate(
    _DataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }




  Future<Either<Failure, String>> _downloadFile(
      _DownloadDataSourceChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  @override
  Future<Either<Failure, String>> downloadFile(DownloadParams params) async{
    if (await networkInfo.isConnected) {
      return await _downloadFile(() {
        return remoteDataSource.downloadFile(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, ExportDataResponse>> generateFile(GenerateFileParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.generateFile(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, AddInOutMethodResponse>> _addEditMethod(
      _DataSourceAddEditMethodChooser getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }


  @override
  Future<Either<Failure, AddInOutMethodResponse>> addINOutMethod(AddInOutMethodParams params) async{
    if (await networkInfo.isConnected) {
      return await _addEditMethod(() {
        return remoteDataSource.addInOutMethod(params);
      });
    } else {

      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, AddInOutMethodResponse>> editINOutMethod(AddInOutMethodParams params) async{
    if (await networkInfo.isConnected) {
      return await _addEditMethod(() {
        return remoteDataSource.editInOutMethod(params);
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, AddInOutMethodResponse>> deleteINOutMethod(int params) async{
    if (await networkInfo.isConnected) {
      return await _addEditMethod(() {
        return remoteDataSource.deleteInOutMethod(params);
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
