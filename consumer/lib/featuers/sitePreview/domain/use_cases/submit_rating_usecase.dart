import 'package:dartz/dartz.dart';
import 'package:tmo/core/error/failures.dart';
import 'package:tmo/core/usecases/usecase.dart';
import 'package:tmo/featuers/sitePreview/domain/repositories/site_preview_repository.dart';
import '../../data/models/RatingResponse.dart';

class SubmitRatingUseCase implements UseCase<RatingResponse, SubmitRatingParams> {
  final SitePreviewRepository repository;

  SubmitRatingUseCase(this.repository);

  @override
  Future<Either<Failure, RatingResponse>> call(SubmitRatingParams params) async {
    return await repository.submitRating(
      params.siteId,
      params.rating,
      comments: params.comments,
    );
  }
}

class SubmitRatingParams {
  final int siteId;
  final int rating;
  final String? comments;

  SubmitRatingParams({
    required this.siteId,
    required this.rating,
    this.comments,
  });
}