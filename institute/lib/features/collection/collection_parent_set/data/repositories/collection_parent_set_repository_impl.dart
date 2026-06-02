import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/CollectionParentSetListResponse.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/data/models/create_parent_set/CreateCollectionParentSetResponse.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/repositories/collection_parent_set_repository.dart';
import 'package:tmo_institution/features/collection/collection_parent_set/domain/use_cases/create_collection_parent_set_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_parent_set_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionParentSetListResponse> Function();
typedef _CreateParentSetDataSourceChooser
    = Future<CreateCollectionParentSetResponse> Function();

class CollectionParentSetRepositoryImpl
    implements CollectionParentSetRepository {
  final CollectionParentSetRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionParentSetRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionParentSetListResponse>> _authenticate(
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
  Future<Either<Failure, CollectionParentSetListResponse>>
      getCollectionParentSet(CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionParentSetList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionParentSetResponse>>
      createCollectionParentSet(CreateCollectionParentSetParams params) async {
    if (await networkInfo.isConnected) {
      return await _createParentSet(() {
        return remoteDataSource.createParentSet(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionParentSetResponse>> _createParentSet(
    _CreateParentSetDataSourceChooser getDataSource,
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
