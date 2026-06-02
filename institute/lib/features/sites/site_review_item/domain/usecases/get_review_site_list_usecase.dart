import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteResponse.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';
import '../../../../../core/error/failures.dart';
import '../../../../../core/usecases/usecase.dart';
import '../repositories/site_item_repository.dart';

class GetReviewSiteListUsecase
    implements UseCase<TmoSiteResponse, SiteListParams> {
  final SiteReviewItemRepository repository;
  GetReviewSiteListUsecase(this.repository);

  @override
  Future<Either<Failure, TmoSiteResponse>> call(SiteListParams params) async {
    return await repository.getSiteList(params);
  }
}
