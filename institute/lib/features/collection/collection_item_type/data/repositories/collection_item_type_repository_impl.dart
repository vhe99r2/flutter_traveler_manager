import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/data_sources/remote/collection_item_type_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/CollectionItemTypeListResponse.dart';
import 'package:tmo_institution/features/collection/collection_item_type/data/models/create_item_type/CreateCollectionItemTypeResponse.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/repositories/collection_item_type_repository.dart';
import 'package:tmo_institution/features/collection/collection_item_type/domain/use_cases/create_collection_item_type_usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<CollectionItemTypeListResponse> Function();
typedef _CreateItemTypeDataSourceChooser
    = Future<CreateCollectionItemTypeResponse> Function();

class CollectionItemTypeRepositoryImpl implements CollectionItemTypeRepository {
  final CollectionItemTypeRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionItemTypeRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionItemTypeListResponse>> _authenticate(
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
  Future<Either<Failure, CollectionItemTypeListResponse>> getCollectionItemType(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionItemTypeList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionItemTypeResponse>>
      createCollectionItemType(CreateCollectionItemTypeParams params) async {
    if (await networkInfo.isConnected) {
      return await _createItemType(() {
        return remoteDataSource.createItemType(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionItemTypeResponse>> _createItemType(
    _CreateItemTypeDataSourceChooser getDataSource,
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
