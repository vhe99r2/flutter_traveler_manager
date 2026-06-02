import 'package:tmo_institution/core/error/failures.dart';
import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/dashboard/data/data_sources/local/user_local_data_source.dart';
import 'package:tmo_institution/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource localDataSource;
  DashboardRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, String>> getAccessToken() async {
    try {
      final token = await localDataSource.getToken();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearCached() async {
    try {
      final token = await localDataSource.clearCache();
      return Right(token);
    } on CacheFailure {
      return Left(CacheFailure());
    }
  }
}
