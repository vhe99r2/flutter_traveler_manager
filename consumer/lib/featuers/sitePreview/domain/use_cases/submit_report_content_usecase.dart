import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/sitePreview/data/models/ReportContentResponse.dart';
import 'package:tmo/featuers/sitePreview/domain/repositories/site_preview_repository.dart';
import '../../data/models/RatingResponse.dart';

class SubmitReportContentUsecase implements UseCase<ReportContentResponse, SubmitReportContentParams> {
  final SitePreviewRepository repository;

  SubmitReportContentUsecase(this.repository);

  @override
  Future<Either<Failure, ReportContentResponse>> call(SubmitReportContentParams params) async {
    return await repository.submitReportContent(
      params,
    );
  }


}

class SubmitReportContentParams {
  final int siteId;
  final int photoId;
  final String? comments;

  SubmitReportContentParams({
    required this.siteId,
    required this.photoId,
    this.comments,
  });

  Map<String, dynamic> toJson() => {
    "siteId": siteId,
    "photoId": photoId,
    "reason":comments
  };

}