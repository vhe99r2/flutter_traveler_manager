import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/site_create/site_create_detail_response.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';

class GetSiteMessageDetailUsecases
    implements UseCase<SiteCreateDetailResponse, int> {
  final SiteMessageRepository repository;
  GetSiteMessageDetailUsecases(this.repository);

  @override
  Future<Either<Failure, SiteCreateDetailResponse>> call(int id) {
    return repository.onGetSiteCreateDetail(id);
  }
}
