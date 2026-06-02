import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/data_sources/remote/source_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/data/models/createSource/update_source_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/repositories/source_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/create_source_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source/domain/use_cases/get_source_list_usecase.dart';

import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/network/network_info.dart';
import '../models/Source_list_response.dart';
import '../models/createSource/Create_source_response.dart';

typedef _DataSourceChooser = Future<SourceListResponse> Function();
typedef _CreateDataSourceChooser = Future<CreateSourceResponse> Function();
typedef _UpdateDataSourceChooser = Future<UpdateSourceResponse> Function();

class SourceRepositoryImpl implements SourceRepository {
  final SourceRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SourceRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, SourceListResponse>> _authenticate(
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

  @override
  Future<Either<Failure, SourceListResponse>> getSourceList(
      SourceListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getSourceList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceResponse>> _createSource(
    _CreateDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateSourceResponse>> createSource(
      CreateSourceParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSource(() {
        return remoteDataSource.createSourceData(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateSourceResponse>> updateSource(
      CreateSourceParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateSourceData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UpdateSourceResponse>> _updateSource(
    _UpdateDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateSourceResponse>> deleteSource(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteSource(() {
        return remoteDataSource.deleteSourceData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceResponse>> _deleteSource(
    _CreateDataSourceChooser getDataSource,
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
}
