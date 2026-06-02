import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_Items_detail_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';

class GetSiteMediaItemsDetailUsecases
    implements UseCase<SiteMediaItemsDetailResponse, int> {
  final SiteMediaItemsRepository repository;
  GetSiteMediaItemsDetailUsecases(this.repository);

  @override
  Future<Either<Failure, SiteMediaItemsDetailResponse>> call(int id) {
    return repository.onGetSiteMediaItemsDetailId(id);
  }
}
