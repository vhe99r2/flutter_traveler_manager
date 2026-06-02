import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/data_sources/remote/source_entity_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/Create_source_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/createSourceEntity/update_source_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/repositories/source_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/create_source_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';

import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/network/network_info.dart';

typedef _DataSourceEntityChooser = Future<SourceEntityListResponse> Function();
typedef _CreateDataSourceEntityChooser = Future<CreateSourceEntityResponse>
    Function();
typedef _UpdateDataSourceEntityChooser = Future<UpdateSourceEntityResponse>
    Function();

class SourceEntityRepositoryImpl implements SourceEntityRepository {
  final SourceEntityRemoteDataSourceEntity remoteDataSourceEntity;
  final NetworkInfo networkInfo;

  SourceEntityRepositoryImpl({
    required this.remoteDataSourceEntity,
    required this.networkInfo,
  });

  Future<Either<Failure, SourceEntityListResponse>> _authenticate(
    _DataSourceEntityChooser getDataSourceEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceEntity();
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
  Future<Either<Failure, SourceEntityListResponse>> getSourceEntityList(
      SourceEntityListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSourceEntity.getSourceEntityList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceEntityResponse>> _createSourceEntity(
    _CreateDataSourceEntityChooser getDataSourceEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceEntity();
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
  Future<Either<Failure, CreateSourceEntityResponse>> createSourceEntity(
      CreateSourceEntityParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSourceEntity(() {
        return remoteDataSourceEntity.createSourceEntityData(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateSourceEntityResponse>> updateSourceEntity(
      CreateSourceEntityParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSourceEntity(() {
        return remoteDataSourceEntity.updateSourceEntityData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UpdateSourceEntityResponse>> _updateSourceEntity(
    _UpdateDataSourceEntityChooser getDataSourceEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceEntity();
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
  Future<Either<Failure, CreateSourceEntityResponse>> deleteSourceEntity(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteSourceEntity(() {
        return remoteDataSourceEntity.deleteSourceEntityData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceEntityResponse>> _deleteSourceEntity(
    _CreateDataSourceEntityChooser getDataSourceEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceEntity();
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
