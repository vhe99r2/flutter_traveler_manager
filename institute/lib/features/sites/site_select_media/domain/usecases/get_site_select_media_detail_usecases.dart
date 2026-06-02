import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_select_media/data/models/site_select_media/Site_select_media_detail_response.dart';
import 'package:tmo_institution/features/sites/site_select_media/domain/repositories/repositories.dart';

class GetSiteSelectMediaDetailUsecases
    implements UseCase<SiteSelectMediaDetailResponse, int> {
  final SiteSelectMediaRepository repository;
  GetSiteSelectMediaDetailUsecases(this.repository);

  @override
  Future<Either<Failure, SiteSelectMediaDetailResponse>> call(int id) {
    return repository.onGetSiteSelectMediaDetailId(id);
  }
}
