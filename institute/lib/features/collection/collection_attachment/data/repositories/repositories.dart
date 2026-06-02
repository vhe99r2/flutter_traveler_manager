import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/models/add_attachment_response.dart';
import 'package:tmo_institution/features/collection/collection_attachment/data/sources/sources.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/repositories/repositories.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/delete_attachment_usercases.dart';
import 'package:tmo_institution/features/collection/collection_attachment/domain/usecases/update_attachment_usecases.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/constant/strings.dart';
import '../../../../../core/network/network_info.dart';

typedef _DataSourceChooser = Future<SignupResponse> Function();
typedef _AddAttachmentDataSourceChooser = Future<AddAttachmentResponse>
    Function();

class CollectionAttachmentRepositoryImpl
    implements CollectionAttachmentRepository {
  final CollectionAttachmentRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;
  CollectionAttachmentRepositoryImpl(
      {required this.remoteDataSource, required this.networkInfo});

  @override
  Future<Either<Failure, AddAttachmentResponse>> onUpdateAttachment(
      AddAttachmentCollectionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _updateAttachment(() {
        return remoteDataSource.updateAttachment(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, AddAttachmentResponse>> _updateAttachment(
    _AddAttachmentDataSourceChooser getDataSource,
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
  Future<Either<Failure, SignupResponse>> onDeleteAttachment(
      DeleteAttachmentCollectionParams params, int updateId) async {
    if (await networkInfo.isConnected) {
      return await _deleteAttachment(() {
        return remoteDataSource.deletAttachment(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  Future<Either<Failure, SignupResponse>> _deleteAttachment(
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
}
