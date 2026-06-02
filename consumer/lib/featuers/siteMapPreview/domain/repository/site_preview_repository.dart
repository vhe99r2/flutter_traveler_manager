import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

import '../../../explore/domain/use_cases/get_Site_preview_encripted_id_usecase.dart';
import '../../data/models/site_preview_response.dart';

abstract class SitePreviewRepo {
  Future<Either<Failure, SitePreviewResponse>> getSitePreview(int siteId);
  Future<Either<Failure, SitePreviewResponse>> getSitePreviewEncripted(SitePreviewEncriptedParams param);
}