import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/sitePreview/domain/repositories/site_preview_repository.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/SiteDetailData.dart';

class SitePreviewUseCase implements UseCase<SiteDetailData, int> {
  final SitePreviewRepository repository;
  SitePreviewUseCase(this.repository);

  @override
  Future<Either<Failure, SiteDetailData>> call(int id) async {
    return await repository.getSiteDetail(id);
  }
}
