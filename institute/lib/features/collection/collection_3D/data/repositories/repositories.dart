import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_3D/data/models/Upload_three_d_response.dart';
import 'package:tmo_institution/features/collection/collection_3D/data/models/upload_three_d_response.dart' hide UploadThreeDResponse;

import 'package:tmo_institution/features/collection/collection_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_3D/domain/usecases/upload_three_d_usecases.dart';
import 'package:tmo_institution/features/collection/collection_view/data/models/addPhoto_response.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/update_photo_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../data_sources/sources.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _AddPhotoDataSourceChooser = Future<AddPhotoResponse> Function();
typedef _uploadThreeDDataSourceChooser = Future<UploadThreeDResponse> Function();

class CollectionThreeDimensionRepositoryImpl
    implements CollectionThreeDimensionRepository {
  final CollectionThreeDimensionRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  CollectionThreeDimensionRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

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
      _AddPhotoDataSourceChooser getDataSource,) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteResponse = await getDataSource();
        // localDataSource.saveToken(remoteResponse.user.token);
        //         // localDataSource.saveUser(remoteResponse.user);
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
      _DataSourceChooser getDataSource,) async {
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
  Future<Either<Failure, SignupResponse>> onGetCollectionDetailId(int id) {
    // TODO: implement onGetCollectionDetailId
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, UploadThreeDResponse>> onUpload3dObject(UploadThreeDimensionParams params) async{
    if (await networkInfo.isConnected) {
      return await _uploadThreeDimension(() {
        return remoteDataSource.uploadThreeD(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }

  }


  Future<Either<Failure, UploadThreeDResponse>> _uploadThreeDimension(
      _uploadThreeDDataSourceChooser getDataSource,) async {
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

