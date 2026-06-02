import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_set_of_items.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';

import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/usecases/update_usecases.dart';
import '../../domain/usecases/upload_thumbnail_usecase.dart';
import '../models/collectionDetail/Collection_detail_response.dart';
import '../sources/sources.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _DataSourceUpdateChooser = Future<CollectionDetailResponse> Function();

typedef _GetDataSourceChooser = Future<CollectionDetailResponse> Function();
typedef _AddPhotoDataSourceChooser = Future<AddPhotoResponse> Function();

class CollectionViewRepositoryImpl implements CollectionViewRepository {
  final CollectionViewRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  CollectionViewRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, SignupResponse>> onSubmit(
      CreateCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createCollection(() {
        return remoteDataSource.createCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _createCollection(
    _DataSourceChooser getDataSource,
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
      UpdateCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateCollection(() {
        return remoteDataSource.updateCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _updateCollection(
      _DataSourceUpdateChooser getDataSource,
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
  Future<Either<Failure, CollectionDetailResponse>> onChildCreate(
      CreateCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _createChildCollection(() {
        return remoteDataSource.createChildCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _createChildCollection(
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
  Future<Either<Failure, CollectionDetailResponse>> onChildUpdate(
      UpdateCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _updateChildCollection(() {
        return remoteDataSource.updateChildCollection(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, CollectionDetailResponse>> _updateChildCollection(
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
  Future<Either<Failure, AddPhotoResponse>> onUpdatePhoto(
      AddPhotoCollectionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updatePhoto(() {
        return remoteDataSource.updatePhotos(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddPhotoResponse>> _updatePhoto(
    _AddPhotoDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> onDeletePhoto(
      DeletePhotoCollectionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _deletePhoto(() {
        return remoteDataSource.deletePhotos(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _deletePhoto(
    _DataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> onDeleteSetOfItemsPhoto(
      DeleteSetOfItemsPhotoParams params, int collectionId) async {
    if (await networkInfo.isConnected) {
      return await _deletePhoto(() {
        return remoteDataSource.deleteSetOfItemsPhotos(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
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
  @override
  Future<Either<Failure, SignupResponse>> onAddThumbnail(
      AddThumbnailCollectionParams params) async {
    if (await networkInfo.isConnected) {
      return await _addThumbnail(() {
        return remoteDataSource.addThumbnail(params);
      });
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _addThumbnail(
      Future<SignupResponse> Function() getDataSource,
      ) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        return Right(remoteResponse);
      } on Failure catch (failure) {
        return Left(failure);
      }
    } else {
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}

