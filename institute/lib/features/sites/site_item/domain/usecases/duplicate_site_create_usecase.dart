import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/site_item_repository.dart';

class DuplicateSiteCreateUseCase implements UseCase<SignupResponse, String> {
  final SiteItemRepository repository;
  DuplicateSiteCreateUseCase(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(String id) async {
    return await repository.createDuplicateSite(id);
  }
}
