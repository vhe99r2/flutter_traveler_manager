import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/CollectionOwnerResponse.dart';
import 'package:tmo_institution/features/collection/collection_owner/data/models/create_owner/Create_owner_response.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/repositories/collection_owner_repository.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/create_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_owner_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionOwnerResponse> Function();
typedef _CreateCollectionOwnerDataSourceChooser
    = Future<CreateCollectionOwnerResponse> Function();

class CollectionOwnerRepositoryImpl implements CollectionOwnerRepository {
  final CollectionOwnerRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionOwnerRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionOwnerResponse>> _authenticate(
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
  Future<Either<Failure, CollectionOwnerResponse>> getCollectionOwner(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionOwnerList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionOwnerResponse>> createCollectionOwner(
      CreateCollectionOwnerParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCollectionOwner(() {
        return remoteDataSource.creatCollectionOwnerList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionOwnerResponse>> _createCollectionOwner(
    _CreateCollectionOwnerDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionOwnerResponse>> updateOwner(
      CreateCollectionOwnerParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateOwnerData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionOwnerResponse>> _updateSource(
    _CreateCollectionOwnerDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionOwnerResponse>> deleteOwner(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteOwner(() {
        return remoteDataSource.deleteOwnerData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionOwnerResponse>> _deleteOwner(
    _CreateCollectionOwnerDataSourceChooser getDataSource,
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
