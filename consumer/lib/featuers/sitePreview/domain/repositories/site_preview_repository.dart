import 'package:dartz/dartz.dart';
import 'package:tmo/featuers/sitePreview/data/models/ReportContentResponse.dart';
import 'package:tmo/featuers/sitePreview/data/models/addFavourite/AddFavouriteResponse.dart';
import '../../../../core/error/failures.dart';
import '../../data/models/RatingResponse.dart';
import '../../data/models/SiteDetailData.dart';
import '../use_cases/site_preview_usecase.dart';
import '../use_cases/submit_report_content_usecase.dart';



abstract class SitePreviewRepository {
  Future<Either<Failure, SiteDetailData>> getSiteDetail(SitePreviewParams id);
  Future<Either<Failure, AddFavouriteResponse>> addToFavourite(int id);
  Future<Either<Failure, AddFavouriteResponse>> removeFromFavourite(int id);
  Future<Either<Failure, AddFavouriteResponse>> addToVisitedSite(int id);
  Future<Either<Failure, AddFavouriteResponse>> addToSavePhoto(int photoId);
  Future<Either<Failure, String>> getAccessToken();
  Future<Either<Failure, RatingResponse>> submitRating(int siteId, int rating, {String? comments});
  Future<Either<Failure, ReportContentResponse>> submitReportContent(SubmitReportContentParams params);
}
