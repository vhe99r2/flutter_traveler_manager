import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/SubCollectionListResponse.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/data/models/createSubcollection/Create_subcollection_response.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/repositories/sub_collection_list_repository.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/create_subcollection_usecase.dart';
import 'package:tmo_institution/features/collection/collection_sub_collection/domain/use_cases/update_subcollection_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/sub_collection_list_remote_data_source.dart';

typedef _DataSourceChooser = Future<SubCollectionListResponse> Function();
typedef _CreateSubCollectionDataSourceChooser
    = Future<CreateSubcollectionResponse> Function();

class SubCollectionListRepositoryImpl implements SubCollectionListRepository {
  final SubCollectionListRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  SubCollectionListRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, SubCollectionListResponse>> _authenticate(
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
  Future<Either<Failure, SubCollectionListResponse>> getSubCollection(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getSubCollectionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateSubcollectionResponse>> createSubCollection(
      CreateSubCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createSubCollection(() {
        return remoteDataSource.createSubCollectionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSubcollectionResponse>> _createSubCollection(
    _CreateSubCollectionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateSubcollectionResponse>> updateSubCollection(
      UpdateSubCollectionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateSubCollectionData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSubcollectionResponse>> _updateSource(
    _CreateSubCollectionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateSubcollectionResponse>> deleteSubCollection(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteSubCollection(() {
        return remoteDataSource.deleteSubCollectionData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateSubcollectionResponse>> _deleteSubCollection(
    _CreateSubCollectionDataSourceChooser getDataSource,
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
