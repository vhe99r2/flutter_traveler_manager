import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/constant/strings.dart';
import 'package:tmo_institution/features/sites/specific_users/data/data_sources/remote/specific_user_remote_data_source.dart';
import 'package:tmo_institution/features/sites/specific_users/domain/repositories/specific_user_repository.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/network/network_info.dart';
import '../models/SpecificUserSearchResponse.dart';

typedef _DataSourceChooser = Future<SpecificUserSearchResponse> Function();

class SpecificUserRepositoryImpl implements SpecificUserRepository {
  final SpecificUserRemoteDataSource remoteDataSource;

  final NetworkInfo networkInfo;

  SpecificUserRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  Future<Either<Failure, SpecificUserSearchResponse>> _authenticate(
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
      return Left(NetworkFailure(networkErrorMessage));
    }
  }

  @override
  Future<Either<Failure, SpecificUserSearchResponse>> getUsers(
      String params) async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDataSource.getUsers(params);
      });
    } else {
     
      return Left(NetworkFailure(networkErrorMessage));
    }
  }
}
