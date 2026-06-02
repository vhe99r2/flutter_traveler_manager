import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteObjects.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GetObjectsSiteUsecases
    implements UseCase<OrganizationSiteObjects, NoParams> {
  final SiteSelectMediaRepository repository;
  GetObjectsSiteUsecases(this.repository);

  @override
  Future<Either<Failure, OrganizationSiteObjects>> call(NoParams params) {
    return repository.onGetSiteObjects();
  }
}
