import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/sitePreview/domain/repositories/site_preview_repository.dart';

import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';

class LocalDataUserUseCase implements UseCase<String, NoParams> {
  final SitePreviewRepository repository;
  LocalDataUserUseCase(this.repository);

  @override
  Future<Either<Failure, String>> call(NoParams params) async {
    return await repository.getAccessToken();
  }
}
