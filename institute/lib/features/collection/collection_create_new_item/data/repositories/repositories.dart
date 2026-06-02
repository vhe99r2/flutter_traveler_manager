import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_create_new_item/domain/usecases/usecases.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/usecases/update_usecases.dart';
import '../models/collectionDetail/Collection_detail_response.dart';
import '../sources/sources.dart';

typedef _GetDataSourceChooser = Future<CollectionDetailResponse> Function();

class CollectionCreateNewItemRepositoryImpl
    implements CollectionCreateNewItemRepository {
  final CollectionCreateNewItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  CollectionCreateNewItemRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, CollectionDetailResponse>> onSubmit(
      CreateNewCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCollection(() {
        return remoteDataSource.createCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _createCollection(
    _GetDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, CollectionDetailResponse>> onUpdate(
      UpdateNewCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateCollection(() {
        return remoteDataSource.updateCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _updateCollection(
    _GetDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(
          "No internet connection. Please check your Wi-Fi or network and try again."));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _getCollectionDetail(
    _GetDataSourceChooser getDataSource,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        // localDataSource.saveUser(remoteResponse.user);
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
  Future<Either<Failure, CollectionDetailResponse>> onGetCollectionDetailId(
      int id) async {
    if (await networkInfo.isConnected) {
      return await _getCollectionDetail(() {
        return remoteDataSource.getCollectionDetail(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
