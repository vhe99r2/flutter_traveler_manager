import 'package:dartz/dartz.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/site_preview_repository.dart';

class LocalDataUserUseCase implements UseCase<String, NoParams> {
  final SitePreviewRepository repository;
  LocalDataUserUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await repository.getAccessToken();
  }
}
