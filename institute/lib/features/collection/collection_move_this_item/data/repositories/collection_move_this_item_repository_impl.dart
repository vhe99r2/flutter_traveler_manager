import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/CollectionMoveThisItemResponse.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/data/models/create_move_this_item/Create_move_this_item_response.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/repositories/collection_move_this_item_repository.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_source_usecase.dart';
import 'package:tmo_institution/features/collection/collection_move_this_item/domain/use_cases/get_collection_collection_move_item_usecase.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/data/models/Source_entity_list_response.dart';
import 'package:tmo_institution/features/collection/source/collelction_source_entity/domain/use_cases/get_source_entity_list_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_movement_history_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionMoveThisItemResponse> Function();
typedef _SourceDataSourceChooser = Future<SourceEntityListResponse> Function();
typedef _CreateCollectionMoveThisItemDataSourceChooser
    = Future<CreateCollectionMoveThisItemResponse> Function();

class CollectionMoveThisItemRepositoryImpl
    implements CollectionMoveThisItemRepository {
  final CollectionMoveThisItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionMoveThisItemRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionMoveThisItemResponse>> _authenticate(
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
  Future<Either<Failure, CollectionMoveThisItemResponse>>
      getCollectionMoveThisItem(
          CollectionMoveThisItemStatusParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionMoveThisItemList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SourceEntityListResponse>>
      getCollectionMoveThisSourceList(SourceEntityListParams params) async {
    if (await networkInfo.isConnected) {
      return await _getCollectionMoveThisSourceList(() {
        return remoteDataSource.getCollectionMoveThisSourceList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SourceEntityListResponse>>
      _getCollectionMoveThisSourceList(
    _SourceDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>>
      updateMoveThisItem(
          CreateCollectionMoveThisItemParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateMoveThisItemData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionMoveThisItemResponse>> _updateSource(
    _CreateCollectionMoveThisItemDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionMoveThisItemResponse>>
      deleteMoveThisItem(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteMoveThisItem(() {
        return remoteDataSource.deleteMoveThisItemData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionMoveThisItemResponse>>
      _deleteMoveThisItem(
    _CreateCollectionMoveThisItemDataSourceChooser getDataSource,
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
