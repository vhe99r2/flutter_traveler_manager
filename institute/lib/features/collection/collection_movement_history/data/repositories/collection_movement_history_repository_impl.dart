import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/CollectionMovementHistoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/data/models/create_movement_history/Create_movement_history_response.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/repositories/collection_movement_history_repository.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/create_collection_movement_history_usecase.dart';
import 'package:tmo_institution/features/collection/collection_movement_history/domain/use_cases/get_collection_collection_movement_history_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_movement_history_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionMovementHistoryResponse>
    Function();
typedef _CreateCollectionMovementHistoryDataSourceChooser
    = Future<CreateCollectionMovementHistoryResponse> Function();

class CollectionMovementHistoryRepositoryImpl
    implements CollectionMovementHistoryRepository {
  final CollectionMovementHistoryRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionMovementHistoryRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionMovementHistoryResponse>> _authenticate(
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
  Future<Either<Failure, CollectionMovementHistoryResponse>>
      getCollectionMovementHistory(
          GetCollectionMovementHistoryParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionMovementHistoryList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      createCollectionMovementHistory(
          CreateCollectionMovementHistoryParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCollectionMovementHistory(() {
        return remoteDataSource.creatCollectionMovementHistoryList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      _createCollectionMovementHistory(
    _CreateCollectionMovementHistoryDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      updateMovementHistory(
          CreateCollectionMovementHistoryParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateMovementHistoryData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      _updateSource(
    _CreateCollectionMovementHistoryDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      deleteMovementHistory(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteMovementHistory(() {
        return remoteDataSource.deleteMovementHistoryData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionMovementHistoryResponse>>
      _deleteMovementHistory(
    _CreateCollectionMovementHistoryDataSourceChooser getDataSource,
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
