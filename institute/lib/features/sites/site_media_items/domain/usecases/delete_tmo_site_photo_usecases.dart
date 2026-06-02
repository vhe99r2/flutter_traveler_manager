import 'package:dartz/dartz.dart';
import 'package:tmo_institution/core/error/failures.dart';
import 'package:tmo_institution/core/usecases/usecase.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/data/models/site_media_items/Site_media_Items_detail_response.dart';
import 'package:tmo_institution/features/sites/site_media_items/domain/repositories/repositories.dart';

class DeleteTmoSitePhotoUsecases
    implements UseCase<SignupResponse, int> {
  final SiteMediaItemsRepository repository;
  DeleteTmoSitePhotoUsecases(this.repository);

  @override
  Future<Either<Failure, SignupResponse>> call(int id) {
    return repository.onDeleteTmoSitePhoto(id);
  }
}
