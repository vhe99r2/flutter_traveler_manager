import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../data/models/site_preview_response.dart';
import '../repository/site_preview_repository.dart';

class GetSitePreviewUseCase {
  final SitePreviewRepo repository;

  GetSitePreviewUseCase(this.repository);

  Future<Either<Failure, SitePreviewResponse>> call(int siteId) async {
    return await repository.getSitePreview(siteId);
  }
}