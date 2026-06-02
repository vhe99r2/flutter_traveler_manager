import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_item/data/models/Collection_response.dart';
import 'package:tmo_institution/features/collection/collection_item/domain/usecases/get_collection_list_usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/repositories/collection_item_repository.dart';
import '../data_sources/remote/collection_item_remote_data_source.dart';
import '../models/check_plan_access/check_plan_access_response.dart';

typedef _CreateItemTypeDataSourceChooser = Future<CollectionResponse>
    Function();
typedef _DeleteItemTypeDataSourceChooser = Future<SignupResponse> Function();
typedef _checkPlanAccessDataSourceChooser = Future<CheckPlanAccessResponse> Function();

class CollectionItemRepositoryImpl implements CollectionItemRepository {
  final CollectionItemRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionItemRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionResponse>> _createItemType(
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

  @override
  Future<Either<Failure, CollectionResponse>> getCollectionList(
      CollectionListParams params) async {
    if (await networkInfo.isConnected) {
      return await _createItemType(() {
        return remoteDataSource.getCollectionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _deleteItemType(
    _DeleteItemTypeDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> deleteCollectionItem(
      String id) async {
    if (await networkInfo.isConnected) {
      return await _deleteItemType(() {
        return remoteDataSource.deleteCollectionItem(id);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, CheckPlanAccessResponse>> _checkPlanAccess(
      _checkPlanAccessDataSourceChooser getDataSource,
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
  Future<Either<Failure, CheckPlanAccessResponse>> checkPlanAccess(String type)async {
    if (await networkInfo.isConnected) {
      return await _checkPlanAccess(() {
        return remoteDataSource.checkPlanAccess(type);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
