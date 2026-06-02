import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/me_profile/data/models/ProfileResponse.dart';


import '../../../../core/constant/strings.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../../verifyOtp/data/models/ConsumerVerifyData.dart';
import '../../domain/repositories/me_profile_repository.dart';
import '../data_sources/local/me_profile_local_data_source.dart';
import '../data_sources/remote/me_profile_remote_data_source.dart.dart';

typedef _DataSourceChooser = Future<ProfileResponse> Function();

class MeProfileRepositoryImpl implements MeProfileRepository {
  final MeProfileLocalDataSource localDataSource;
  final MeProfileRemoteDetailSource remoteDetailSource;
  final NetworkInfo networkInfo;
  MeProfileRepositoryImpl({
    required this.localDataSource,
    required this.remoteDetailSource,
    required this.networkInfo
  });

  @override
  Future<Either<Failure, ConsumerVerifyData>> getOrganizationDetail() async{
    try {
      final token = await localDataSource.getUser();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, ProfileResponse>> getProfileData() async {
    if (await networkInfo.isConnected) {
      return await _authenticate(() {
        return remoteDetailSource.getProfileData();
      });
    }  else {
      print("No internet available");
      return Left(NetworkFailure(networkErrorMessage));
    }
  }


  Future<Either<Failure, ProfileResponse>> _authenticate(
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
}
