import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/OrganizationSiteImagesResponse.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

import '../../data/models/OrganizationSiteVideosResponse.dart';

class GetVideosSiteUsecases
    implements UseCase<OrganizationSiteVideosResponse, NoParams> {
  final SiteSelectMediaRepository repository;
  GetVideosSiteUsecases(this.repository);

  @override
  Future<Either<Failure, OrganizationSiteVideosResponse>> call(
      NoParams params) {
    return repository.onGetSiteVideos();
  }
}