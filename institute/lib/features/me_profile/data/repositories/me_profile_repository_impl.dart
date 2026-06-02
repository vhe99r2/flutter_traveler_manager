import 'package:dartz/dartz.dart';

import 'package:tmo_institution/features/me_profile/domain/repositories/me_profile_repository.dart';
import '../../../../core/error/failures.dart';
import '../../../verifyOtp/data/models/newResponse/OrganizationDetails.dart';
import '../data_sources/local/me_profile_local_data_source.dart';

class MeProfileRepositoryImpl implements MeProfileRepository {
  final MeProfileLocalDataSource localDataSource;
  MeProfileRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, OrganizationDetails>> getOrganizationDetail() async {
    try {
      final token = await localDataSource.getUser();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }
}
