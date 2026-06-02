import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../../data/models/SiteDetailData.dart';
import '../repositories/site_preview_repository.dart';

class SitePreviewUseCase implements UseCase<SiteDetailData, SitePreviewParams> {
  final SitePreviewRepository repository;
  SitePreviewUseCase(this.repository);

  @override
  Future<Either<Failure, SiteDetailData>> call(SitePreviewParams id) async {
    return await repository.getSiteDetail(id);
  }
}

class SitePreviewParams {
  final int siteId;
  final int ticketId;

  SitePreviewParams({
    required this.siteId,
    required this.ticketId,
  });
}