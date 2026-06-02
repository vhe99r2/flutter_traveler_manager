import 'package:dartz/dartz.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/dashboard_repository.dart';

class ClearCachedUserUseCase implements UseCase<void, NoParams> {
  final DashboardRepository repository;
  ClearCachedUserUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.clearCached();
  }
}
