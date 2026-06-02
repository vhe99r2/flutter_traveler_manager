import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/data/models/site_message/site_edit_image_detail_response.dart';
import 'package:tmo_institution/features/sites/site_edit_image_details/domain/repositories/repositories.dart';

class GetSiteEditImageDetailsDetailUsecases
    implements UseCase<SiteEditImageDetailsDetailResponse, int> {
  final SiteEditImageDetailsRepository repository;
  GetSiteEditImageDetailsDetailUsecases(this.repository);

  @override
  Future<Either<Failure, SiteEditImageDetailsDetailResponse>> call(int id) {
    return repository.onGetSiteEditImageDetailsDetailId(id);
  }
}
