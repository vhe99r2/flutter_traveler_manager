import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/dashboard_repository.dart';

class DashboardGetCachedUserUseCase implements UseCase<String, NoParams> {
  final DashboardRepository repository;
  DashboardGetCachedUserUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await repository.getAccessToken();
  }
}
