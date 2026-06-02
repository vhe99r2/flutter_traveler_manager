import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/CollectionCategoryListResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/data/models/createCategory/CreateCollectionCategoryResponse.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/repositories/collection_category_repository.dart';
import 'package:tmo_institution/features/collection/collection_category/domain/use_cases/create_collection_category__usecase.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/remote/collection_category_remote_data_source.dart';

typedef _DataSourceChooser = Future<CollectionCategoryListResponse> Function();
typedef _CreateCategoryDataSourceChooser
    = Future<CreateCollectionCategoryResponse> Function();

class CollectionCategoryRepositoryImpl implements CollectionCategoryRepository {
  final CollectionCategoryRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionCategoryRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionCategoryListResponse>> _authenticate(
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
  Future<Either<Failure, CollectionCategoryListResponse>> getCollectionCategory(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionCategoryList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionCategoryResponse>>
      createCollectionCategory(CreateCollectionCategoryParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCategory(() {
        return remoteDataSource.createCategory(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionCategoryResponse>> _createCategory(
    _CreateCategoryDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionCategoryResponse>> updateCategory(
      CreateCollectionCategoryParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateCategoryData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionCategoryResponse>> _updateSource(
    _CreateCategoryDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionCategoryResponse>> deleteCategory(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteCategory(() {
        return remoteDataSource.deleteCategoryData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionCategoryResponse>> _deleteCategory(
    _CreateCategoryDataSourceChooser getDataSource,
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
