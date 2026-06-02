import 'package:dartz/dartz.dart';
import 'package:tmo_institution/features/signup/data/models/user/signup_response.dart';
import 'package:tmo_institution/features/sites/site_item/data/models/TmoSiteResponse.dart';
import 'package:tmo_institution/features/sites/site_item/domain/usecases/get_site_list_usecase.dart';

import '../../../../../core/error/failures.dart';
import '../../data/models/site_publish_request.dart';

abstract class SiteReviewItemRepository {
  Future<Either<Failure, TmoSiteResponse>> getSiteList(SiteListParams params);

  Future<Either<Failure, SignupResponse>> deleteSiteReviewItem(String id);
  // Future<Either<Failure, SignupResponse>> updateStatus(String id,String status);
  Future<Either<Failure, SignupResponse>> updateStatus(String id, SitePublishRequest request);
}
