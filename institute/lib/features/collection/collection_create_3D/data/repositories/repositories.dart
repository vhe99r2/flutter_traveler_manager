import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/models/checkProgress/CheckTaksProgressResponse.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_create_3D/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_view/domain/usecases/delete_photo_usercases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../domain/usecases/update_photo_usecases.dart';
import '../models/CreateThreeDImage/UploadImageForThreeDResponse.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _AddPhotoDataSourceChooser = Future<UploadImageForThreeDResponse>
    Function();
typedef _TaskStatusDataSourceChooser = Future<CheckTaskProgressResponse>
    Function();

class CollectionCreateThreeDimensionRepositoryImpl
    implements CollectionCreateThreeDimensionRepository {
  final CollectionCreateThreeDimensionRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  CollectionCreateThreeDimensionRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, UploadImageForThreeDResponse>> onUpdatePhoto(
      AddPhotoThreeDParams params) async {
    print("image id repo ${params.imageId}");
    if (await networkInfo.isConnected) {
      return await _updatePhoto(() {
        return remoteDataSource.upLoadPhoto(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, UploadImageForThreeDResponse>> _updatePhoto(
    _AddPhotoDataSourceChooser getDataSource,
  ) async {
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

  Future<Either<Failure, CheckTaskProgressResponse>> _taskStatus(
    _TaskStatusDataSourceChooser getDataSource,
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
  Future<Either<Failure, CheckTaskProgressResponse>> onGetTaskStatus(
      String params) async {
    if (await networkInfo.isConnected) {
      return await _taskStatus(() {
        return remoteDataSource.getTaskStatus(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
