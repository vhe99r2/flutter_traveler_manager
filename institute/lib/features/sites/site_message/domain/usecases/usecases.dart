import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_create/data/models/CreateSiteParams.dart';
import 'package:tmo_institution/features/sites/site_message/data/models/site_message/create_tmo_site_response.dart';
import 'package:tmo_institution/features/sites/site_message/domain/repositories/repositories.dart';

class SiteMessageUsecase
    implements UseCase<CreateTmoSiteResponse, CreateSiteParams> {
  final SiteMessageRepository repository;
  SiteMessageUsecase(this.repository);

  @override
  Future<Either<Failure, CreateTmoSiteResponse>> call(CreateSiteParams params) {
    return repository.onSubmit(params);
  }
}
