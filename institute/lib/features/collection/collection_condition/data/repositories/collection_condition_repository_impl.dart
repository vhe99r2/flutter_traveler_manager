import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/CollectionConditionListResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/data/models/create_condition/CreateCollectionConditionResponse.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/repositories/collection_condition_repository.dart';
import 'package:tmo_institution/features/collection/collection_condition/domain/use_cases/create_collection_condition_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_condition_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionConditionListResponse> Function();
typedef _CreateConditionDataSourceChooser
    = Future<CreateCollectionConditionResponse> Function();
typedef _UpdateConditionDataSourceChooser
    = Future<CreateCollectionConditionResponse> Function();

class CollectionConditionRepositoryImpl
    implements CollectionConditionRepository {
  final CollectionConditionRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionConditionRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionConditionListResponse>> _authenticate(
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
  Future<Either<Failure, CollectionConditionListResponse>>
      getCollectionCondition(CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionConditionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionConditionResponse>>
      createCollectionCondition(CreateCollectionConditionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCondition(() {
        return remoteDataSource.createCondition(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionConditionResponse>> _createCondition(
    _CreateConditionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionConditionResponse>> updateCondition(
      UpdateCollectionConditionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateCondition(() {
        return remoteDataSource.updateConditionData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionConditionResponse>> _updateCondition(
    _UpdateConditionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionConditionResponse>> deleteCondition(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteCondition(() {
        return remoteDataSource.deleteConditionData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionConditionResponse>> _deleteCondition(
    _CreateConditionDataSourceChooser getDataSource,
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
