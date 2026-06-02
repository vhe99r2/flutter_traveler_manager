import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/data_sources/remote/collection_acquisition_remote_data_source.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/CollectionAcquisitionResponse.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/data/models/create_acquisition/Create_acquisition_response.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/repositories/collection_acquisition_repository.dart';
import 'package:tmo_institution/features/collection/collection_acquisition/domain/use_cases/create_collection_acquisition_usecase.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import 'package:tmo_institution/features/collection/collection_owner/domain/use_cases/get_collection_owner_usecase.dart';

typedef _DataSourceChooser = Future<CollectionAcquisitionResponse> Function();
typedef _CreateCollectionAcquisitionDataSourceChooser
    = Future<CreateCollectionAcquisitionResponse> Function();

class CollectionAcquisitionRepositoryImpl
    implements CollectionAcquisitionRepository {
  final CollectionAcquisitionRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionAcquisitionRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, CollectionAcquisitionResponse>> _authenticate(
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
  Future<Either<Failure, CollectionAcquisitionResponse>>
      getCollectionAcquisition(CollectionCommonListParams params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getCollectionAcquisitionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      createCollectionAcquisition(
          CreateCollectionAcquisitionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCollectionAcquisition(() {
        return remoteDataSource.creatCollectionAcquisitionList(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      _createCollectionAcquisition(
    _CreateCollectionAcquisitionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      updateAcquisition(
          CreateCollectionAcquisitionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateSource(() {
        return remoteDataSource.updateAcquisitionData(params, updateId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionAcquisitionResponse>> _updateSource(
    _CreateCollectionAcquisitionDataSourceChooser getDataSource,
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
  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      deleteAcquisition(int deleteId) async {
    if (await networkInfo.isConnected) {
      return await _deleteAcquisition(() {
        return remoteDataSource.deleteAcquisitionData(deleteId);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CreateCollectionAcquisitionResponse>>
      _deleteAcquisition(
    _CreateCollectionAcquisitionDataSourceChooser getDataSource,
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
