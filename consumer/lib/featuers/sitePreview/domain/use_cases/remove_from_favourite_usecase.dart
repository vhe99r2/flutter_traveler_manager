import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/SiteDetailData.dart';
import '../repositories/site_preview_repository.dart';

class RemoveFromFavouriteUsecase implements UseCase<AddFavouriteResponse, int> {
  final SitePreviewRepository repository;
  RemoveFromFavouriteUsecase(this.repository);

  @override
  Future<Either<Failure, AddFavouriteResponse>> call(int id) async {
    return await repository.removeFromFavourite(id);
  }
}