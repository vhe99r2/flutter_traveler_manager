import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GetImagesSiteUsecases
    implements UseCase<OrganizationSiteImagesResponse, NoParams> {
  final SiteSelectMediaRepository repository;
  GetImagesSiteUsecases(this.repository);

  @override
  Future<Either<Failure, OrganizationSiteImagesResponse>> call(
      NoParams params) {
    return repository.onGetSiteImages();
  }
}
