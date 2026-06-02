import 'package:dartz/dartz.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/repositories/collection_location_repository.dart';
import '../../domain/usecases/create_location_usecase.dart';
import '../../domain/usecases/get_location_list_usecase.dart';
import '../data_source/remote/collection_location_remote_data_source.dart';
import '../models/Collection_location_response.dart';
import '../models/createCollectionLocation/create_location_response.dart';

typedef _DataSourceChooser = Future<CollectionLocationResponse> Function();
typedef _CreateDataSourceChooser = Future<CreateLocationResponse> Function();
typedef _UpdateDataSourceChooser = Future<CreateLocationResponse> Function();

class CollectionLocationRepositoryImpl implements CollectionLocationRepository {
  final CollectionLocationRemoteDataLocation remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionLocationRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionLocationResponse>> _authenticate(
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

  Future<Either<Failure, CreateLocationResponse>> _createLocation(
    _CreateDataSourceChooser getDataSource,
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
  Future<Either<Failure, CollectionLocationResponse>> getLocationList(
      CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionLocationList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateLocationResponse>> createCollectionLocation(
      CreateCollectionLocationParams params) async {
    if (await networkInfo.isConnected) {
      return await _createLocation(() {
        return remoteDataSource.createCollectionLocation(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateLocationResponse>> updateLocation(
      CreateCollectionLocationParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateLocation(() {
        return remoteDataSource.updateLocationData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateLocationResponse>> _updateLocation(
    _UpdateDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateLocationResponse>> deleteLocation(
      int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteSource(() {
        return remoteDataSource.deleteLocationData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateLocationResponse>> _deleteSource(
    _CreateDataSourceChooser getDataSource,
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
