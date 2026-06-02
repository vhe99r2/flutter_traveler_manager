import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/data_sources/remote/source_contact_entity_remote_data_source.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/Source_contact_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/Create_source_contact_entity_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/data/models/createContactEntity/update_source_contact_entity_respose.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/repositories/source_contact_entity_repository.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/create_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/delete_source_contact_entity_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_contact_entity_type/domain/use_cases/get_source_contact_entity_list_usecase.dart';
import '../../../../../../core/constant/strings.dart';
import '../../../../../../core/error/failures.dart';
import '../../../../../../core/network/network_info.dart';

typedef _DataSourceContactEntityChooser
    = Future<SourceContactEntityListResponse> Function();
typedef _CreateDataSourceContactEntityChooser
    = Future<CreateSourceContactEntityResponse> Function();
typedef _UpdateDataSourceContactEntityChooser
    = Future<UpdateSourceContactEntityResponse> Function();

class SourceContactEntityRepositoryImpl
    implements SourceContactEntityRepository {
  final SourceContactEntityRemoteDataSourceContactEntity
      remoteDataSourceContactEntity;
  final NetworkInfo networkInfo;

  SourceContactEntityRepositoryImpl({
    required this.remoteDataSourceContactEntity,
    required this.networkInfo,
  });

  Future<Either<Failure, SourceContactEntityListResponse>> _authenticate(
    _DataSourceContactEntityChooser getDataSourceContactEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContactEntity();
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
  Future<Either<Failure, SourceContactEntityListResponse>>
      getSourceContactEntityList(SourceContactEntityListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSourceContactEntity.getSourceContactEntityList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceContactEntityResponse>>
      _createSourceContactEntity(
    _CreateDataSourceContactEntityChooser getDataSourceContactEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContactEntity();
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
  Future<Either<Failure, CreateSourceContactEntityResponse>>
      createSourceContactEntity(CreateSourceContactEntityParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSourceContactEntity(() {
        return remoteDataSourceContactEntity
            .createSourceContactEntityData(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, UpdateSourceContactEntityResponse>>
      updateSourceContactEntity(
          CreateSourceContactEntityParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSourceContactEntity(() {
        return remoteDataSourceContactEntity.updateSourceContactEntityData(
            params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UpdateSourceContactEntityResponse>>
      _updateSourceContactEntity(
    _UpdateDataSourceContactEntityChooser getDataSourceContactEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContactEntity();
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
  Future<Either<Failure, CreateSourceContactEntityResponse>>
      deleteSourceContactEntity(DeleteSourceContactEntityParams params) async {
    if (await networkInfo.isConnected) {
      return await _deleteSourceContactEntity(() {
        return remoteDataSourceContactEntity
            .deleteSourceContactEntityData(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSourceContactEntityResponse>>
      _deleteSourceContactEntity(
    _CreateDataSourceContactEntityChooser getDataSourceContactEntity,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSourceContactEntity();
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
