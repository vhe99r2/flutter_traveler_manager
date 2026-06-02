import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_duplicate/domain/repositories/repositories.dart';
import '../../data/models/language/language_response.dart';

class GetSiteDuplicateLanguagesDetailUsecases
    implements UseCase<LanguageResponse, NoParams> {
  final SiteDuplicateRepository repository;
  GetSiteDuplicateLanguagesDetailUsecases(this.repository);

  @override
  Future<Either<Failure, LanguageResponse>> call(NoParams paramas) {
    return repository.onGetLanguagesDetail();
  }
}
